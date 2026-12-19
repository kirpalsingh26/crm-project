<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Edit Employee · Premium CRM</title>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Edit Employee"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>Edit Employee</h1>
          <p>Update profile details for ${model_emp.name}.</p>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/emplist">
          <i data-lucide="users" style="width:16px;height:16px"></i> Back to employees
        </a>
      </div>

      <div class="form-page">
        <div class="form-shell">
          <div class="form-shell__header">
            <div class="form-shell__icon"><i data-lucide="user-cog"></i></div>
            <div>
              <h1>Profile settings</h1>
              <p>Change contact details or reset this employee’s password.</p>
            </div>
          </div>

          <form:form action="${pageContext.request.contextPath}/updateEmpForm" method="post" modelAttribute="modelEmpAttr">
            <section class="form-section">
              <div class="form-section__title"><i data-lucide="id-card"></i> Profile</div>
              <p class="form-section__desc">Identity and contact information for this account.</p>
              <div class="form-grid">
                <div class="field">
                  <label for="name">Full Name</label>
                  <div class="input-with-icon">
                    <i data-lucide="user"></i>
                    <form:input path="name" id="name" cssClass="input"/>
                  </div>
                  <form:errors path="name" cssClass="error"/>
                </div>
                <div class="field">
                  <label for="phoneno">Phone</label>
                  <div class="input-with-icon">
                    <i data-lucide="phone"></i>
                    <form:input path="phoneno" id="phoneno" cssClass="input"/>
                  </div>
                  <form:errors path="phoneno" cssClass="error"/>
                </div>
                <div class="field full">
                  <label for="email">Email</label>
                  <div class="input-with-icon">
                    <i data-lucide="mail"></i>
                    <form:input path="email" id="email" cssClass="input" readonly="true"/>
                  </div>
                  <form:errors path="email" cssClass="error"/>
                  <span class="hint">Email is used as the login ID and cannot be changed.</span>
                </div>
              </div>
            </section>

            <section class="form-section">
              <div class="form-section__title"><i data-lucide="shield"></i> Security</div>
              <p class="form-section__desc">Optional password update for this employee.</p>
              <div class="form-grid">
                <div class="field full">
                  <label for="password">New Password</label>
                  <div class="input-group">
                    <form:password path="password" id="password" cssClass="input" placeholder="Leave blank to keep current"/>
                    <button class="input-group__action" type="button" data-password-toggle="#password" aria-label="Show password">
                      <i data-lucide="eye" style="width:16px;height:16px"></i>
                    </button>
                  </div>
                  <form:errors path="password" cssClass="error"/>
                  <span class="hint">Leave blank to keep the existing password.</span>
                </div>
              </div>
            </section>

            <div class="form-shell__footer">
              <span class="form-shell__footer-note">Changes apply on the next login session.</span>
              <div class="form-actions" style="margin:0">
                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/emplist">Cancel</a>
                <button class="btn btn-primary" type="submit">
                  <i data-lucide="check" style="width:16px;height:16px"></i> Save Changes
                </button>
              </div>
            </div>
          </form:form>
        </div>

        <aside class="form-aside">
          <div class="form-tip">
            <div class="form-tip__title"><i data-lucide="user"></i> Current profile</div>
            <div class="person-cell" style="margin-top:8px">
              <div class="person-avatar">${fn:toUpperCase(fn:substring(model_emp.name, 0, 1))}</div>
              <div>
                <div class="person-cell__name">${model_emp.name}</div>
                <div class="person-cell__sub">${model_emp.email}</div>
              </div>
            </div>
          </div>
          <div class="form-tip">
            <div class="form-tip__title"><i data-lucide="shield-check"></i> Tip</div>
            <p>Share a temporary password securely if you reset access for this teammate.</p>
          </div>
        </aside>
      </div>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
</body>
</html>
