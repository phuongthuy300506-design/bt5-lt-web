package vn.iotstar.controller;

import jakarta.servlet.http.HttpSession;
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
import vn.iotstar.entity.User;
import vn.iotstar.service.FileStorageService;
import vn.iotstar.service.UserService;
import vn.iotstar.util.Constants;
import vn.iotstar.util.FormValidator;
import vn.iotstar.util.PasswordUtil;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController {

    private final UserService userService;
    private final FileStorageService fileStorageService;

    public AdminUserController(UserService userService, FileStorageService fileStorageService) {
        this.userService = userService;
        this.fileStorageService = fileStorageService;
    }

    @GetMapping
    public String listUsers(
            @RequestParam(defaultValue = "") String keyword,
            @RequestParam(required = false) Integer roleid,
            @RequestParam(required = false) Integer status,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "5") int size,
            Model model) {

        int pageNumber = Math.max(page, 1);
        int pageSize = Math.min(Math.max(size, 1), 50);
        Pageable pageable = PageRequest.of(pageNumber - 1, pageSize, Sort.by(Sort.Direction.DESC, "id"));

        Page<User> userPage = userService.searchUsers(keyword, roleid, status, pageable);
        if (userPage.getTotalPages() > 0 && pageNumber > userPage.getTotalPages()) {
            pageNumber = userPage.getTotalPages();
            pageable = PageRequest.of(pageNumber - 1, pageSize, Sort.by(Sort.Direction.DESC, "id"));
            userPage = userService.searchUsers(keyword, roleid, status, pageable);
        }

        model.addAttribute("userPage", userPage);
        model.addAttribute("users", userPage.getContent());
        model.addAttribute("keyword", keyword.trim());
        model.addAttribute("roleid", roleid);
        model.addAttribute("status", status);
        model.addAttribute("currentPage", pageNumber);
        model.addAttribute("totalPages", userPage.getTotalPages());
        model.addAttribute("totalItems", userPage.getTotalElements());
        model.addAttribute("pageSize", pageSize);
        return "admin/user-list";
    }

    @GetMapping("/add")
    public String showAddForm(Model model) {
        User user = new User();
        user.setRoleid(Constants.ROLE_USER);
        user.setStatus(Constants.STATUS_ACTIVE);
        model.addAttribute("user", user);
        model.addAttribute("isEdit", false);
        return "admin/user-form";
    }

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Integer id, RedirectAttributes redirectAttributes, Model model) {
        Optional<User> userOpt = userService.findById(id);
        if (userOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMsg", "Không tìm thấy người dùng có ID #" + id + "!");
            return "redirect:/admin/users";
        }
        model.addAttribute("user", userOpt.get());
        model.addAttribute("isEdit", true);
        return "admin/user-form";
    }

    @PostMapping("/save")
    public String saveUser(
            @RequestParam(required = false) Integer id,
            @RequestParam(defaultValue = "") String username,
            @RequestParam(defaultValue = "") String fullName,
            @RequestParam(defaultValue = "") String email,
            @RequestParam(defaultValue = "") String password,
            @RequestParam(defaultValue = "") String phone,
            @RequestParam(defaultValue = "5") Integer roleid,
            @RequestParam(defaultValue = "1") Integer status,
            @RequestParam(defaultValue = "") String avatar,
            @RequestParam(required = false) MultipartFile avatarFile,
            HttpSession session,
            RedirectAttributes redirectAttributes,
            Model model) {

        boolean isEdit = id != null && id > 0;
        User existing = isEdit ? userService.findById(id).orElse(null) : null;
        if (isEdit && existing == null) {
            redirectAttributes.addFlashAttribute("errorMsg", "Người dùng cần cập nhật không tồn tại!");
            return "redirect:/admin/users";
        }

        User formUser = isEdit ? existing : new User();
        String existingPassword = isEdit ? existing.getPassword() : null;

        formUser.setUsername(username.trim());
        formUser.setFullName(fullName.trim());
        formUser.setEmail(email.trim());
        formUser.setPhone(phone.trim());
        formUser.setRoleid(normalizeRole(roleid));
        formUser.setStatus(status == 0 ? Constants.STATUS_LOCKED : Constants.STATUS_ACTIVE);

        String validationError = validateUser(username, fullName, email, password, phone, id, isEdit, avatarFile);
        if (validationError != null) {
            if (!avatar.trim().isEmpty()) {
                formUser.setAvatar(avatar.trim());
            }
            model.addAttribute("alert", validationError);
            model.addAttribute("user", formUser);
            model.addAttribute("isEdit", isEdit);
            return "admin/user-form";
        }

        if (!isEdit || !password.isBlank()) {
            formUser.setPassword(PasswordUtil.hash(password));
        } else {
            formUser.setPassword(existingPassword);
        }

        try {
            if (avatarFile != null && !avatarFile.isEmpty()) {
                String savedFile = fileStorageService.storeImage(avatarFile, "user");
                formUser.setAvatar(savedFile);
            } else if (!avatar.trim().isEmpty()) {
                formUser.setAvatar(avatar.trim());
            }
        } catch (Exception e) {
            model.addAttribute("alert", "Lỗi khi lưu ảnh đại diện: " + e.getMessage());
            model.addAttribute("user", formUser);
            model.addAttribute("isEdit", isEdit);
            return "admin/user-form";
        }

        User saved = userService.saveFromAdmin(formUser);

        User currentAccount = (User) session.getAttribute(Constants.SESSION_ACCOUNT);
        if (currentAccount != null && currentAccount.getId().equals(saved.getId())) {
            session.setAttribute(Constants.SESSION_ACCOUNT, saved);
        }

        redirectAttributes.addFlashAttribute("successMsg",
                isEdit ? "Cập nhật người dùng thành công!" : "Thêm mới người dùng thành công!");
        return "redirect:/admin/users";
    }

    @RequestMapping(value = "/delete/{id}", method = {RequestMethod.GET, RequestMethod.POST})
    public String deleteUser(@PathVariable Integer id, HttpSession session, RedirectAttributes redirectAttributes) {
        User currentAccount = (User) session.getAttribute(Constants.SESSION_ACCOUNT);
        if (currentAccount != null && currentAccount.getId().equals(id)) {
            redirectAttributes.addFlashAttribute("errorMsg", "Không thể xóa tài khoản Admin đang đăng nhập!");
            return "redirect:/admin/users";
        }
        if (userService.findById(id).isEmpty()) {
            redirectAttributes.addFlashAttribute("errorMsg", "Người dùng không tồn tại hoặc đã bị xóa!");
            return "redirect:/admin/users";
        }
        userService.deleteById(id);
        redirectAttributes.addFlashAttribute("successMsg", "Đã xóa người dùng #" + id + " thành công!");
        return "redirect:/admin/users";
    }

    private int normalizeRole(Integer roleid) {
        if (roleid != null && (roleid == Constants.ROLE_ADMIN || roleid == Constants.ROLE_MANAGER)) {
            return roleid;
        }
        return Constants.ROLE_USER;
    }

    private String validateUser(String username, String fullName, String email, String password,
                                String phone, Integer id, boolean isEdit, MultipartFile avatarFile) {
        if (!FormValidator.isValidUsername(username)) {
            return "Tên đăng nhập từ 3 - 30 ký tự, chỉ gồm chữ cái, số, dấu chấm hoặc gạch dưới!";
        }
        if (!FormValidator.isValidFullName(fullName)) {
            return "Họ và tên phải từ 2 đến 100 ký tự!";
        }
        if (!FormValidator.isValidEmail(email)) {
            return "Email không đúng định dạng!";
        }
        if ((!isEdit || !password.isBlank()) && !FormValidator.isValidPassword(password)) {
            return "Mật khẩu phải có tối thiểu 6 ký tự!";
        }
        if (!FormValidator.isValidPhone(phone)) {
            return "Số điện thoại phải gồm 10 chữ số và bắt đầu bằng số 0!";
        }
        if (isEdit ? userService.existsByUsernameExcludingId(username, id)
                   : userService.existsByUsername(username)) {
            return "Tên đăng nhập '" + username.trim() + "' đã tồn tại!";
        }
        if (isEdit ? userService.existsByEmailExcludingId(email, id)
                   : userService.existsByEmail(email)) {
            return "Email '" + email.trim() + "' đã được sử dụng!";
        }
        if (!FormValidator.isValidImageFile(avatarFile)) {
            return "Ảnh đại diện phải có định dạng .jpg, .jpeg, .png, .webp hoặc .gif!";
        }
        return null;
    }
}
