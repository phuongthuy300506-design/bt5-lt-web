package vn.iotstar.controller;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.Optional;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iotstar.entity.User;
import vn.iotstar.service.UserService;
import vn.iotstar.util.Constants;
import vn.iotstar.util.FormValidator;

@Controller
public class AuthController {

    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/login")
    public String showLoginPage(
            @RequestParam(required = false) String logout,
            @RequestParam(required = false) String error,
            HttpServletRequest request,
            HttpSession session,
            Model model) {

        User existing = (User) session.getAttribute(Constants.SESSION_ACCOUNT);
        if (existing != null) {
            return Integer.valueOf(Constants.ROLE_ADMIN).equals(existing.getRoleid())
                    ? "redirect:/admin/categories"
                    : "redirect:/home";
        }

        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if (Constants.COOKIE_REMEMBER.equals(c.getName()) && !c.getValue().isBlank()) {
                    model.addAttribute("rememberUsername", c.getValue());
                    break;
                }
            }
        }

        if ("success".equals(logout)) {
            model.addAttribute("successMsg", "Đăng xuất thành công!");
        }
        if ("login_required".equals(error)) {
            model.addAttribute("alert", "Vui lòng đăng nhập để tiếp tục truy cập!");
        } else if ("locked".equals(error)) {
            model.addAttribute("alert", "Tài khoản của bạn đã bị khóa hoặc không còn tồn tại!");
        }
        return "login";
    }

    @PostMapping("/login")
    public String processLogin(
            @RequestParam(defaultValue = "") String username,
            @RequestParam(defaultValue = "") String password,
            @RequestParam(required = false) String remember,
            HttpServletResponse response,
            HttpSession session,
            Model model) {

        String trimmedUser = username.trim();
        if (trimmedUser.length() < 3) {
            model.addAttribute("alert", "Tên đăng nhập hoặc email phải từ 3 ký tự trở lên!");
            model.addAttribute("username", trimmedUser);
            return "login";
        }
        if (password.trim().length() < 6) {
            model.addAttribute("alert", "Mật khẩu phải có ít nhất 6 ký tự!");
            model.addAttribute("username", trimmedUser);
            return "login";
        }

        Optional<User> userOpt = userService.login(trimmedUser, password);
        if (userOpt.isEmpty()) {
            model.addAttribute("alert", "Tên đăng nhập hoặc mật khẩu không chính xác!");
            model.addAttribute("username", trimmedUser);
            return "login";
        }

        User user = userOpt.get();
        if (user.getStatus() == null || user.getStatus() != Constants.STATUS_ACTIVE) {
            model.addAttribute("alert", "Tài khoản này đang bị khóa. Vui lòng liên hệ Quản trị viên!");
            model.addAttribute("username", trimmedUser);
            return "login";
        }

        session.setAttribute(Constants.SESSION_ACCOUNT, user);

        Cookie cookie = new Cookie(Constants.COOKIE_REMEMBER,
                ("on".equals(remember) || "true".equals(remember)) ? user.getUsername() : "");
        cookie.setMaxAge(("on".equals(remember) || "true".equals(remember)) ? 7 * 24 * 60 * 60 : 0);
        cookie.setPath("/");
        cookie.setHttpOnly(true);
        response.addCookie(cookie);

        if (user.getRoleid() != null && user.getRoleid() == Constants.ROLE_ADMIN) {
            return "redirect:/admin/categories";
        }
        return "redirect:/home";
    }

    @GetMapping("/register")
    public String showRegisterPage(HttpSession session) {
        if (session.getAttribute(Constants.SESSION_ACCOUNT) != null) {
            return "redirect:/home";
        }
        return "register";
    }

    @PostMapping("/register")
    public String processRegister(
            @RequestParam(defaultValue = "") String username,
            @RequestParam(defaultValue = "") String fullname,
            @RequestParam(defaultValue = "") String email,
            @RequestParam(defaultValue = "") String password,
            @RequestParam(defaultValue = "") String confirmPassword,
            @RequestParam(defaultValue = "") String phone,
            RedirectAttributes redirectAttributes,
            Model model) {

        String trimmedUsername = username.trim();
        String trimmedFullname = fullname.trim();
        String trimmedEmail = email.trim();
        String trimmedPhone = phone.trim();

        String errorMsg = validateRegistration(trimmedUsername, trimmedFullname, trimmedEmail,
                password, confirmPassword, trimmedPhone);
        if (errorMsg != null) {
            model.addAttribute("alert", errorMsg);
            model.addAttribute("username", trimmedUsername);
            model.addAttribute("fullname", trimmedFullname);
            model.addAttribute("email", trimmedEmail);
            model.addAttribute("phone", trimmedPhone);
            return "register";
        }

        User newUser = new User();
        newUser.setUsername(trimmedUsername);
        newUser.setFullName(trimmedFullname);
        newUser.setEmail(trimmedEmail);
        newUser.setPassword(password);
        newUser.setPhone(trimmedPhone);
        userService.register(newUser);

        redirectAttributes.addFlashAttribute("successMsg",
                "Đăng ký tài khoản thành công! Bạn có thể đăng nhập ngay với tên '" + trimmedUsername + "'.");
        return "redirect:/login";
    }

    @RequestMapping(value = "/logout", method = {RequestMethod.GET, RequestMethod.POST})
    public String logout(HttpServletRequest request, HttpServletResponse response) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.removeAttribute(Constants.SESSION_ACCOUNT);
            session.invalidate();
        }
        Cookie cookie = new Cookie(Constants.COOKIE_REMEMBER, "");
        cookie.setMaxAge(0);
        cookie.setPath("/");
        response.addCookie(cookie);
        return "redirect:/login?logout=success";
    }

    private String validateRegistration(String username, String fullname, String email,
                                        String password, String confirmPassword, String phone) {
        if (!FormValidator.isValidUsername(username)) {
            return "Tên đăng nhập từ 3 - 30 ký tự, chỉ gồm chữ cái, số, dấu chấm hoặc gạch dưới!";
        }
        if (!FormValidator.isValidFullName(fullname)) {
            return "Họ và tên không được để trống (từ 2 đến 100 ký tự)!";
        }
        if (!FormValidator.isValidEmail(email)) {
            return "Địa chỉ email không đúng định dạng!";
        }
        if (!FormValidator.isValidPassword(password)) {
            return "Mật khẩu phải có ít nhất 6 ký tự!";
        }
        if (!password.equals(confirmPassword)) {
            return "Mật khẩu xác nhận không khớp!";
        }
        if (!FormValidator.isValidPhone(phone)) {
            return "Số điện thoại phải gồm 10 chữ số và bắt đầu bằng số 0!";
        }
        if (userService.existsByUsername(username)) {
            return "Tên đăng nhập '" + username + "' đã tồn tại!";
        }
        if (userService.existsByEmail(email)) {
            return "Email '" + email + "' đã được sử dụng!";
        }
        return null;
    }
}
