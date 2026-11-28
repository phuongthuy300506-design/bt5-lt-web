<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="pageTitle" value="${isEdit ? 'Cập Nhật User' : 'Thêm Mới User'} - Admin" scope="request"/>
<c:set var="activeNav" value="users" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="row justify-content-center">
    <div class="col-md-9 col-lg-7">
        <div class="panel-card p-4 p-md-5">
            <div class="d-flex justify-content-between align-items-center mb-4 pb-3 border-bottom border-secondary border-opacity-25">
                <div>
                    <h4 class="fw-bold text-white mb-1">
                        <i class="fa-solid ${isEdit ? 'fa-user-pen text-warning' : 'fa-user-plus text-danger'} me-2"></i>
                        ${isEdit ? 'Cập Nhật Người Dùng' : 'Thêm Mới Người Dùng'}
                    </h4>
                    <p class="text-secondary small mb-0">
                        <c:choose>
                            <c:when test="${isEdit}">Chỉnh sửa thông tin tài khoản #${user.id}</c:when>
                            <c:otherwise>Tạo tài khoản mới từ trang quản trị</c:otherwise>
                        </c:choose>
                    </p>
                </div>
                <a href="<c:url value='/admin/users'/>" class="btn btn-outline-light btn-sm border-secondary">
                    <i class="fa-solid fa-arrow-left me-1"></i>Quay lại
                </a>
            </div>

            <form action="<c:url value='/admin/users/save'/>" method="post" enctype="multipart/form-data"
                  class="needs-validation" novalidate>
                <c:if test="${isEdit}">
                    <input type="hidden" name="id" value="${user.id}">
                </c:if>

                <div class="row g-3">
                    <div class="col-md-6">
                        <label for="username" class="form-label text-light small fw-semibold">
                            Tên đăng nhập <span class="text-danger">*</span>
                        </label>
                        <input type="text" id="username" name="username" class="form-control form-control-dark"
                               value="<c:out value='${user.username}'/>"
                               pattern="^[a-zA-Z0-9_.]{3,30}$" required>
                        <div class="invalid-feedback">3-30 ký tự (chữ, số, dấu chấm hoặc gạch dưới).</div>
                    </div>

                    <div class="col-md-6">
                        <label for="fullName" class="form-label text-light small fw-semibold">
                            Họ và tên <span class="text-danger">*</span>
                        </label>
                        <input type="text" id="fullName" name="fullName" class="form-control form-control-dark"
                               value="<c:out value='${user.fullName}'/>"
                               minlength="2" maxlength="100" required>
                        <div class="invalid-feedback">Họ và tên từ 2 đến 100 ký tự.</div>
                    </div>

                    <div class="col-md-6">
                        <label for="email" class="form-label text-light small fw-semibold">
                            Email <span class="text-danger">*</span>
                        </label>
                        <input type="email" id="email" name="email" class="form-control form-control-dark"
                               value="<c:out value='${user.email}'/>" required>
                        <div class="invalid-feedback">Vui lòng nhập đúng định dạng email.</div>
                    </div>

                    <div class="col-md-6">
                        <label for="phone" class="form-label text-light small fw-semibold">Số điện thoại</label>
                        <input type="tel" id="phone" name="phone" class="form-control form-control-dark"
                               value="<c:out value='${user.phone}'/>"
                               pattern="^0[0-9]{9}$" placeholder="0912345678">
                        <div class="invalid-feedback">Số điện thoại gồm 10 chữ số bắt đầu bằng 0.</div>
                    </div>

                    <div class="col-md-6">
                        <label for="password" class="form-label text-light small fw-semibold">
                            Mật khẩu <c:if test="${not isEdit}"><span class="text-danger">*</span></c:if>
                        </label>
                        <div class="input-group input-group-dark">
                            <input type="password" id="password" name="password" class="form-control form-control-dark"
                                   minlength="6" ${isEdit ? '' : 'required'}
                                   placeholder="${isEdit ? 'Để trống nếu giữ nguyên mật khẩu cũ' : 'Tối thiểu 6 ký tự'}">
                            <button type="button" class="btn btn-outline-secondary border-secondary text-secondary"
                                    onclick="togglePasswordField('password', this)" title="Hiện/Ẩn mật khẩu">
                                <i class="fa-regular fa-eye"></i>
                            </button>
                            <div class="invalid-feedback">Mật khẩu phải có tối thiểu 6 ký tự.</div>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <label for="roleid" class="form-label text-light small fw-semibold">Vai trò (Role)</label>
                        <select id="roleid" name="roleid" class="form-select form-select-dark">
                            <option value="1" ${user.roleid == 1 ? 'selected' : ''}>Admin (Quản trị viên)</option>
                            <option value="2" ${user.roleid == 2 ? 'selected' : ''}>Manager (Quản lý)</option>
                            <option value="5" ${user.roleid == null or user.roleid == 5 ? 'selected' : ''}>User (Thành viên)</option>
                        </select>
                    </div>

                    <div class="col-md-6">
                        <label for="avatar" class="form-label text-light small fw-semibold">Avatar (URL)</label>
                        <input type="text" id="avatar" name="avatar" class="form-control form-control-dark"
                               value="<c:out value='${user.avatar}'/>" placeholder="https://example.com/avatar.png">
                    </div>

                    <div class="col-md-6">
                        <label for="avatarFile" class="form-label text-light small fw-semibold">Hoặc tải ảnh đại diện</label>
                        <input type="file" id="avatarFile" name="avatarFile" class="form-control form-control-dark"
                               accept="image/png,image/jpeg,image/jpg,image/webp,image/gif">
                    </div>

                    <c:if test="${isEdit and not empty user.avatar}">
                        <div class="col-12">
                            <label class="form-label text-light small fw-semibold d-block">Ảnh đại diện hiện tại</label>
                            <c:choose>
                                <c:when test="${fn:startsWith(user.avatar, 'http')}">
                                    <c:set var="userAvatarSrc" value="${user.avatar}"/>
                                </c:when>
                                <c:otherwise>
                                    <c:url var="userAvatarSrc" value="/image">
                                        <c:param name="fname" value="${user.avatar}"/>
                                    </c:url>
                                </c:otherwise>
                            </c:choose>
                            <img src="${userAvatarSrc}" alt="Avatar Preview" class="rounded-circle border border-secondary shadow-sm"
                                 style="width: 72px; height: 72px; object-fit: cover;"
                                 onerror="this.onerror=null;this.src='https://placehold.co/72x72/0f172a/94a3b8?text=U';">
                        </div>
                    </c:if>

                    <div class="col-12">
                        <label class="form-label text-light small fw-semibold d-block">Trạng thái tài khoản</label>
                        <div class="d-flex gap-4">
                            <div class="form-check">
                                <input class="form-check-input" type="radio" id="userActive" name="status" value="1"
                                       ${user.status == null or user.status == 1 ? 'checked' : ''}>
                                <label class="form-check-label text-white" for="userActive">
                                    <span class="badge rounded-pill bg-success">Hoạt động</span>
                                </label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" id="userLocked" name="status" value="0"
                                       ${user.status == 0 ? 'checked' : ''}>
                                <label class="form-check-label text-white" for="userLocked">
                                    <span class="badge rounded-pill bg-secondary">Khóa</span>
                                </label>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="d-flex justify-content-end gap-2 mt-4 pt-3 border-top border-secondary border-opacity-25">
                    <a href="<c:url value='/admin/users'/>" class="btn btn-outline-secondary px-4 rounded-3">Hủy</a>
                    <button type="submit" class="btn btn-gradient px-4 fw-semibold">
                        <i class="fa-solid fa-floppy-disk me-1"></i>${isEdit ? 'Lưu Thay Đổi' : 'Thêm Mới'}
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
