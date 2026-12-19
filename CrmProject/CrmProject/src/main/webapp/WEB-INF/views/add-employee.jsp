<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Add Employee · Premium CRM</title>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Add Employee"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>Add Employee</h1>
          <p>Create a new team member account with secure access.</p>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/emplist">
          <i data-lucide="users" style="width:16px;height:16px"></i> View employees
        </a>
      </div>

      <div class="form-page">
        <div class="form-shell">
          <div class="form-shell__header">
            <div class="form-shell__icon"><i data-lucide="user-plus"></i></div>
            <div>
              <h1>Employee details</h1>
              <p>Fill in profile and login credentials for the new member.</p>
            </div>
          </div>

          <form:form action="${pageContext.request.contextPath}/addEmpForm" method="post" modelAttribute="modelEmpAttr">
            <section class="form-section">
              <div class="form-section__title"><i data-lucide="id-card"></i> Profile</div>
              <p class="form-section__desc">Basic identity information shown across the CRM.</p>
              <div class="form-grid">
                <div class="field">
                  <label for="name">Full Name</label>
                  <div class="input-with-icon">
                    <i data-lucide="user"></i>
                    <form:input path="name" id="name" cssClass="input" placeholder="John Doe"/>
                  </div>
                  <form:errors path="name" cssClass="error"/>
                  <span class="hint">Use 5–30 letters and spaces.</span>
                </div>
                <div class="field">
                  <label for="phoneno">Phone</label>
                  <div class="input-with-icon">
                    <i data-lucide="phone"></i>
                    <form:input path="phoneno" id="phoneno" cssClass="input" placeholder="9876543210"/>
                  </div>
                  <form:errors path="phoneno" cssClass="error"/>
                  <span class="hint">10-digit mobile number.</span>
                </div>
              </div>
            </section>

            <section class="form-section">
              <div class="form-section__title"><i data-lucide="shield"></i> Login access</div>
              <p class="form-section__desc">Credentials the employee will use to sign in.</p>
              <div class="form-grid">
                <div class="field">
                  <label for="email">Email</label>
                  <div class="input-with-icon">
                    <i data-lucide="mail"></i>
                    <form:input path="email" id="email" cssClass="input" placeholder="john@company.com"/>
                  </div>
                  <form:errors path="email" cssClass="error"/>
                </div>
                <div class="field">
                  <label for="password">Password</label>
                  <div class="input-group">
                    <form:password path="password" id="password" cssClass="input" placeholder="Create a password"/>
                    <button class="input-group__action" type="button" data-password-toggle="#password" aria-label="Show password">
                      <i data-lucide="eye" style="width:16px;height:16px"></i>
                    </button>
                  </div>
                  <form:errors path="password" cssClass="error"/>
                  <span class="hint">At least 5 characters. Stored as a secure hash.</span>
                </div>
              </div>
            </section>

            <div class="form-shell__footer">
              <span class="form-shell__footer-note">Employee can sign in after registration.</span>
              <div class="form-actions" style="margin:0">
                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/emplist">Cancel</a>
                <button class="btn btn-primary" type="submit">
                  <i data-lucide="check" style="width:16px;height:16px"></i> Register Employee
                </button>
              </div>
            </div>
          </form:form>
        </div>

        <aside class="form-aside">
          <div class="form-tip">
            <div class="form-tip__title"><i data-lucide="lightbulb"></i> Tips</div>
            <ul>
              <li>Use the employee’s work email for login.</li>
              <li>Share the temporary password securely.</li>
              <li>You can update details later from Employees.</li>
            </ul>
          </div>
          <div class="form-tip">
            <div class="form-tip__title"><i data-lucide="shield-check"></i> Access</div>
            <p>New employees get the Employee role with enquiry, follow-up, and sales access.</p>
          </div>
        </aside>
      </div>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
</body>
</html>
