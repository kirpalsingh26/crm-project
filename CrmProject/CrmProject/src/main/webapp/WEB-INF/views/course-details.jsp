<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>${model_product.coursename} · Premium CRM</title>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Course Details"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>Course details</h1>
          <p>Syllabus, pricing, and trainer information.</p>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/productsList">
          <i data-lucide="arrow-left" style="width:16px;height:16px"></i> Back to catalog
        </a>
      </div>

      <section class="course-hero">
        <div class="course-hero__media">
          <img src="${model_product.courseimage}" alt="${model_product.coursename}"
            onerror="this.src='${pageContext.request.contextPath}/images/crm-logo.png'">
        </div>
        <div class="course-hero__panel">
          <span class="course-hero__eyebrow"><i data-lucide="book-open" style="width:14px;height:14px"></i> Course</span>
          <h1>${model_product.coursename}</h1>
          <div class="course-price-block">
            <span class="course-price-block__now">₹${model_product.discountedprice}</span>
            <c:if test="${model_product.originalprice != model_product.discountedprice}">
              <span class="course-price-block__old">₹${model_product.originalprice}</span>
              <span class="badge badge-danger">Special offer</span>
            </c:if>
          </div>
          <div class="course-facts">
            <div class="course-fact">
              <div class="course-fact__icon"><i data-lucide="calendar" style="width:15px;height:15px"></i></div>
              <div>
                <strong>Validity</strong>
                <span>${model_product.coursevalidity}</span>
              </div>
            </div>
            <div class="course-fact">
              <div class="course-fact__icon"><i data-lucide="user" style="width:15px;height:15px"></i></div>
              <div>
                <strong>Trainer</strong>
                <span>${model_product.trainersname}</span>
              </div>
            </div>
          </div>
          <c:if test="${session_role == 'EMPLOYEE'}">
            <a class="btn btn-primary" href="${pageContext.request.contextPath}/saleCourse">
              <i data-lucide="shopping-cart" style="width:16px;height:16px"></i> Record a sale
            </a>
          </c:if>
        </div>
      </section>

      <section class="course-sections">
        <article class="course-section">
          <div class="course-section__header">
            <h2><i data-lucide="list-checks"></i> Syllabus</h2>
          </div>
          <div class="course-section__body">${model_product.syllabus}</div>
        </article>

        <article class="course-section">
          <div class="course-section__header">
            <h2><i data-lucide="user-round"></i> Trainer</h2>
          </div>
          <div class="course-section__body">
            <div class="trainer-card">
              <img src="${model_product.trainersimage}" alt="${model_product.trainersname}"
                onerror="this.src='${pageContext.request.contextPath}/images/admin_profile_pic.png'">
              <div>
                <h3>${model_product.trainersname}</h3>
                <p>${model_product.trainersdetails}</p>
              </div>
            </div>
            <c:if test="${not empty model_product.otherdetails}">
              <div class="course-note">
                <strong>Important notes:</strong> ${model_product.otherdetails}
              </div>
            </c:if>
          </div>
        </article>
      </section>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
</body>
</html>
