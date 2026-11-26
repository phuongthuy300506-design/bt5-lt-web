<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Đăng Nhập - HCMUTE Portal" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="row justify-content-center py-2">
    <div class="col-md-7 col-lg-5">
        <div class="panel-card p-4 p-md-5">
            <div class="text-center mb-4">
                <div class="brand-badge mx-auto mb-3" style="width: 52px; height: 52px; border-radius: 14px;">
                    <i class="fa-solid fa-right-to-bracket fs-4"></i>
                </div>
                <h3 class="fw-bold text-white mb-1">Chào Mừng Trở Lại</h3>
                <p class="text-secondary small mb-0">Đăng nhập để truy cập hệ thống Spring Boot 4</p>
            </div>

            <form action="<c:url value='/login'/>" method="post" class="needs-validation" novalidate>
                <div class="mb-3">
                    <label for="username" class="form-label text-light small fw-semibold">
                        Tên đăng nhập hoặc Email <span class="text-danger">*</span>
                    </label>
                    <div class="input-group input-group-dark">
                        <span class="input-group-text"><i class="fa-regular fa-user"></i></span>
                        <input type="text" id="username" name="username" class="form-control form-control-dark"
                               placeholder="Nhập username hoặc email"
                               value="<c:out value='${not empty username ? username : rememberUsername}'/>"
                               minlength="3" required autofocus>
                        <div class="invalid-feedback">Vui lòng nhập tên đăng nhập hoặc email (tối thiểu 3 ký tự).</div>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label text-light small fw-semibold">
                        Mật khẩu <span class="text-danger">*</span>
                    </label>
                    <div class="input-group input-group-dark">
                        <span class="input-group-text"><i class="fa-solid fa-lock"></i></span>
                        <input type="password" id="password" name="password" class="form-control form-control-dark"
                               placeholder="Nhập mật khẩu" minlength="6" required>
                        <button type="button" class="btn btn-outline-secondary border-secondary text-secondary"
                                onclick="togglePasswordField('password', this)" title="Hiện/Ẩn mật khẩu">
                            <i class="fa-regular fa-eye"></i>
                        </button>
                        <div class="invalid-feedback">Mật khẩu tối thiểu 6 ký tự.</div>
                    </div>
                </div>

                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="remember" name="remember"
                               ${not empty rememberUsername ? 'checked' : ''}>
                        <label class="form-check-label small text-secondary" for="remember">
                            Ghi nhớ tài khoản
                        </label>
                    </div>
                </div>

                <button type="submit" class="btn btn-gradient w-100 fw-semibold py-2 mb-3">
                    <i class="fa-solid fa-right-to-bracket me-2"></i>Đăng Nhập
                </button>

                <div class="text-center small text-secondary mb-4">
                    Chưa có tài khoản?
                    <a href="<c:url value='/register'/>" class="text-info text-decoration-none fw-semibold">
                        Đăng ký ngay
                    </a>
                </div>

                <div class="p-3 rounded-3 border small" style="background: rgba(11, 17, 32, 0.7); border-color: rgba(148, 163, 184, 0.16) !important;">
                    <div class="fw-semibold text-light mb-2">
                        <i class="fa-solid fa-key me-1 text-warning"></i>Điền nhanh tài khoản mẫu:
                    </div>
                    <div class="d-flex gap-2 flex-wrap">
                        <button type="button" class="btn btn-sm btn-outline-danger"
                                onclick="fillDemoAccount('admin', '1234@a$')">
                            <i class="fa-solid fa-shield-halved me-1"></i>Admin (admin)
                        </button>
                        <button type="button" class="btn btn-sm btn-outline-info"
                                onclick="fillDemoAccount('user', '1234@a$')">
                            <i class="fa-solid fa-user me-1"></i>User (user)
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function fillDemoAccount(u, p) {
        document.getElementById('username').value = u;
        document.getElementById('password').value = p;
    }
</script>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
