<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="modals.jsp"/>
<script src="${pageContext.request.contextPath}/js/theme.js?v=20260813j"></script>
<script src="${pageContext.request.contextPath}/js/sidebar.js?v=20260813j"></script>
<script src="${pageContext.request.contextPath}/js/toast.js?v=20260813j"></script>
<script src="${pageContext.request.contextPath}/js/modal.js?v=20260813j"></script>
<script src="${pageContext.request.contextPath}/js/search.js?v=20260813j"></script>
<script src="${pageContext.request.contextPath}/js/settings.js?v=20260813j"></script>
<script src="${pageContext.request.contextPath}/js/app.js?v=20260813j"></script>
<script>
  document.addEventListener("DOMContentLoaded", function () {
    if (!window.lucide) return;
    lucide.createIcons({
      attrs: {
        "stroke-width": 1.75,
        "aria-hidden": "true"
      }
    });
  });
</script>
<c:if test="${not empty model_success}">
  <div data-server-toast data-type="success" data-title="Success" data-message="${model_success}" hidden></div>
</c:if>
<c:if test="${not empty model_error}">
  <div data-server-toast data-type="error" data-title="Error" data-message="${model_error}" hidden></div>
</c:if>
