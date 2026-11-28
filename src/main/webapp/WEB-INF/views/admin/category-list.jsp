<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="pageTitle" value="Quản Lý Category - Admin" scope="request"/>
<c:set var="activeNav" value="categories" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="panel-card p-4 p-md-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4 pb-3 border-bottom border-secondary border-opacity-25">
        <div>
            <h4 class="fw-bold text-white mb-1">
                <i class="fa-solid fa-tags text-warning me-2"></i>Quản Lý Danh Mục (Category)
            </h4>
            <p class="text-secondary small mb-0">
                Tổng cộng <strong class="text-white">${totalItems}</strong> danh mục &bull; Trang ${currentPage}/${totalPages > 0 ? totalPages : 1}
            </p>
        </div>
        <div class="d-flex gap-2">
            <a href="<c:url value='/admin/categories/add'/>" class="btn btn-gradient btn-sm px-3 fw-semibold">
                <i class="fa-solid fa-plus me-1"></i>Thêm Danh Mục
            </a>
            <a href="<c:url value='/admin/users'/>" class="btn btn-outline-info btn-sm px-3 rounded-3">
                <i class="fa-solid fa-users me-1"></i>Quản Lý User
            </a>
        </div>
    </div>

    <form action="<c:url value='/admin/categories'/>" method="get"
          class="row g-2 mb-4 p-3 rounded-3 border"
          style="background: rgba(11, 17, 32, 0.55); border-color: rgba(148, 163, 184, 0.14) !important;">
        <div class="col-md-5">
            <div class="input-group input-group-sm input-group-dark">
                <span class="input-group-text"><i class="fa-solid fa-magnifying-glass"></i></span>
                <input type="text" name="keyword" class="form-control form-control-dark"
                       placeholder="Tìm theo tên danh mục..." value="<c:out value='${keyword}'/>">
            </div>
        </div>
        <div class="col-md-3">
            <select name="status" class="form-select form-select-sm form-select-dark">
                <option value="">-- Tất cả trạng thái --</option>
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
            <a href="<c:url value='/admin/categories'/>" class="btn btn-outline-secondary btn-sm rounded-3" title="Đặt lại">
                <i class="fa-solid fa-rotate-left"></i>
            </a>
        </div>
    </form>

    <div class="table-responsive rounded-3 border border-secondary border-opacity-25">
        <table class="table table-dark table-dark-custom table-hover align-middle mb-0">
            <thead>
                <tr class="text-secondary small text-uppercase">
                    <th class="text-center" style="width: 60px;">STT</th>
                    <th style="width: 120px;">Hình ảnh</th>
                    <th>Tên danh mục</th>
                    <th class="text-center" style="width: 140px;">Trạng thái</th>
                    <th class="text-center" style="width: 215px;">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${categories}" var="cate" varStatus="stt">
                    <tr>
                        <td class="text-center text-secondary fw-semibold">
                            ${(currentPage - 1) * pageSize + stt.index + 1}
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${not empty cate.images && fn:startsWith(cate.images, 'http')}">
                                    <c:set var="imgSrc" value="${cate.images}"/>
                                </c:when>
                                <c:when test="${not empty cate.images}">
                                    <c:url var="imgSrc" value="/image">
                                        <c:param name="fname" value="${cate.images}"/>
                                    </c:url>
                                </c:when>
                                <c:otherwise>
                                    <c:set var="imgSrc" value="https://placehold.co/96x60/0f172a/94a3b8?text=No+Img"/>
                                </c:otherwise>
                            </c:choose>
                            <img src="${imgSrc}" alt="<c:out value='${cate.categoryName}'/>"
                                 class="rounded-3 border border-secondary border-opacity-50 shadow-sm"
                                 style="width: 96px; height: 58px; object-fit: cover;"
                                 onerror="this.onerror=null;this.src='https://placehold.co/96x60/0f172a/94a3b8?text=No+Img';">
                        </td>
                        <td>
                            <div class="fw-semibold text-white"><c:out value="${cate.categoryName}"/></div>
                            <span class="badge bg-dark border border-secondary text-secondary">ID #${cate.categoryId}</span>
                        </td>
                        <td class="text-center">
                            <c:choose>
                                <c:when test="${cate.status == 1}">
                                    <span class="badge rounded-pill bg-success bg-opacity-75 px-3"><i class="fa-solid fa-check me-1"></i>Hoạt động</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge rounded-pill bg-secondary px-3"><i class="fa-solid fa-lock me-1"></i>Khóa</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-center">
                            <div class="btn-group btn-group-sm">
                                <button type="button" class="btn btn-outline-info" title="Xem chi tiết"
                                        data-id="${cate.categoryId}"
                                        data-name="<c:out value='${cate.categoryName}'/>"
                                        data-img="${imgSrc}"
                                        data-status="${cate.status == 1 ? 'Hoạt động' : 'Khóa'}"
                                        onclick="openCategoryModal(this)">
                                    <i class="fa-solid fa-eye"></i> Xem
                                </button>
                                <a href="<c:url value='/admin/categories/edit/${cate.categoryId}'/>"
                                   class="btn btn-outline-warning" title="Chỉnh sửa">
                                    <i class="fa-solid fa-pen-to-square"></i> Sửa
                                </a>
                                <a href="<c:url value='/admin/categories/delete/${cate.categoryId}'/>"
                                   class="btn btn-outline-danger" title="Xóa"
                                   onclick="return confirm('Bạn có chắc chắn muốn xóa danh mục #${cate.categoryId} này?');">
                                    <i class="fa-solid fa-trash"></i> Xóa
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty categories}">
                    <tr>
                        <td colspan="5" class="text-center text-secondary py-5">
                            <i class="fa-solid fa-folder-open fs-2 d-block mb-2"></i>
                            Không tìm thấy danh mục nào phù hợp.
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <c:if test="${totalPages > 1}">
        <nav class="mt-4 d-flex justify-content-between align-items-center flex-wrap gap-2" aria-label="Category pagination">
            <div class="small text-secondary">
                Hiển thị trang <strong>${currentPage}</strong> / <strong>${totalPages}</strong> (${totalItems} kết quả)
            </div>
            <ul class="pagination pagination-sm pagination-dark mb-0">
                <c:url var="prevUrl" value="/admin/categories">
                    <c:param name="page" value="${currentPage - 1}"/>
                    <c:param name="size" value="${pageSize}"/>
                    <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
                    <c:if test="${status != null}"><c:param name="status" value="${status}"/></c:if>
                </c:url>
                <li class="page-item ${currentPage <= 1 ? 'disabled' : ''}">
                    <a class="page-link" href="${currentPage <= 1 ? '#' : prevUrl}">&laquo; Trước</a>
                </li>

                <c:forEach begin="1" end="${totalPages}" var="p">
                    <c:url var="pageUrl" value="/admin/categories">
                        <c:param name="page" value="${p}"/>
                        <c:param name="size" value="${pageSize}"/>
                        <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
                        <c:if test="${status != null}"><c:param name="status" value="${status}"/></c:if>
                    </c:url>
                    <li class="page-item ${p == currentPage ? 'active' : ''}">
                        <a class="page-link" href="${pageUrl}">${p}</a>
                    </li>
                </c:forEach>

                <c:url var="nextUrl" value="/admin/categories">
                    <c:param name="page" value="${currentPage + 1}"/>
                    <c:param name="size" value="${pageSize}"/>
                    <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
                    <c:if test="${status != null}"><c:param name="status" value="${status}"/></c:if>
                </c:url>
                <li class="page-item ${currentPage >= totalPages ? 'disabled' : ''}">
                    <a class="page-link" href="${currentPage >= totalPages ? '#' : nextUrl}">Sau &raquo;</a>
                </li>
            </ul>
        </nav>
    </c:if>
