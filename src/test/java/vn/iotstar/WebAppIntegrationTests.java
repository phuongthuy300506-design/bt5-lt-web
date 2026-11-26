package vn.iotstar;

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
import vn.iotstar.entity.User;
import vn.iotstar.repository.UserRepository;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles("test")
class WebAppIntegrationTests {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private UserRepository userRepository;

    @Test
    void registerLoginAndLogoutFlowWorks() throws Exception {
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

        MockHttpSession userSession = (MockHttpSession) mockMvc.perform(post("/login")
                        .param("username", "sinhvien01")
                        .param("password", "secret123"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/home"))
                .andReturn().getRequest().getSession();

        mockMvc.perform(get("/profile").session(userSession))
                .andExpect(status().isOk())
                .andExpect(view().name("profile"));

        mockMvc.perform(get("/logout").session(userSession))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/login?logout=success"));

        assertTrue(userSession.isInvalid());
    }

    @Test
    void validationAndAuthorizationGuardsWork() throws Exception {
        mockMvc.perform(get("/profile"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/login?error=login_required"));

        mockMvc.perform(post("/register")
                        .param("username", "ADMIN")
                        .param("fullname", "Duplicate Admin")
                        .param("email", "dup@hcmute.edu.vn")
                        .param("password", "secret123")
                        .param("confirmPassword", "secret123"))
                .andExpect(status().isOk())
                .andExpect(view().name("register"))
                .andExpect(model().attributeExists("alert"));

        mockMvc.perform(post("/login")
                        .param("username", "ADMIN@IOTSTAR.VN")
                        .param("password", "1234@a$"))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/home"));

        mockMvc.perform(post("/login")
                        .param("username", "nguyenhung")
                        .param("password", "1234@a$"))
                .andExpect(status().isOk())
                .andExpect(view().name("login"))
                .andExpect(model().attributeExists("alert"));

        User regular = userRepository.findByUsername("user").orElseThrow();
        assertNotEquals("1234@a$", regular.getPassword());
        assertTrue(regular.getPassword().length() == 64);
    }
}
