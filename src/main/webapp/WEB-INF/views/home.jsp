<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Trang Chủ - HCMUTE Portal" scope="request"/>
<c:set var="activeNav" value="home" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="panel-card p-4 p-lg-5 mb-4 position-relative overflow-hidden">
    <div class="row align-items-center g-4">
        <div class="col-lg-8">
            <div class="d-inline-flex align-items-center gap-2 px-3 py-1 rounded-pill mb-3 small fw-semibold"
                 style="background: rgba(239, 68, 68, 0.14); color: #fda4af; border: 1px solid rgba(239, 68, 68, 0.28);">
                <i class="fa-solid fa-sparkles"></i>
                <span>Spring Boot 4.0 &bull; Jakarta JSP / JSTL &bull; Spring Data JPA</span>
            </div>
            <h1 class="display-6 fw-bold text-white mb-3">
                Hệ Thống Quản Trị &amp; Xác Thực Tài Khoản
            </h1>
            <p class="text-secondary fs-6 mb-4" style="max-width: 640px;">
                Nền tảng thực hành Bài tập 5 môn Lập trình Web: Đăng ký tài khoản, Đăng nhập, Đăng xuất,
                bảo mật SHA-256, phân quyền Admin và quản trị CRUD bảng <strong>Category</strong> &amp; <strong>User</strong>.
            </p>
            <div class="d-flex flex-wrap gap-2">
                <c:choose>
                    <c:when test="${sessionScope.account == null}">
                        <a href="<c:url value='/login'/>" class="btn btn-gradient px-4 py-2 fw-semibold">
                            <i class="fa-solid fa-right-to-bracket me-2"></i>Đăng Nhập Ngay
                        </a>
                        <a href="<c:url value='/register'/>" class="btn btn-outline-light px-4 py-2 border-secondary">
                            <i class="fa-solid fa-user-plus me-2"></i>Tạo Tài Khoản Mới
                        </a>
                    </c:when>
                    <c:when test="${sessionScope.account.roleid == 1}">
                        <a href="<c:url value='/admin/categories'/>" class="btn btn-warning text-dark fw-semibold px-4 py-2 rounded-3">
                            <i class="fa-solid fa-tags me-2"></i>Quản Lý Category
                        </a>
                        <a href="<c:url value='/admin/users'/>" class="btn btn-info text-dark fw-semibold px-4 py-2 rounded-3">
                            <i class="fa-solid fa-users-gear me-2"></i>Quản Lý User
                        </a>
                        <a href="<c:url value='/profile'/>" class="btn btn-outline-light px-3 py-2 border-secondary">
                            <i class="fa-solid fa-id-card me-2"></i>Hồ Sơ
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
                <div class="text-secondary small text-uppercase fw-semibold mb-3">Thống Kê Hệ Thống</div>
                <div class="d-flex justify-content-between align-items-center mb-3 pb-3 border-bottom border-secondary border-opacity-25">
                    <div class="d-flex align-items-center gap-3">
                        <span class="rounded-3 d-inline-flex align-items-center justify-content-center bg-warning bg-opacity-10 text-warning"
                              style="width: 42px; height: 42px;">
                            <i class="fa-solid fa-tags fs-5"></i>
                        </span>
                        <div>
                            <div class="text-white fw-semibold">Danh Mục</div>
                            <div class="text-secondary small">Bảng Category</div>
                        </div>
                    </div>
                    <span class="fs-3 fw-bold text-warning">${totalCategories}</span>
                </div>
                <div class="d-flex justify-content-between align-items-center">
                    <div class="d-flex align-items-center gap-3">
                        <span class="rounded-3 d-inline-flex align-items-center justify-content-center bg-info bg-opacity-10 text-info"
                              style="width: 42px; height: 42px;">
                            <i class="fa-solid fa-users fs-5"></i>
                        </span>
                        <div>
                            <div class="text-white fw-semibold">Tài Khoản</div>
                            <div class="text-secondary small">Bảng User</div>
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
                <i class="fa-solid fa-shield-halved fs-4"></i>
            </div>
            <h5 class="fw-bold text-white mb-2">Đăng Ký, Login &amp; Logout</h5>
            <p class="text-secondary small mb-0">
                Kiểm tra đầu vào, chống trùng lặp username/email, mã hóa SHA-256, Cookie Remember Me và phân quyền theo Session.
            </p>
        </div>
    </div>
    <div class="col-md-4">
        <div class="panel-card feature-card p-4 h-100">
            <div class="rounded-3 d-inline-flex align-items-center justify-content-center bg-warning bg-opacity-10 text-warning mb-3"
                 style="width: 48px; height: 48px;">
                <i class="fa-solid fa-tags fs-4"></i>
            </div>
            <h5 class="fw-bold text-white mb-2">Admin CRUD Category</h5>
            <p class="text-secondary small mb-0">
                Quản lý danh mục (Thêm, Xem, Sửa, Xóa), hỗ trợ tải ảnh Multipart, tìm kiếm từ khóa/trạng thái và phân trang JPA.
            </p>
        </div>
    </div>
    <div class="col-md-4">
        <div class="panel-card feature-card p-4 h-100">
            <div class="rounded-3 d-inline-flex align-items-center justify-content-center bg-info bg-opacity-10 text-info mb-3"
                 style="width: 48px; height: 48px;">
                <i class="fa-solid fa-users-gear fs-4"></i>
            </div>
            <h5 class="fw-bold text-white mb-2">Admin CRUD User</h5>
            <p class="text-secondary small mb-0">
                Quản lý tài khoản người dùng, phân vai trò (Admin/Manager/User), tìm kiếm đa trường và phân trang mượt mà.
            </p>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
