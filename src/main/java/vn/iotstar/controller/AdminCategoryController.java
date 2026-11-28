package vn.iotstar.controller;

import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iotstar.entity.Category;
import vn.iotstar.service.CategoryService;
import vn.iotstar.service.FileStorageService;
import vn.iotstar.util.Constants;
import vn.iotstar.util.FormValidator;

@Controller
@RequestMapping("/admin/categories")
public class AdminCategoryController {

    private final CategoryService categoryService;
    private final FileStorageService fileStorageService;

    public AdminCategoryController(CategoryService categoryService, FileStorageService fileStorageService) {
        this.categoryService = categoryService;
        this.fileStorageService = fileStorageService;
    }

    @GetMapping
    public String listCategories(
            @RequestParam(defaultValue = "") String keyword,
            @RequestParam(required = false) Integer status,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "5") int size,
            Model model) {

        int pageNumber = Math.max(page, 1);
        int pageSize = Math.min(Math.max(size, 1), 50);
        Pageable pageable = PageRequest.of(pageNumber - 1, pageSize, Sort.by(Sort.Direction.DESC, "categoryId"));

        Page<Category> categoryPage = categoryService.searchCategories(keyword, status, pageable);
        if (categoryPage.getTotalPages() > 0 && pageNumber > categoryPage.getTotalPages()) {
            pageNumber = categoryPage.getTotalPages();
            pageable = PageRequest.of(pageNumber - 1, pageSize, Sort.by(Sort.Direction.DESC, "categoryId"));
            categoryPage = categoryService.searchCategories(keyword, status, pageable);
        }

        model.addAttribute("categoryPage", categoryPage);
        model.addAttribute("categories", categoryPage.getContent());
        model.addAttribute("keyword", keyword.trim());
        model.addAttribute("status", status);
        model.addAttribute("currentPage", pageNumber);
        model.addAttribute("totalPages", categoryPage.getTotalPages());
        model.addAttribute("totalItems", categoryPage.getTotalElements());
        model.addAttribute("pageSize", pageSize);
        return "admin/category-list";
    }

    @GetMapping("/add")
    public String showAddForm(Model model) {
        Category category = new Category();
        category.setStatus(Constants.STATUS_ACTIVE);
        model.addAttribute("category", category);
        model.addAttribute("isEdit", false);
        return "admin/category-form";
    }

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Integer id, RedirectAttributes redirectAttributes, Model model) {
        Optional<Category> categoryOpt = categoryService.findById(id);
        if (categoryOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMsg", "Không tìm thấy danh mục có ID #" + id + "!");
            return "redirect:/admin/categories";
        }
        model.addAttribute("category", categoryOpt.get());
        model.addAttribute("isEdit", true);
        return "admin/category-form";
    }

    @PostMapping("/save")
    public String saveCategory(
            @RequestParam(required = false) Integer categoryId,
            @RequestParam(defaultValue = "") String categoryName,
            @RequestParam(defaultValue = "") String images,
            @RequestParam(defaultValue = "1") Integer status,
            @RequestParam(required = false) MultipartFile imageFile,
            RedirectAttributes redirectAttributes,
            Model model) {

        boolean isEdit = categoryId != null && categoryId > 0;
        Category existing = isEdit ? categoryService.findById(categoryId).orElse(null) : null;
        if (isEdit && existing == null) {
            redirectAttributes.addFlashAttribute("errorMsg", "Danh mục cần cập nhật không tồn tại!");
            return "redirect:/admin/categories";
        }

        Category formCategory = isEdit ? existing : new Category();
        formCategory.setCategoryName(categoryName.trim());
        formCategory.setStatus(status == 0 ? Constants.STATUS_LOCKED : Constants.STATUS_ACTIVE);

        String validationError = validateCategory(categoryName, categoryId, isEdit, imageFile);
        if (validationError != null) {
            if (!images.trim().isEmpty()) {
                formCategory.setImages(images.trim());
            }
            model.addAttribute("alert", validationError);
            model.addAttribute("category", formCategory);
            model.addAttribute("isEdit", isEdit);
            return "admin/category-form";
        }

        try {
            if (imageFile != null && !imageFile.isEmpty()) {
                String savedFile = fileStorageService.storeImage(imageFile, "cat");
                formCategory.setImages(savedFile);
            } else if (!images.trim().isEmpty()) {
                formCategory.setImages(images.trim());
            } else if (!isEdit) {
                formCategory.setImages("https://placehold.co/120x80/1e293b/94a3b8?text=Category");
            }
        } catch (Exception e) {
            model.addAttribute("alert", "Lỗi khi lưu file hình ảnh: " + e.getMessage());
            model.addAttribute("category", formCategory);
            model.addAttribute("isEdit", isEdit);
            return "admin/category-form";
        }

        categoryService.save(formCategory);
        redirectAttributes.addFlashAttribute("successMsg",
                isEdit ? "Cập nhật danh mục thành công!" : "Thêm mới danh mục thành công!");
        return "redirect:/admin/categories";
    }

    @RequestMapping(value = "/delete/{id}", method = {RequestMethod.GET, RequestMethod.POST})
    public String deleteCategory(@PathVariable Integer id, RedirectAttributes redirectAttributes) {
        if (categoryService.findById(id).isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMsg", "Danh mục không tồn tại hoặc đã bị xóa!");
            return "redirect:/admin/categories";
        }
        try {
            categoryService.deleteById(id);
            redirectAttributes.addFlashAttribute("successMsg", "Đã xóa danh mục #" + id + " thành công!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMsg", "Không thể xóa danh mục #" + id + ": " + e.getMessage());
        }
        return "redirect:/admin/categories";
    }

    private String validateCategory(String categoryName, Integer categoryId, boolean isEdit, MultipartFile imageFile) {
        if (!FormValidator.isValidCategoryName(categoryName)) {
            return "Tên danh mục không được để trống (từ 2 đến 150 ký tự)!";
        }
        if (isEdit ? categoryService.existsByNameExcludingId(categoryName, categoryId)
                   : categoryService.existsByName(categoryName)) {
            return "Tên danh mục '" + categoryName.trim() + "' đã tồn tại!";
        }
        if (!FormValidator.isValidImageFile(imageFile)) {
            return "File tải lên phải là hình ảnh (.jpg, .jpeg, .png, .webp, .gif)!";
        }
        return null;
    }
}

