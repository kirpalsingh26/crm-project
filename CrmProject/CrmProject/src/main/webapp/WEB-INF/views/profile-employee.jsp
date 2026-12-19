<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Profile · Premium CRM</title>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Profile"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>My Profile</h1>
          <p>Account information and contact details.</p>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/settings">
          <i data-lucide="settings" style="width:16px;height:16px"></i> Settings
        </a>
      </div>
      <div class="card" style="max-width:640px">
        <div class="card-body" style="display:flex;gap:20px;align-items:center">
          <img class="avatar avatar-lg" src="${pageContext.request.contextPath}/images/admin_profile_pic.png" alt="">
          <div>
            <h2 style="font-size:22px;letter-spacing:-0.03em">${session_employee.name}</h2>
            <div style="display:flex;gap:8px;margin-top:8px;flex-wrap:wrap">
              <span class="badge badge-info">Employee</span>
              <span class="badge badge-success">Active</span>
            </div>
          </div>
        </div>
        <div class="card-body" style="border-top:1px solid var(--border)">
          <div class="form-grid">
            <div class="field">
              <label>Email</label>
              <div class="input" style="display:flex;align-items:center">${session_employee.email}</div>
            </div>
            <div class="field">
              <label>Phone</label>
              <div class="input" style="display:flex;align-items:center">${session_employee.phoneno}</div>
            </div>
          </div>
        </div>
      </div>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
</body>
</html>
