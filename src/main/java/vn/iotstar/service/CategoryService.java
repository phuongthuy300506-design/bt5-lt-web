package vn.iotstar.service;

import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.iotstar.entity.Category;
import vn.iotstar.repository.CategoryRepository;

@Service
public class CategoryService {

    private final CategoryRepository categoryRepository;

    public CategoryService(CategoryRepository categoryRepository) {
        this.categoryRepository = categoryRepository;
    }

    public Page<Category> searchCategories(String keyword, Integer status, Pageable pageable) {
        String normalized = keyword != null ? keyword.trim() : null;
        return categoryRepository.searchCategories(normalized, status, pageable);
    }

    public Optional<Category> findById(Integer id) {
        return categoryRepository.findById(id);
    }

    public boolean existsByName(String categoryName) {
        return categoryName != null && categoryRepository.existsByCategoryNameIgnoreCase(categoryName.trim());
    }

    public boolean existsByNameExcludingId(String categoryName, Integer id) {
        return categoryName != null
                && categoryRepository.existsByCategoryNameIgnoreCaseAndCategoryIdNot(categoryName.trim(), id);
    }

    @Transactional
    public Category save(Category category) {
        category.setCategoryName(category.getCategoryName().trim());
        return categoryRepository.save(category);
    }

    @Transactional
    public void deleteById(Integer id) {
        categoryRepository.deleteById(id);
    }

    public long countAll() {
        return categoryRepository.count();
    }
}
