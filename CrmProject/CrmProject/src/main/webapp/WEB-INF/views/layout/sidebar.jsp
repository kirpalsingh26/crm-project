<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<aside class="app-sidebar" aria-label="Main navigation">
  <div class="app-sidebar__brand">
    <img src="${pageContext.request.contextPath}/images/crm-logo.png" alt="CRM logo" onerror="this.style.display='none'">
    <span class="app-sidebar__brand-text">Premium CRM</span>
    <button class="btn btn-ghost btn-icon" type="button" data-sidebar-close aria-label="Close menu" style="margin-left:auto;display:none" id="mobileCloseBtn">
      <i data-lucide="x"></i>
    </button>
  </div>

  <nav class="app-sidebar__nav">
    <c:choose>
      <c:when test="${session_role == 'ADMIN'}">
        <div class="nav-section">
          <span class="nav-section__label">Overview</span>
          <a class="nav-link" href="${pageContext.request.contextPath}/profileAdmin"><i data-lucide="layout-dashboard"></i><span>Dashboard</span></a>
        </div>
        <div class="nav-section">
          <span class="nav-section__label">Management</span>
          <a class="nav-link" href="${pageContext.request.contextPath}/emplist"><i data-lucide="users"></i><span>Employees</span></a>
          <a class="nav-link" href="${pageContext.request.contextPath}/addEmployee"><i data-lucide="user-plus"></i><span>Add Employee</span></a>
        </div>
        <div class="nav-section">
          <span class="nav-section__label">Sales</span>
          <a class="nav-link" href="${pageContext.request.contextPath}/productsList"><i data-lucide="package"></i><span>Products</span></a>
          <a class="nav-link" href="${pageContext.request.contextPath}/addProducts"><i data-lucide="plus-circle"></i><span>Add Product</span></a>
        </div>
        <div class="nav-section">
          <span class="nav-section__label">Account</span>
          <a class="nav-link" href="${pageContext.request.contextPath}/settings"><i data-lucide="settings"></i><span>Settings</span></a>
        </div>
      </c:when>
      <c:otherwise>
        <div class="nav-section">
          <span class="nav-section__label">Overview</span>
          <a class="nav-link" href="${pageContext.request.contextPath}/homeEmployee"><i data-lucide="layout-dashboard"></i><span>Dashboard</span></a>
        </div>
        <div class="nav-section">
          <span class="nav-section__label">CRM</span>
          <a class="nav-link" href="${pageContext.request.contextPath}/customerEnquiryPage"><i data-lucide="message-square"></i><span>Enquiries</span></a>
          <a class="nav-link" href="${pageContext.request.contextPath}/customerFolloupPage"><i data-lucide="calendar-clock"></i><span>Follow-ups</span></a>
        </div>
        <div class="nav-section">
          <span class="nav-section__label">Sales</span>
          <a class="nav-link" href="${pageContext.request.contextPath}/saleCourse"><i data-lucide="shopping-cart"></i><span>Sale Course</span></a>
          <a class="nav-link" href="${pageContext.request.contextPath}/productsList"><i data-lucide="book-open"></i><span>Courses</span></a>
        </div>
        <div class="nav-section">
          <span class="nav-section__label">Account</span>
          <a class="nav-link" href="${pageContext.request.contextPath}/profileEmployee"><i data-lucide="user"></i><span>Profile</span></a>
          <a class="nav-link" href="${pageContext.request.contextPath}/settings"><i data-lucide="settings"></i><span>Settings</span></a>
        </div>
      </c:otherwise>
    </c:choose>
  </nav>

  <div class="sidebar-user">
    <img class="sidebar-user__avatar" src="${pageContext.request.contextPath}/images/admin_profile_pic.png" alt="">
    <div class="sidebar-user__meta">
      <div class="sidebar-user__name">
        <c:choose>
          <c:when test="${session_role == 'ADMIN'}">Admin</c:when>
          <c:otherwise>${session_employee.name}</c:otherwise>
        </c:choose>
      </div>
      <div class="sidebar-user__role">${session_role}</div>
    </div>
  </div>
</aside>
<div class="sidebar-overlay" data-sidebar-close></div>
