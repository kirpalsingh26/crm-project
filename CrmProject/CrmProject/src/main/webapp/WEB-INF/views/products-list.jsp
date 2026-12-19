<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Products · Premium CRM</title>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Products"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>Products & Courses</h1>
          <p>Browse the course catalog and open any course for full details.</p>
        </div>
        <c:if test="${session_role == 'ADMIN'}">
          <a class="btn btn-primary" href="${pageContext.request.contextPath}/addProducts">
            <i data-lucide="plus" style="width:16px;height:16px"></i> Add Course
          </a>
        </c:if>
      </div>

      <c:choose>
        <c:when test="${empty model_products_list}">
          <div class="card"><div class="card-body empty-state">
            <div class="empty-state__icon"><i data-lucide="package"></i></div>
            <h3>No products found</h3>
            <p>Add your first course to get started.</p>
            <c:if test="${session_role == 'ADMIN'}">
              <a class="btn btn-primary" href="${pageContext.request.contextPath}/addProducts" style="margin-top:12px">Add Course</a>
            </c:if>
          </div></div>
        </c:when>
        <c:otherwise>
          <div class="product-toolbar">
            <div class="product-toolbar__meta">
              <span class="badge badge-info">${model_products_list.size()} courses</span>
              <span>Updated catalog ready for sales</span>
            </div>
            <label class="product-toolbar__search">
              <i data-lucide="search"></i>
              <input type="search" id="productSearch" placeholder="Search courses or trainers..." autocomplete="off">
            </label>
          </div>

          <div class="product-grid" id="productGrid">
            <c:forEach var="product" items="${model_products_list}">
              <c:set var="hasDiscount" value="${product.originalprice != product.discountedprice}"/>
              <article class="card product-card"
                data-search="${product.coursename} ${product.trainersname} ${product.coursevalidity}">
                <div class="product-card__media">
                  <img class="product-card__img"
                    src="${product.courseimage}"
                    alt="${product.coursename}"
                    onerror="this.src='${pageContext.request.contextPath}/images/crm-logo.png'">
                  <span class="badge badge-neutral product-card__badge">Course</span>
                  <c:if test="${hasDiscount}">
                    <span class="product-card__discount">Offer</span>
                  </c:if>
                </div>
                <div class="product-card__body">
                  <h3 class="product-card__title">${product.coursename}</h3>
                  <div class="product-card__meta">
                    <div class="product-card__meta-row">
                      <i data-lucide="calendar"></i>
                      <span>Validity · ${product.coursevalidity}</span>
                    </div>
                    <div class="product-card__meta-row">
                      <i data-lucide="user"></i>
                      <span>Trainer · ${product.trainersname}</span>
                    </div>
                  </div>
                  <div class="product-card__footer">
                    <div class="product-card__price">
                      <span class="product-card__price-now">₹${product.discountedprice}</span>
                      <c:if test="${hasDiscount}">
                        <span class="product-card__price-old">₹${product.originalprice}</span>
                      </c:if>
                    </div>
                    <a class="btn btn-secondary btn-sm"
                      href="${pageContext.request.contextPath}/courseDetails?courseName=${product.coursename}">
                      View details
                    </a>
                  </div>
                </div>
              </article>
            </c:forEach>
          </div>

          <div class="card" id="productEmptyFilter" hidden style="margin-top:16px">
            <div class="card-body empty-state">
              <div class="empty-state__icon"><i data-lucide="search-x"></i></div>
              <h3>No matching courses</h3>
              <p>Try another course name or trainer.</p>
            </div>
          </div>
        </c:otherwise>
      </c:choose>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
<script>
  (function () {
    const input = document.getElementById("productSearch");
    const grid = document.getElementById("productGrid");
    const empty = document.getElementById("productEmptyFilter");
    if (!input || !grid) return;

    input.addEventListener("input", () => {
      const q = input.value.trim().toLowerCase();
      let visible = 0;
      grid.querySelectorAll(".product-card").forEach((card) => {
        const hay = (card.getAttribute("data-search") || "").toLowerCase();
        const show = !q || hay.includes(q);
        card.classList.toggle("is-hidden", !show);
        if (show) visible += 1;
      });
      if (empty) empty.hidden = visible !== 0;
      if (window.lucide) lucide.createIcons();
    });
  })();
</script>
</body>
</html>
