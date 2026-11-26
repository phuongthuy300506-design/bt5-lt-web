<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Trang Chủ - HCMUTE Portal" scope="request"/>
<c:set var="activeNav" value="home" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="panel-card p-4 p-lg-5 mb-4">
    <div class="row align-items-center g-4">
        <div class="col-lg-8">
            <div class="d-inline-flex align-items-center gap-2 px-3 py-1 rounded-pill mb-3 small fw-semibold"
                 style="background: rgba(239, 68, 68, 0.14); color: #fda4af; border: 1px solid rgba(239, 68, 68, 0.28);">
                <i class="fa-solid fa-shield-halved"></i>
                <span>Spring Boot 4.0 &bull; Jakarta JSP / JSTL &bull; Yêu cầu 1</span>
            </div>
            <h1 class="display-6 fw-bold text-white mb-3">
                Hệ Thống Đăng Ký, Đăng Nhập &amp; Đăng Xuất
            </h1>
            <p class="text-secondary fs-6 mb-4" style="max-width: 640px;">
                Bài tập 5 môn Lập trình Web: Chức năng đăng ký tài khoản, đăng nhập (hỗ trợ Remember Me),
                mã hóa mật khẩu SHA-256, quản lý Session và phân quyền người dùng.
            </p>
            <div class="d-flex flex-wrap gap-2">
                <c:choose>
                    <c:when test="${sessionScope.account == null}">
                        <a href="<c:url value='/login'/>" class="btn btn-gradient px-4 py-2 fw-semibold">
                            <i class="fa-solid fa-right-to-bracket me-2"></i>Đăng Nhập Ngay
                        </a>
                        <a href="<c:url value='/register'/>" class="btn btn-outline-light px-4 py-2 border-secondary">
                            <i class="fa-solid fa-user-plus me-2"></i>Đăng Ký Tài Khoản
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value='/profile'/>" class="btn btn-gradient px-4 py-2 fw-semibold">
                            <i class="fa-solid fa-id-card me-2"></i>Hồ Sơ Cá Nhân
                        </a>
                        <a href="<c:url value='/logout'/>" class="btn btn-outline-danger px-4 py-2">
                            <i class="fa-solid fa-right-from-bracket me-2"></i>Đăng Xuất
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="p-4 rounded-4 border" style="background: rgba(11, 17, 32, 0.72); border-color: rgba(148, 163, 184, 0.16) !important;">
                <div class="text-secondary small text-uppercase fw-semibold mb-3">Thông Tin Hệ Thống</div>
                <div class="d-flex justify-content-between align-items-center">
                    <div class="d-flex align-items-center gap-3">
                        <span class="rounded-3 d-inline-flex align-items-center justify-content-center bg-info bg-opacity-10 text-info"
                              style="width: 42px; height: 42px;">
                            <i class="fa-solid fa-users fs-5"></i>
                        </span>
                        <div>
                            <div class="text-white fw-semibold">Tài Khoản</div>
                            <div class="text-secondary small">Đã đăng ký</div>
                        </div>
                    </div>
                    <span class="fs-3 fw-bold text-info">${totalUsers}</span>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="row g-4">
    <div class="col-md-4">
        <div class="panel-card feature-card p-4 h-100">
            <div class="rounded-3 d-inline-flex align-items-center justify-content-center bg-danger bg-opacity-10 text-danger mb-3"
                 style="width: 48px; height: 48px;">
                <i class="fa-solid fa-user-plus fs-4"></i>
            </div>
            <h5 class="fw-bold text-white mb-2">Đăng Ký Tài Khoản</h5>
            <p class="text-secondary small mb-0">
                Kiểm tra đầu vào, chống trùng lặp username/email (không phân biệt hoa/thường) và mã hóa SHA-256.
            </p>
        </div>
    </div>
    <div class="col-md-4">
        <div class="panel-card feature-card p-4 h-100">
            <div class="rounded-3 d-inline-flex align-items-center justify-content-center bg-info bg-opacity-10 text-info mb-3"
                 style="width: 48px; height: 48px;">
                <i class="fa-solid fa-right-to-bracket fs-4"></i>
            </div>
            <h5 class="fw-bold text-white mb-2">Đăng Nhập &amp; Remember Me</h5>
            <p class="text-secondary small mb-0">
                Đăng nhập bằng username hoặc email, kiểm tra trạng thái tài khoản và lưu phiên làm việc bằng Session.
            </p>
        </div>
    </div>
    <div class="col-md-4">
        <div class="panel-card feature-card p-4 h-100">
            <div class="rounded-3 d-inline-flex align-items-center justify-content-center bg-warning bg-opacity-10 text-warning mb-3"
                 style="width: 48px; height: 48px;">
                <i class="fa-solid fa-right-from-bracket fs-4"></i>
            </div>
            <h5 class="fw-bold text-white mb-2">Đăng Xuất &amp; Phân Quyền</h5>
            <p class="text-secondary small mb-0">
                Hủy session, xóa cookie ghi nhớ khi đăng xuất và bảo vệ route bằng Interceptor.
            </p>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
