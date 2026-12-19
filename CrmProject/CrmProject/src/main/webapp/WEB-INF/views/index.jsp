<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Premium CRM</title>
</head>
<body>
  <div class="auth-page">
    <section class="auth-hero">
      <div class="auth-hero__brand">
        <img src="${pageContext.request.contextPath}/images/crm-logo.png" alt="" width="36" height="36" style="border-radius:8px" onerror="this.style.display='none'">
        Premium CRM
      </div>
      <div class="auth-hero__copy">
        <h1>Convert more leads. Close more deals.</h1>
        <p>A modern CRM workspace for enquiries, follow-ups, employees, products, and sales.</p>
      </div>
      <div style="position:relative;z-index:1;display:flex;gap:12px;flex-wrap:wrap">
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/login">Sign in</a>
      </div>
    </section>
    <section class="auth-panel">
      <div class="auth-card fade-in">
        <h2>What you can do</h2>
        <p style="margin-bottom:20px">Built for sales teams that need clarity and speed.</p>
        <div style="display:grid;gap:14px;color:var(--text-secondary)">
          <div><strong style="color:var(--text-primary)">Lead capture</strong> — track customer enquiries and sources</div>
          <div><strong style="color:var(--text-primary)">Follow-ups</strong> — never miss a scheduled call</div>
          <div><strong style="color:var(--text-primary)">Team management</strong> — admin controls for employees</div>
          <div><strong style="color:var(--text-primary)">Course sales</strong> — catalog, pricing, and sale tracking</div>
        </div>
      </div>
    </section>
  </div>
  <script src="${pageContext.request.contextPath}/js/theme-boot.js"></script>
</body>
</html>
