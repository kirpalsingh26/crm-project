<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Sign in · Premium CRM</title>
</head>
<body>
  <div class="auth-page">
    <section class="auth-hero">
      <div class="auth-hero__brand">
        <img src="${pageContext.request.contextPath}/images/crm-logo.png" alt="" width="36" height="36" style="border-radius:10px" onerror="this.style.display='none'">
        Premium CRM
      </div>
      <div class="auth-hero__copy">
        <h1>Run your sales pipeline with clarity.</h1>
        <p>Track enquiries, follow-ups, employees, and course sales in one modern workspace.</p>
      </div>
      <div class="auth-hero__footer">
        <span>Secure access</span>
        <span>·</span>
        <span>Role-based workspace</span>
      </div>
    </section>

    <section class="auth-panel">
      <div class="auth-card fade-in">
        <div class="auth-card__eyebrow">Sign in</div>
        <h2>Welcome back</h2>
        <p>Continue to your CRM dashboard.</p>

        <c:if test="${not empty model_error}">
          <div class="auth-alert" role="alert">${model_error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/loginForm" method="post" class="form-grid" style="grid-template-columns:1fr">
          <div class="field full">
            <label for="email1">Email</label>
            <input class="input" type="email" id="email1" name="email1" placeholder="you@company.com" required autocomplete="username">
          </div>
          <div class="field full">
            <label for="pass1">Password</label>
            <div class="input-group">
              <input class="input" type="password" id="pass1" name="pass1" placeholder="Enter password" required autocomplete="current-password">
              <button class="input-group__action" type="button" data-password-toggle="#pass1" aria-label="Show password">
                <i data-lucide="eye" style="width:16px;height:16px"></i>
              </button>
            </div>
          </div>
          <div class="field full" style="flex-direction:row;align-items:center;justify-content:space-between">
            <label style="display:flex;align-items:center;gap:8px;font-weight:500">
              <input type="checkbox" name="remember" style="width:16px;height:16px"> Remember me
            </label>
          </div>
          <div class="form-actions full" style="justify-content:stretch">
            <button class="btn btn-primary" type="submit" style="width:100%;height:44px">Sign in</button>
          </div>
        </form>
      </div>
    </section>
  </div>
  <script src="${pageContext.request.contextPath}/js/theme.js?v=20260813c"></script>
  <script src="${pageContext.request.contextPath}/js/app.js?v=20260813c"></script>
  <script>if (window.lucide) lucide.createIcons();</script>
</body>
</html>
