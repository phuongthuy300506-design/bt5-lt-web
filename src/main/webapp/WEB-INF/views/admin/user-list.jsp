<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="pageTitle" value="Quản Lý User - Admin" scope="request"/>
<c:set var="activeNav" value="users" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="panel-card p-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4 pb-3 border-bottom border-secondary border-opacity-25">
        <div>
            <h4 class="fw-bold text-white mb-1">
                <i class="fa-solid fa-users-gear text-info me-2"></i>Quản Lý Người Dùng (User)
            </h4>
            <p class="text-secondary small mb-0">
                Tổng cộng <strong class="text-white">${totalItems}</strong> người dùng &bull; Trang ${currentPage}/${totalPages > 0 ? totalPages : 1}
            </p>
        </div>
        <div class="d-flex gap-2">
            <a href="<c:url value='/admin/users/add'/>" class="btn btn-gradient btn-sm px-3 fw-semibold">
                <i class="fa-solid fa-user-plus me-1"></i>Thêm User
            </a>
            <a href="<c:url value='/admin/categories'/>" class="btn btn-outline-warning btn-sm px-3 rounded-3">
                <i class="fa-solid fa-tags me-1"></i>Quản Lý Category
            </a>
        </div>
    </div>

    <form action="<c:url value='/admin/users'/>" method="get"
          class="row g-2 mb-4 p-3 rounded-3 border"
          style="background: rgba(11, 17, 32, 0.55); border-color: rgba(148, 163, 184, 0.14) !important;">
        <div class="col-md-4">
            <div class="input-group input-group-sm input-group-dark">
                <span class="input-group-text"><i class="fa-solid fa-magnifying-glass"></i></span>
                <input type="text" name="keyword" class="form-control form-control-dark"
                       placeholder="Tìm username, họ tên, email, SĐT..." value="<c:out value='${keyword}'/>">
            </div>
        </div>
        <div class="col-md-2">
            <select name="roleid" class="form-select form-select-sm form-select-dark">
                <option value="">-- Tất cả Role --</option>
                <option value="1" ${roleid == 1 ? 'selected' : ''}>Admin</option>
                <option value="2" ${roleid == 2 ? 'selected' : ''}>Manager</option>
                <option value="5" ${roleid == 5 ? 'selected' : ''}>User</option>
            </select>
        </div>
        <div class="col-md-2">
            <select name="status" class="form-select form-select-sm form-select-dark">
                <option value="">-- Trạng thái --</option>
                <option value="1" ${status == 1 ? 'selected' : ''}>Hoạt động</option>
                <option value="0" ${status == 0 ? 'selected' : ''}>Khóa</option>
            </select>
        </div>
        <div class="col-md-2">
            <select name="size" class="form-select form-select-sm form-select-dark">
                <option value="5" ${pageSize == 5 ? 'selected' : ''}>5 / trang</option>
                <option value="10" ${pageSize == 10 ? 'selected' : ''}>10 / trang</option>
                <option value="20" ${pageSize == 20 ? 'selected' : ''}>20 / trang</option>
            </select>
        </div>
        <div class="col-md-2 d-flex gap-1">
            <button type="submit" class="btn btn-primary btn-sm flex-grow-1 rounded-3">
                <i class="fa-solid fa-filter me-1"></i>Tìm
            </button>
            <a href="<c:url value='/admin/users'/>" class="btn btn-outline-secondary btn-sm rounded-3" title="Đặt lại">
                <i class="fa-solid fa-rotate-left"></i>
            </a>
        </div>
    </form>

    <div class="table-responsive rounded-3 border border-secondary border-opacity-25">
        <table class="table table-dark table-dark-custom table-hover align-middle mb-0">
            <thead>
                <tr class="text-secondary small text-uppercase">
                    <th class="text-center" style="width: 55px;">STT</th>
                    <th>Tài khoản</th>
                    <th>Liên hệ</th>
                    <th class="text-center" style="width: 110px;">Vai trò</th>
                    <th class="text-center" style="width: 120px;">Trạng thái</th>
                    <th class="text-center" style="width: 115px;">Ngày tạo</th>
                    <th class="text-center" style="width: 215px;">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${users}" var="u" varStatus="stt">
                    <tr>
                        <td class="text-center text-secondary fw-semibold">
                            ${(currentPage - 1) * pageSize + stt.index + 1}
                        </td>
                        <td>
                            <div class="d-flex align-items-center gap-2">
                                <c:choose>
                                    <c:when test="${not empty u.avatar && fn:startsWith(u.avatar, 'http')}">
                                        <img src="${u.avatar}" alt="Avatar" class="rounded-circle border border-secondary shadow-sm"
                                             style="width: 40px; height: 40px; object-fit: cover;"
                                             onerror="this.onerror=null;this.src='https://placehold.co/40x40/0f172a/94a3b8?text=U';">
                                    </c:when>
                                    <c:when test="${not empty u.avatar}">
                                        <c:url var="avatarSrc" value="/image">
                                            <c:param name="fname" value="${u.avatar}"/>
                                        </c:url>
                                        <img src="${avatarSrc}" alt="Avatar" class="rounded-circle border border-secondary shadow-sm"
                                             style="width: 40px; height: 40px; object-fit: cover;"
                                             onerror="this.onerror=null;this.src='https://placehold.co/40x40/0f172a/94a3b8?text=U';">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="rounded-circle d-flex align-items-center justify-content-center text-white shadow-sm"
                                             style="width: 40px; height: 40px; background: linear-gradient(135deg, #334155, #1e293b);">
                                            <i class="fa-solid fa-user"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                                <div>
                                    <div class="fw-semibold text-white">
                                        <c:out value="${not empty u.fullName ? u.fullName : u.username}"/>
                                    </div>
                                    <div class="small text-secondary">@<c:out value="${u.username}"/> &bull; ID #${u.id}</div>
                                </div>
                            </div>
                        </td>
                        <td class="small">
                            <div class="text-light"><i class="fa-regular fa-envelope me-1 text-secondary"></i><c:out value="${u.email}"/></div>
                            <div class="text-secondary"><i class="fa-solid fa-phone me-1"></i><c:out value="${not empty u.phone ? u.phone : '---'}"/></div>
                        </td>
                        <td class="text-center">
                            <c:choose>
                                <c:when test="${u.roleid == 1}">
                                    <span class="badge rounded-pill bg-danger px-3">Admin</span>
                                </c:when>
                                <c:when test="${u.roleid == 2}">
                                    <span class="badge rounded-pill bg-warning text-dark px-3">Manager</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge rounded-pill bg-primary px-3">User</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-center">
                            <c:choose>
                                <c:when test="${u.status == 1}">
                                    <span class="badge rounded-pill bg-success bg-opacity-75 px-3"><i class="fa-solid fa-check me-1"></i>Hoạt động</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge rounded-pill bg-secondary px-3"><i class="fa-solid fa-lock me-1"></i>Khóa</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-center small text-secondary">${u.createdDate}</td>
                        <td class="text-center">
                            <div class="btn-group btn-group-sm">
                                <button type="button" class="btn btn-outline-info" title="Xem chi tiết"
                                        data-id="${u.id}"
                                        data-username="<c:out value='${u.username}'/>"
                                        data-fullname="<c:out value='${not empty u.fullName ? u.fullName : u.username}'/>"
                                        data-email="<c:out value='${u.email}'/>"
                                        data-phone="<c:out value='${not empty u.phone ? u.phone : "---"}'/>"
                                        data-role="${u.roleid == 1 ? 'Admin' : (u.roleid == 2 ? 'Manager' : 'User')}"
                                        data-status="${u.status == 1 ? 'Hoạt động' : 'Khóa'}"
                                        data-created="${u.createdDate}"
                                        onclick="openUserModal(this)">
                                    <i class="fa-solid fa-eye"></i> Xem
                                </button>
                                <a href="<c:url value='/admin/users/edit/${u.id}'/>"
                                   class="btn btn-outline-warning" title="Chỉnh sửa">
                                    <i class="fa-solid fa-pen-to-square"></i> Sửa
                                </a>
                                <c:choose>
                                    <c:when test="${sessionScope.account != null && sessionScope.account.id == u.id}">
                                        <button type="button" class="btn btn-outline-secondary" disabled title="Không thể xóa tài khoản đang đăng nhập">
                                            <i class="fa-solid fa-trash"></i> Xóa
                                        </button>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="<c:url value='/admin/users/delete/${u.id}'/>"
                                           class="btn btn-outline-danger" title="Xóa"
                                           onclick="return confirm('Bạn có chắc chắn muốn xóa người dùng #${u.id} này?');">
                                            <i class="fa-solid fa-trash"></i> Xóa
                                        </a>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty users}">
                    <tr>
                        <td colspan="7" class="text-center text-secondary py-5">
                            <i class="fa-solid fa-users-slash fs-2 d-block mb-2"></i>
                            Không tìm thấy người dùng nào phù hợp.
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <c:if test="${totalPages > 1}">
        <nav class="mt-4 d-flex justify-content-between align-items-center flex-wrap gap-2" aria-label="User pagination">
            <div class="small text-secondary">
                Hiển thị trang <strong>${currentPage}</strong> / <strong>${totalPages}</strong> (${totalItems} kết quả)
            </div>
            <ul class="pagination pagination-sm pagination-dark mb-0">
                <c:url var="prevUrl" value="/admin/users">
                    <c:param name="page" value="${currentPage - 1}"/>
                    <c:param name="size" value="${pageSize}"/>
                    <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
                    <c:if test="${roleid != null}"><c:param name="roleid" value="${roleid}"/></c:if>
                    <c:if test="${status != null}"><c:param name="status" value="${status}"/></c:if>
                </c:url>
                <li class="page-item ${currentPage <= 1 ? 'disabled' : ''}">
                    <a class="page-link" href="${currentPage <= 1 ? '#' : prevUrl}">&laquo; Trước</a>
                </li>

                <c:forEach begin="1" end="${totalPages}" var="p">
                    <c:url var="pageUrl" value="/admin/users">
                        <c:param name="page" value="${p}"/>
                        <c:param name="size" value="${pageSize}"/>
                        <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
                        <c:if test="${roleid != null}"><c:param name="roleid" value="${roleid}"/></c:if>
                        <c:if test="${status != null}"><c:param name="status" value="${status}"/></c:if>
                    </c:url>
                    <li class="page-item ${p == currentPage ? 'active' : ''}">
                        <a class="page-link" href="${pageUrl}">${p}</a>
                    </li>
                </c:forEach>

                <c:url var="nextUrl" value="/admin/users">
                    <c:param name="page" value="${currentPage + 1}"/>
                    <c:param name="size" value="${pageSize}"/>
                    <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
                    <c:if test="${roleid != null}"><c:param name="roleid" value="${roleid}"/></c:if>
                    <c:if test="${status != null}"><c:param name="status" value="${status}"/></c:if>
                </c:url>
                <li class="page-item ${currentPage >= totalPages ? 'disabled' : ''}">
                    <a class="page-link" href="${currentPage >= totalPages ? '#' : nextUrl}">Sau &raquo;</a>
                </li>
            </ul>
        </nav>
    </c:if>
