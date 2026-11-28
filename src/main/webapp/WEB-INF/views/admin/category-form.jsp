<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="pageTitle" value="${isEdit ? 'Cập Nhật Category' : 'Thêm Mới Category'} - Admin" scope="request"/>
<c:set var="activeNav" value="categories" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="row justify-content-center">
    <div class="col-md-8 col-lg-6">
        <div class="panel-card p-4 p-md-5">
            <div class="d-flex justify-content-between align-items-center mb-4 pb-3 border-bottom border-secondary border-opacity-25">
                <div>
                    <h4 class="fw-bold text-white mb-1">
                        <i class="fa-solid ${isEdit ? 'fa-pen-to-square text-warning' : 'fa-folder-plus text-danger'} me-2"></i>
                        ${isEdit ? 'Cập Nhật Danh Mục' : 'Thêm Mới Danh Mục'}
                    </h4>
                    <p class="text-secondary small mb-0">
                        <c:choose>
                            <c:when test="${isEdit}">Chỉnh sửa thông tin danh mục #${category.categoryId}</c:when>
                            <c:otherwise>Nhập thông tin danh mục mới</c:otherwise>
                        </c:choose>
                    </p>
                </div>
                <a href="<c:url value='/admin/categories'/>" class="btn btn-outline-light btn-sm border-secondary">
                    <i class="fa-solid fa-arrow-left me-1"></i>Quay lại
                </a>
            </div>

            <form action="<c:url value='/admin/categories/save'/>" method="post" enctype="multipart/form-data"
                  class="needs-validation" novalidate>
                <c:if test="${isEdit}">
                    <input type="hidden" name="categoryId" value="${category.categoryId}">
                </c:if>

                <div class="mb-3">
                    <label for="categoryName" class="form-label text-light small fw-semibold">
                        Tên danh mục <span class="text-danger">*</span>
                    </label>
                    <input type="text" id="categoryName" name="categoryName" class="form-control form-control-dark"
                           placeholder="Ví dụ: Công nghệ thông tin"
                           value="<c:out value='${category.categoryName}'/>"
                           minlength="2" maxlength="150" required autofocus>
                    <div class="invalid-feedback">Tên danh mục từ 2 đến 150 ký tự.</div>
                </div>

                <div class="mb-3">
                    <label for="images" class="form-label text-light small fw-semibold">Đường dẫn hình ảnh (URL)</label>
                    <input type="text" id="images" name="images" class="form-control form-control-dark"
                           placeholder="https://example.com/image.png"
                           value="<c:out value='${category.images}'/>">
                </div>

                <c:if test="${isEdit and not empty category.images}">
                    <div class="mb-3">
                        <label class="form-label text-light small fw-semibold d-block">Hình ảnh hiện tại</label>
                        <c:choose>
                            <c:when test="${fn:startsWith(category.images, 'http')}">
                                <c:set var="previewSrc" value="${category.images}"/>
                            </c:when>
                            <c:otherwise>
                                <c:url var="previewSrc" value="/image">
                                    <c:param name="fname" value="${category.images}"/>
                                </c:url>
                            </c:otherwise>
                        </c:choose>
                        <img src="${previewSrc}" alt="Preview" class="rounded-3 border border-secondary shadow-sm"
                             style="height: 110px; width: 170px; object-fit: cover;"
                             onerror="this.onerror=null;this.src='https://placehold.co/170x110/0f172a/94a3b8?text=No+Image';">
                    </div>
                </c:if>

                <div class="mb-3">
                    <label for="imageFile" class="form-label text-light small fw-semibold">Hoặc tải lên file hình ảnh</label>
                    <input type="file" id="imageFile" name="imageFile" class="form-control form-control-dark"
                           accept="image/png,image/jpeg,image/jpg,image/webp,image/gif">
                    <div class="form-text text-secondary small">Hỗ trợ .jpg, .jpeg, .png, .webp, .gif (tối đa 5MB)</div>
                </div>

                <div class="mb-4">
                    <label class="form-label text-light small fw-semibold d-block">Trạng thái</label>
                    <div class="d-flex gap-4">
                        <div class="form-check">
                            <input class="form-check-input" type="radio" id="statusActive" name="status" value="1"
                                   ${category.status == null or category.status == 1 ? 'checked' : ''}>
                            <label class="form-check-label text-white" for="statusActive">
                                <span class="badge rounded-pill bg-success">Hoạt động</span>
                            </label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" id="statusLocked" name="status" value="0"
                                   ${category.status == 0 ? 'checked' : ''}>
                            <label class="form-check-label text-white" for="statusLocked">
                                <span class="badge rounded-pill bg-secondary">Khóa</span>
                            </label>
                        </div>
                    </div>
                </div>

                <div class="d-flex justify-content-end gap-2 pt-3 border-top border-secondary border-opacity-25">
                    <a href="<c:url value='/admin/categories'/>" class="btn btn-outline-secondary px-4 rounded-3">Hủy</a>
                    <button type="submit" class="btn btn-gradient px-4 fw-semibold">
                        <i class="fa-solid fa-floppy-disk me-1"></i>${isEdit ? 'Lưu Thay Đổi' : 'Thêm Mới'}
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
