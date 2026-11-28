package vn.iotstar;

import static org.hamcrest.Matchers.containsString;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.model;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.redirectedUrl;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.view;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.mock.web.MockHttpSession;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import vn.iotstar.entity.Category;
import vn.iotstar.entity.User;
import vn.iotstar.repository.CategoryRepository;
import vn.iotstar.repository.UserRepository;
import vn.iotstar.util.Constants;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class WebAppIntegrationTests {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    @Test
    void registerLoginAndLogoutFlowWorks() throws Exception {
        // 1. Register new user
        mockMvc.perform(post("/register")
                        .param("username", "sinhvien01")
                        .param("fullname", "Sinh Viên Test")
                        .param("email", "sv01@hcmute.edu.vn")
                        .param("password", "secret123")
                        .param("confirmPassword", "secret123")
                        .param("phone", "0912345679"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/login"));

        assertTrue(userRepository.existsByUsernameIgnoreCase("sinhvien01"));

        // 2. Login as newly registered user -> redirects to /home
        MockHttpSession userSession = (MockHttpSession) mockMvc.perform(post("/login")
                        .param("username", "sinhvien01")
                        .param("password", "secret123"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/home"))
                .andReturn().getRequest().getSession();

        // 3. Regular user cannot access /admin/categories
        mockMvc.perform(get("/admin/categories").session(userSession))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/home?error=forbidden"));

        // 4. Logout invalidates session and redirects to /login?logout=success
        mockMvc.perform(get("/logout").session(userSession))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/login?logout=success"));

        assertTrue(userSession.isInvalid());
    }

    @Test
    void adminCanSearchPaginateAndCrudCategories() throws Exception {
        MockHttpSession adminSession = loginAsAdmin();

        // 1. List categories page 1 (5 per page, 12 seeded)
        mockMvc.perform(get("/admin/categories").session(adminSession)
                        .param("page", "1")
                        .param("size", "5"))
                .andExpect(status().isOk())
                .andExpect(view().name("admin/category-list"))
                .andExpect(model().attribute("currentPage", 1))
                .andExpect(model().attribute("totalPages", 3));

        // 2. Search categories
        mockMvc.perform(get("/admin/categories").session(adminSession)
                        .param("keyword", "Spring Boot"))
                .andExpect(status().isOk())
                .andExpect(model().attribute("totalItems", 1L));

        // 3. Create category
        mockMvc.perform(post("/admin/categories/save").session(adminSession)
                        .param("categoryName", "Danh Mục Kiểm Thử")
                        .param("images", "https://placehold.co/120x80")
                        .param("status", "1"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/categories"));

        Category created = categoryRepository.findAll().stream()
                .filter(c -> "Danh Mục Kiểm Thử".equals(c.getCategoryName()))
                .findFirst()
                .orElseThrow();

        // 4. Edit category
        mockMvc.perform(post("/admin/categories/save").session(adminSession)
                        .param("categoryId", created.getCategoryId().toString())
                        .param("categoryName", "Danh Mục Đã Cập Nhật")
                        .param("status", "0"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/categories"));

        Category updated = categoryRepository.findById(created.getCategoryId()).orElseThrow();
        assertTrue("Danh Mục Đã Cập Nhật".equals(updated.getCategoryName()));
        assertTrue(updated.getStatus() == 0);

        // 5. Delete category
        mockMvc.perform(get("/admin/categories/delete/" + created.getCategoryId()).session(adminSession))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/categories"));

        assertFalse(categoryRepository.existsById(created.getCategoryId()));
    }

    @Test
    void adminCanSearchPaginateAndCrudUsers() throws Exception {
        MockHttpSession adminSession = loginAsAdmin();

        // 1. Search users with pagination
        mockMvc.perform(get("/admin/users").session(adminSession)
                        .param("keyword", "hcmute.edu.vn")
                        .param("page", "1")
                        .param("size", "5"))
                .andExpect(status().isOk())
                .andExpect(view().name("admin/user-list"));

        // 2. Add user via admin
        mockMvc.perform(post("/admin/users/save").session(adminSession)
                        .param("username", "cruduser01")
                        .param("fullName", "Người Dùng CRUD")
                        .param("email", "crud01@hcmute.edu.vn")
                        .param("password", "123456")
                        .param("phone", "0933445566")
                        .param("roleid", "2")
                        .param("status", "1"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/users"));

        User created = userRepository.findByUsername("cruduser01").orElseThrow();
        assertTrue(created.getRoleid() == Constants.ROLE_MANAGER);

        // 3. Update user keeping password when left blank
        String oldPasswordHash = created.getPassword();
        mockMvc.perform(post("/admin/users/save").session(adminSession)
                        .param("id", created.getId().toString())
                        .param("username", "cruduser01")
                        .param("fullName", "Người Dùng Đã Sửa")
                        .param("email", "crud01@hcmute.edu.vn")
                        .param("password", "")
                        .param("phone", "0933445566")
                        .param("roleid", "5")
                        .param("status", "0"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/users"));

        User updated = userRepository.findById(created.getId()).orElseThrow();
        assertTrue("Người Dùng Đã Sửa".equals(updated.getFullName()));
        assertTrue(oldPasswordHash.equals(updated.getPassword()));
        assertTrue(updated.getStatus() == 0);

        // 4. Delete user
        mockMvc.perform(get("/admin/users/delete/" + created.getId()).session(adminSession))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/users"));

        assertFalse(userRepository.existsById(created.getId()));

        // 5. Admin cannot delete own account
        User admin = userRepository.findByUsername("admin").orElseThrow();
        mockMvc.perform(get("/admin/users/delete/" + admin.getId()).session(adminSession))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/users"));
        assertTrue(userRepository.existsById(admin.getId()));
    }

    @Test
    void validationAndAuthorizationGuardsWork() throws Exception {
        // 1. Unauthenticated requests to admin pages redirect to login
        mockMvc.perform(get("/admin/categories"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/login?error=login_required"));

        mockMvc.perform(get("/admin/users"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/login?error=login_required"));

        // 2. Duplicate username (case-insensitive) registration fails cleanly
        mockMvc.perform(post("/register")
                        .param("username", "ADMIN")
                        .param("fullname", "Duplicate Admin")
                        .param("email", "dup@hcmute.edu.vn")
                        .param("password", "secret123")
                        .param("confirmPassword", "secret123"))
                .andExpect(status().isOk())
                .andExpect(view().name("register"))
                .andExpect(model().attributeExists("alert"));

        // 2b. Login by email (case-insensitive) works
        mockMvc.perform(post("/login")
                        .param("username", "ADMIN@IOTSTAR.VN")
                        .param("password", "1234@a$"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/categories"));

        // 3. Locked user cannot log in
        mockMvc.perform(post("/login")
                        .param("username", "nguyenhung")
                        .param("password", "1234@a$"))
                .andExpect(status().isOk())
                .andExpect(view().name("login"))
                .andExpect(model().attributeExists("alert"));

        // 4. Stored password in database is SHA-256 hashed, not plain text
        User regular = userRepository.findByUsername("user").orElseThrow();
        assertNotEquals("1234@a$", regular.getPassword());
        assertTrue(regular.getPassword().length() == 64);

        // 5. Type mismatch on admin route handled cleanly without 500
        MockHttpSession adminSession = loginAsAdmin();
        mockMvc.perform(get("/admin/categories/edit/invalid-id").session(adminSession))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/home"));
    }

    private MockHttpSession loginAsAdmin() throws Exception {
        return (MockHttpSession) mockMvc.perform(post("/login")
                        .param("username", "admin")
                        .param("password", "1234@a$"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/admin/categories"))
                .andReturn().getRequest().getSession();
    }
}
