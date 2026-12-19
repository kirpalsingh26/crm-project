<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<header class="app-topbar">
  <button class="btn btn-ghost btn-icon" type="button" data-sidebar-open aria-label="Open menu">
    <i data-lucide="menu"></i>
  </button>
  <button class="btn btn-ghost btn-icon" type="button" data-sidebar-collapse aria-label="Collapse sidebar">
    <i data-lucide="panel-left"></i>
  </button>

  <nav class="breadcrumb" aria-label="Breadcrumb">
    <span>CRM</span>
    <i data-lucide="chevron-right" style="width:14px;height:14px"></i>
    <strong>${param.pageTitle != null ? param.pageTitle : 'Workspace'}</strong>
  </nav>

  <button class="topbar-search" type="button" data-open-search aria-label="Open search">
    <i data-lucide="search" style="width:16px;height:16px"></i>
    <span>Search...</span>
    <kbd>Ctrl K</kbd>
  </button>

  <div class="topbar-actions">
    <button class="btn btn-ghost btn-icon" type="button" data-theme-toggle aria-label="Toggle theme">
      <i data-lucide="sun-moon"></i>
    </button>

    <div class="dropdown" data-dropdown>
      <button class="btn btn-ghost btn-icon" type="button" data-dropdown-trigger aria-label="Notifications" style="position:relative">
        <i data-lucide="bell"></i>
        <span class="notif-badge">3</span>
      </button>
      <div class="dropdown-menu">
        <div class="dropdown-item"><span>New enquiry received</span></div>
        <div class="dropdown-item"><span>Follow-up due today</span></div>
        <div class="dropdown-item"><span>Course sale completed</span></div>
      </div>
    </div>

    <div class="dropdown" data-dropdown>
      <button class="btn btn-ghost" type="button" data-dropdown-trigger style="gap:8px;padding:0 8px">
        <img class="avatar" src="${pageContext.request.contextPath}/images/admin_profile_pic.png" alt="">
        <span style="font-weight:600">
          <c:choose>
            <c:when test="${session_role == 'ADMIN'}">Admin</c:when>
            <c:otherwise>${session_employee.name}</c:otherwise>
          </c:choose>
        </span>
        <i data-lucide="chevron-down" style="width:16px;height:16px"></i>
      </button>
      <div class="dropdown-menu">
        <c:choose>
          <c:when test="${session_role == 'ADMIN'}">
            <a class="dropdown-item" href="${pageContext.request.contextPath}/profileAdmin"><i data-lucide="layout-dashboard"></i> Dashboard</a>
          </c:when>
          <c:otherwise>
            <a class="dropdown-item" href="${pageContext.request.contextPath}/profileEmployee"><i data-lucide="user"></i> Profile</a>
          </c:otherwise>
        </c:choose>
        <a class="dropdown-item" href="${pageContext.request.contextPath}/settings"><i data-lucide="settings"></i> Settings</a>
        <a class="dropdown-item is-danger" href="#" data-modal-open="logoutModal"><i data-lucide="log-out"></i> Logout</a>
      </div>
    </div>
  </div>
</header>
