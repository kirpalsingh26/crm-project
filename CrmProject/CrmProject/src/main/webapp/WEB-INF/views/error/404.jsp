<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/head.jsp"/>
  <title>Not Found · Premium CRM</title>
</head>
<body>
  <div class="auth-panel" style="min-height:100vh">
    <div class="auth-card" style="text-align:center">
      <h2>Page not found</h2>
      <p>The page you requested does not exist.</p>
      <div style="margin-top:20px">
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/home">Return home</a>
      </div>
    </div>
  </div>
</body>
</html>