</div>

<div class="modal fade" id="categoryDetailModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content bg-dark text-white border border-secondary">
            <div class="modal-header border-secondary">
                <h5 class="modal-title fw-bold"><i class="fa-solid fa-tags text-warning me-2"></i>Chi Tiết Danh Mục</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="text-center mb-3">
                    <img id="modalCateImg" src="" alt="Preview" class="rounded-3 border border-secondary"
                         style="max-width: 100%; height: 160px; object-fit: cover;">
                </div>
                <div class="row g-2 small">
                    <div class="col-4 text-secondary">ID danh mục:</div>
                    <div class="col-8 fw-semibold" id="modalCateId"></div>
                    <div class="col-4 text-secondary">Tên danh mục:</div>
                    <div class="col-8 fw-semibold" id="modalCateName"></div>
                    <div class="col-4 text-secondary">Trạng thái:</div>
                    <div class="col-8" id="modalCateStatus"></div>
                </div>
            </div>
            <div class="modal-footer border-secondary">
                <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal">Đóng</button>
            </div>
        </div>
    </div>
</div>

<script>
    function openCategoryModal(btn) {
        document.getElementById('modalCateId').textContent = '#' + btn.dataset.id;
        document.getElementById('modalCateName').textContent = btn.dataset.name;
        document.getElementById('modalCateStatus').textContent = btn.dataset.status;
        document.getElementById('modalCateImg').src = btn.dataset.img;
        new bootstrap.Modal(document.getElementById('categoryDetailModal')).show();
    }
</script>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
