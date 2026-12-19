<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="../layout/head.jsp"/>
  <title>Server Error · Premium CRM</title>
</head>
<body>
  <div class="auth-panel" style="min-height:100vh">
    <div class="auth-card" style="text-align:center">
      <h2>Something went wrong</h2>
      <p>${errorMessage != null ? errorMessage : 'An unexpected error occurred.'}</p>
      <div style="margin-top:20px">
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/home">Return home</a>
      </div>
    </div>
  </div>
</body>
</html>
