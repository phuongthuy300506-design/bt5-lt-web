<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Hồ Sơ Cá Nhân - HCMUTE Portal" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="row justify-content-center">
    <div class="col-md-8 col-lg-7">
        <div class="panel-card overflow-hidden">
            <div class="p-4 border-bottom border-secondary border-opacity-25 d-flex flex-wrap justify-content-between align-items-center gap-3"
                 style="background: linear-gradient(135deg, rgba(239, 68, 68, 0.16), rgba(99, 102, 241, 0.14));">
                <div class="d-flex align-items-center gap-3">
                    <div class="rounded-circle d-flex align-items-center justify-content-center text-white fw-bold fs-4 shadow"
                         style="width: 60px; height: 60px; background: linear-gradient(135deg, #ef4444, #6366f1);">
                        <i class="fa-solid fa-user"></i>
                    </div>
                    <div>
                        <h4 class="fw-bold text-white mb-0">
                            <c:out value="${not empty sessionScope.account.fullName ? sessionScope.account.fullName : sessionScope.account.username}"/>
                        </h4>
                        <div class="small text-secondary">@<c:out value="${sessionScope.account.username}"/></div>
                    </div>
                </div>
                <a href="<c:url value='/home'/>" class="btn btn-outline-light btn-sm border-secondary">
                    <i class="fa-solid fa-arrow-left me-1"></i>Trang chủ
                </a>
            </div>

            <div class="p-4">
                <c:if test="${sessionScope.account != null}">
                    <div class="row g-3 small">
                        <div class="col-sm-4 text-secondary">Tên đăng nhập</div>
                        <div class="col-sm-8 fw-semibold text-white">@<c:out value="${sessionScope.account.username}"/></div>

                        <div class="col-sm-4 text-secondary">Họ và tên</div>
                        <div class="col-sm-8 text-white"><c:out value="${sessionScope.account.fullName}"/></div>

                        <div class="col-sm-4 text-secondary">Email</div>
                        <div class="col-sm-8 text-white"><c:out value="${sessionScope.account.email}"/></div>

                        <div class="col-sm-4 text-secondary">Số điện thoại</div>
                        <div class="col-sm-8 text-white"><c:out value="${not empty sessionScope.account.phone ? sessionScope.account.phone : 'Chưa cập nhật'}"/></div>

                        <div class="col-sm-4 text-secondary">Vai trò (Role)</div>
                        <div class="col-sm-8">
                            <span class="badge rounded-pill px-3 ${sessionScope.account.roleid == 1 ? 'bg-danger' : (sessionScope.account.roleid == 2 ? 'bg-warning text-dark' : 'bg-primary')}">
                                ${sessionScope.account.roleid == 1 ? 'Admin' : (sessionScope.account.roleid == 2 ? 'Manager' : 'User')}
                            </span>
                        </div>

                        <div class="col-sm-4 text-secondary">Ngày tạo</div>
                        <div class="col-sm-8 text-white">${sessionScope.account.createdDate}</div>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