</div>

<div class="modal fade" id="userDetailModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content bg-dark text-white border border-secondary">
            <div class="modal-header border-secondary">
                <h5 class="modal-title fw-bold"><i class="fa-solid fa-user text-info me-2"></i>Chi Tiết Người Dùng</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="row g-2 small">
                    <div class="col-4 text-secondary">ID:</div>
                    <div class="col-8 fw-semibold" id="modalUserId"></div>
                    <div class="col-4 text-secondary">Tên đăng nhập:</div>
                    <div class="col-8 fw-semibold" id="modalUserUsername"></div>
                    <div class="col-4 text-secondary">Họ và tên:</div>
                    <div class="col-8" id="modalUserFullname"></div>
                    <div class="col-4 text-secondary">Email:</div>
                    <div class="col-8" id="modalUserEmail"></div>
                    <div class="col-4 text-secondary">Số điện thoại:</div>
                    <div class="col-8" id="modalUserPhone"></div>
                    <div class="col-4 text-secondary">Vai trò:</div>
                    <div class="col-8" id="modalUserRole"></div>
                    <div class="col-4 text-secondary">Trạng thái:</div>
                    <div class="col-8" id="modalUserStatus"></div>
                    <div class="col-4 text-secondary">Ngày tạo:</div>
                    <div class="col-8" id="modalUserCreated"></div>
                </div>
            </div>
            <div class="modal-footer border-secondary">
                <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal">Đóng</button>
            </div>
        </div>
    </div>
</div>

<script>
    function openUserModal(btn) {
        document.getElementById('modalUserId').textContent = '#' + btn.dataset.id;
        document.getElementById('modalUserUsername').textContent = '@' + btn.dataset.username;
        document.getElementById('modalUserFullname').textContent = btn.dataset.fullname;
        document.getElementById('modalUserEmail').textContent = btn.dataset.email;
        document.getElementById('modalUserPhone').textContent = btn.dataset.phone;
        document.getElementById('modalUserRole').textContent = btn.dataset.role;
        document.getElementById('modalUserStatus').textContent = btn.dataset.status;
        document.getElementById('modalUserCreated').textContent = btn.dataset.created;
        new bootstrap.Modal(document.getElementById('userDetailModal')).show();
    }
</script>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
