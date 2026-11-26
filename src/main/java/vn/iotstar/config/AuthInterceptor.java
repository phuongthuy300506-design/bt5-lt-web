package vn.iotstar.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.Optional;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;
import vn.iotstar.entity.User;
import vn.iotstar.service.UserService;
import vn.iotstar.util.Constants;

@Component
public class AuthInterceptor implements HandlerInterceptor {

    private final UserService userService;

    public AuthInterceptor(UserService userService) {
        this.userService = userService;
    }

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String uri = request.getRequestURI();
        String ctx = request.getContextPath();
        String path = uri.substring(ctx.length());

        HttpSession session = request.getSession(false);
        User sessionAccount = session != null ? (User) session.getAttribute(Constants.SESSION_ACCOUNT) : null;

        if (sessionAccount == null || sessionAccount.getId() == null) {
            response.sendRedirect(ctx + "/login?error=login_required");
            return false;
        }

        Optional<User> freshOpt = userService.findById(sessionAccount.getId());
        if (freshOpt.isEmpty() || freshOpt.get().getStatus() == null
                || freshOpt.get().getStatus() != Constants.STATUS_ACTIVE) {
            session.invalidate();
            response.sendRedirect(ctx + "/login?error=locked");
            return false;
        }

        User freshAccount = freshOpt.get();
        session.setAttribute(Constants.SESSION_ACCOUNT, freshAccount);

        if (path.startsWith("/admin")
                && (freshAccount.getRoleid() == null || freshAccount.getRoleid() != Constants.ROLE_ADMIN)) {
            response.sendRedirect(ctx + "/home?error=forbidden");
            return false;
        }

        return true;
    }
}
