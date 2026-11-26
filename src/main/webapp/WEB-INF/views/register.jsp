<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Đăng Ký Tài Khoản - HCMUTE Portal" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="row justify-content-center py-2">
    <div class="col-md-8 col-lg-6">
        <div class="panel-card p-4 p-md-5">
            <div class="text-center mb-4">
                <div class="brand-badge mx-auto mb-3" style="width: 52px; height: 52px; border-radius: 14px;">
                    <i class="fa-solid fa-user-plus fs-4"></i>
                </div>
                <h3 class="fw-bold text-white mb-1">Đăng Ký Tài Khoản</h3>
                <p class="text-secondary small mb-0">Tạo tài khoản thành viên mới (mã hóa SHA-256)</p>
            </div>

            <form action="<c:url value='/register'/>" method="post" class="needs-validation" novalidate>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label for="username" class="form-label text-light small fw-semibold">
                            Tên đăng nhập <span class="text-danger">*</span>
                        </label>
                        <div class="input-group input-group-dark">
                            <span class="input-group-text"><i class="fa-solid fa-at"></i></span>
                            <input type="text" id="username" name="username" class="form-control form-control-dark"
                                   placeholder="vd: nguyenvana" value="<c:out value='${username}'/>"
                                   pattern="^[a-zA-Z0-9_.]{3,30}$" required autofocus>
                            <div class="invalid-feedback">3-30 ký tự (chữ, số, dấu chấm hoặc gạch dưới).</div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="fullname" class="form-label text-light small fw-semibold">
                            Họ và tên <span class="text-danger">*</span>
                        </label>
                        <div class="input-group input-group-dark">
                            <span class="input-group-text"><i class="fa-regular fa-id-card"></i></span>
                            <input type="text" id="fullname" name="fullname" class="form-control form-control-dark"
                                   placeholder="vd: Nguyễn Văn A" value="<c:out value='${fullname}'/>"
                                   minlength="2" maxlength="100" required>
                            <div class="invalid-feedback">Vui lòng nhập họ và tên (2-100 ký tự).</div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="email" class="form-label text-light small fw-semibold">
                            Email <span class="text-danger">*</span>
                        </label>
                        <div class="input-group input-group-dark">
                            <span class="input-group-text"><i class="fa-regular fa-envelope"></i></span>
                            <input type="email" id="email" name="email" class="form-control form-control-dark"
                                   placeholder="name@example.com" value="<c:out value='${email}'/>" required>
                            <div class="invalid-feedback">Vui lòng nhập email hợp lệ.</div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="phone" class="form-label text-light small fw-semibold">Số điện thoại</label>
                        <div class="input-group input-group-dark">
                            <span class="input-group-text"><i class="fa-solid fa-phone"></i></span>
                            <input type="tel" id="phone" name="phone" class="form-control form-control-dark"
                                   placeholder="0912345678" value="<c:out value='${phone}'/>"
                                   pattern="^0[0-9]{9}$">
                            <div class="invalid-feedback">Số điện thoại gồm 10 số, bắt đầu bằng số 0.</div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="password" class="form-label text-light small fw-semibold">
                            Mật khẩu <span class="text-danger">*</span>
                        </label>
                        <div class="input-group input-group-dark">
                            <span class="input-group-text"><i class="fa-solid fa-lock"></i></span>
                            <input type="password" id="password" name="password" class="form-control form-control-dark"
                                   placeholder="Tối thiểu 6 ký tự" minlength="6" required
                                   oninput="syncConfirmPassword()">
                            <button type="button" class="btn btn-outline-secondary border-secondary text-secondary"
                                    onclick="togglePasswordField('password', this)" title="Hiện/Ẩn mật khẩu">
                                <i class="fa-regular fa-eye"></i>
                            </button>
                            <div class="invalid-feedback">Mật khẩu phải từ 6 ký tự trở lên.</div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="confirmPassword" class="form-label text-light small fw-semibold">
                            Xác nhận mật khẩu <span class="text-danger">*</span>
                        </label>
                        <div class="input-group input-group-dark">
                            <span class="input-group-text"><i class="fa-solid fa-shield-halved"></i></span>
                            <input type="password" id="confirmPassword" name="confirmPassword" class="form-control form-control-dark"
                                   placeholder="Nhập lại mật khẩu" minlength="6" required
                                   oninput="syncConfirmPassword()">
                            <button type="button" class="btn btn-outline-secondary border-secondary text-secondary"
                                    onclick="togglePasswordField('confirmPassword', this)" title="Hiện/Ẩn mật khẩu">
                                <i class="fa-regular fa-eye"></i>
                            </button>
                            <div class="invalid-feedback">Mật khẩu xác nhận không khớp.</div>
                        </div>
                    </div>
                </div>

                <button type="submit" class="btn btn-gradient w-100 fw-semibold py-2 mt-4 mb-3">
                    <i class="fa-solid fa-user-check me-2"></i>Đăng Ký Tài Khoản
                </button>

                <div class="text-center small text-secondary">
                    Đã có tài khoản?
                    <a href="<c:url value='/login'/>" class="text-info text-decoration-none fw-semibold">
                        Đăng nhập ngay
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function syncConfirmPassword() {
        const pwd = document.getElementById('password');
        const confirmPwd = document.getElementById('confirmPassword');
        if (confirmPwd.value && confirmPwd.value !== pwd.value) {
            confirmPwd.setCustomValidity('Mật khẩu xác nhận không khớp');
        } else {
            confirmPwd.setCustomValidity('');
        }
    }
</script>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
