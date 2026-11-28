<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${not empty pageTitle ? pageTitle : 'HCMUTE Portal - Spring Boot 4'}"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-base: #070b14;
            --bg-surface: rgba(23, 33, 54, 0.86);
            --bg-input: rgba(11, 17, 32, 0.9);
            --border-subtle: rgba(148, 163, 184, 0.16);
            --accent-red: #ef4444;
            --accent-rose: #f43f5e;
            --accent-indigo: #6366f1;
        }
        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            background:
                radial-gradient(circle at 12% 15%, rgba(239, 68, 68, 0.14), transparent 36%),
                radial-gradient(circle at 88% 12%, rgba(99, 102, 241, 0.14), transparent 34%),
                linear-gradient(180deg, #070b14 0%, #0d1526 100%);
            color: #f8fafc;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .main-wrapper {
            flex: 1 0 auto;
        }
        .navbar-glass {
            background: rgba(10, 15, 29, 0.82);
            backdrop-filter: blur(14px);
            -webkit-backdrop-filter: blur(14px);
            border-bottom: 1px solid var(--border-subtle);
        }
        .brand-badge {
            width: 36px;
            height: 36px;
            border-radius: 10px;
            background: linear-gradient(135deg, #ef4444, #f97316);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            box-shadow: 0 6px 16px rgba(239, 68, 68, 0.35);
        }
        .nav-pill-link {
            border-radius: 10px;
            padding: 0.45rem 0.9rem !important;
            transition: all 0.2s ease;
        }
        .nav-pill-link:hover {
            background: rgba(148, 163, 184, 0.12);
            color: #fff !important;
        }
        .nav-pill-link.active-pill {
            background: rgba(239, 68, 68, 0.16);
            color: #fda4af !important;
            font-weight: 600;
        }
        .panel-card {
            background: var(--bg-surface);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid var(--border-subtle);
            border-radius: 18px;
            box-shadow: 0 20px 45px rgba(0, 0, 0, 0.38);
        }
        .feature-card {
            transition: transform 0.22s ease, border-color 0.22s ease, box-shadow 0.22s ease;
        }
        .feature-card:hover {
            transform: translateY(-4px);
            border-color: rgba(239, 68, 68, 0.4);
            box-shadow: 0 24px 50px rgba(0, 0, 0, 0.48);
        }
        .form-control-dark, .form-select-dark {
            background-color: var(--bg-input);
            border: 1px solid var(--border-subtle);
            color: #f8fafc;
            border-radius: 10px;
            padding: 0.62rem 0.9rem;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .form-control-dark:focus, .form-select-dark:focus {
            background-color: #0b1120;
            border-color: #f43f5e;
            color: #ffffff;
            box-shadow: 0 0 0 0.22rem rgba(244, 63, 94, 0.2);
        }
        .form-control-dark::placeholder {
            color: #64748b;
        }
        .input-group-dark .input-group-text {
            background-color: rgba(15, 23, 42, 0.95);
            border: 1px solid var(--border-subtle);
            color: #94a3b8;
        }
        .btn-gradient {
            background: linear-gradient(135deg, #ef4444 0%, #e11d48 100%);
            border: none;
            color: #fff;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(225, 29, 72, 0.32);
            transition: all 0.2s ease;
        }
        .btn-gradient:hover {
            background: linear-gradient(135deg, #dc2626 0%, #be123c 100%);
            color: #fff;
            transform: translateY(-1px);
            box-shadow: 0 12px 24px rgba(225, 29, 72, 0.42);
        }
        .table-dark-custom {
            --bs-table-bg: transparent;
            --bs-table-border-color: var(--border-subtle);
            --bs-table-hover-bg: rgba(51, 65, 85, 0.38);
        }
        .table-dark-custom thead th {
            background-color: rgba(15, 23, 42, 0.65);
            border-bottom: 1px solid var(--border-subtle);
            padding-top: 0.85rem;
            padding-bottom: 0.85rem;
        }
        .pagination-dark .page-link {
            background-color: rgba(15, 23, 42, 0.85);
            border-color: var(--border-subtle);
            color: #cbd5e1;
            border-radius: 8px;
            margin: 0 2px;
        }
        .pagination-dark .page-link:hover {
            background-color: rgba(51, 65, 85, 0.8);
            color: #ffffff;
        }
        .pagination-dark .page-item.active .page-link {
            background: linear-gradient(135deg, #ef4444, #e11d48);
            border-color: transparent;
            color: #ffffff;
        }
        .pagination-dark .page-item.disabled .page-link {
            background-color: rgba(15, 23, 42, 0.4);
            border-color: rgba(30, 41, 59, 0.6);
            color: #475569;
        }
        .alert-modern {
            border-radius: 12px;
            border: 1px solid transparent;
            backdrop-filter: blur(8px);
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-glass sticky-top py-2">
    <div class="container">
        <a class="navbar-brand fw-bold d-flex align-items-center gap-2" href="<c:url value='/home'/>">
            <span class="brand-badge"><i class="fa-solid fa-layer-group"></i></span>
            <span class="tracking-tight">HCMUTE <span class="text-danger">PORTAL</span></span>
        </a>

        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar"
                aria-controls="mainNavbar" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="mainNavbar">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0 gap-1 ms-lg-3">
                <li class="nav-item">
                    <a class="nav-link nav-pill-link ${activeNav == 'home' ? 'active-pill' : ''}"
                       href="<c:url value='/home'/>">
                        <i class="fa-solid fa-house me-1"></i>Trang chủ
                    </a>
                </li>
                <c:if test="${sessionScope.account != null && sessionScope.account.roleid == 1}">
                    <li class="nav-item">
                        <a class="nav-link nav-pill-link ${activeNav == 'categories' ? 'active-pill' : ''}"
                           href="<c:url value='/admin/categories'/>">
                            <i class="fa-solid fa-tags me-1 text-warning"></i>Quản lý Category
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-pill-link ${activeNav == 'users' ? 'active-pill' : ''}"
                           href="<c:url value='/admin/users'/>">
                            <i class="fa-solid fa-users-gear me-1 text-info"></i>Quản lý User
                        </a>
                    </li>
                </c:if>
            </ul>

            <div class="d-flex align-items-center gap-2">
                <c:choose>
                    <c:when test="${sessionScope.account != null}">
                        <div class="dropdown">
                            <button class="btn btn-outline-light btn-sm dropdown-toggle rounded-pill px-3 py-1 d-flex align-items-center gap-2 border-secondary"
                                    type="button" data-bs-toggle="dropdown" aria-expanded="false">
                                <i class="fa-solid fa-circle-user text-info fs-6"></i>
                                <span class="fw-medium"><c:out value="${not empty sessionScope.account.fullName ? sessionScope.account.fullName : sessionScope.account.username}"/></span>
                                <span class="badge rounded-pill ${sessionScope.account.roleid == 1 ? 'bg-danger' : (sessionScope.account.roleid == 2 ? 'bg-warning text-dark' : 'bg-primary')}">
                                    ${sessionScope.account.roleid == 1 ? 'Admin' : (sessionScope.account.roleid == 2 ? 'Manager' : 'User')}
                                </span>
                            </button>
                            <ul class="dropdown-menu dropdown-menu-end dropdown-menu-dark shadow-lg border-secondary">
                                <li>
                                    <div class="px-3 py-2 border-bottom border-secondary small">
                                        <div class="fw-semibold text-white"><c:out value="${sessionScope.account.fullName}"/></div>
                                        <div class="text-secondary">@<c:out value="${sessionScope.account.username}"/></div>
                                    </div>
                                </li>
                                <li>
                                    <a class="dropdown-item py-2" href="<c:url value='/profile'/>">
                                        <i class="fa-solid fa-id-card me-2 text-info"></i>Hồ sơ cá nhân
                                    </a>
                                </li>
                                <c:if test="${sessionScope.account.roleid == 1}">
                                    <li>
                                        <a class="dropdown-item py-2" href="<c:url value='/admin/categories'/>">
                                            <i class="fa-solid fa-tags me-2 text-warning"></i>CRUD Category
                                        </a>
                                    </li>
                                    <li>
                                        <a class="dropdown-item py-2" href="<c:url value='/admin/users'/>">
                                            <i class="fa-solid fa-users me-2 text-primary"></i>CRUD User
                                        </a>
                                    </li>
                                </c:if>
                                <li><hr class="dropdown-divider border-secondary"></li>
                                <li>
                                    <a class="dropdown-item py-2 text-danger" href="<c:url value='/logout'/>">
                                        <i class="fa-solid fa-right-from-bracket me-2"></i>Đăng xuất
                                    </a>
                                </li>
                            </ul>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="<c:url value='/login'/>" class="btn btn-outline-light btn-sm px-3 rounded-3 border-secondary">
                            <i class="fa-solid fa-right-to-bracket me-1"></i>Đăng nhập
                        </a>
                        <a href="<c:url value='/register'/>" class="btn btn-gradient btn-sm px-3">
                            <i class="fa-solid fa-user-plus me-1"></i>Đăng ký
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</nav>

<main class="main-wrapper py-4 py-md-5">
    <div class="container">
        <c:if test="${not empty alert or not empty errorMsg}">
            <div class="alert alert-danger alert-modern alert-dismissible fade show d-flex align-items-center shadow-sm" role="alert">
                <i class="fa-solid fa-triangle-exclamation me-2 fs-5"></i>
                <div><c:out value="${not empty alert ? alert : errorMsg}"/></div>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <c:if test="${not empty successMsg}">
            <div class="alert alert-success alert-modern alert-dismissible fade show d-flex align-items-center shadow-sm" role="alert">
                <i class="fa-solid fa-circle-check me-2 fs-5"></i>
                <div><c:out value="${successMsg}"/></div>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>
