<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Sale Course · Premium CRM</title>
  <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Sales"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>Sale Course</h1>
          <p>Record a completed course sale for a customer.</p>
        </div>
      </div>

      <div class="form-page">
        <div class="form-shell">
          <div class="form-shell__header">
            <div class="form-shell__icon"><i data-lucide="shopping-cart"></i></div>
            <div>
              <h1>Sale details</h1>
              <p>Enter the customer phone and choose the purchased course.</p>
            </div>
          </div>

          <form:form action="${pageContext.request.contextPath}/saleCourseForm" method="post" modelAttribute="modelSaleCourseAttr">
            <section class="form-section">
              <div class="form-section__title"><i data-lucide="user"></i> Customer & course</div>
              <p class="form-section__desc">Prices appear after you select a course.</p>
              <div class="form-grid">
                <div class="field full">
                  <label for="custphoneno">Customer Phone</label>
                  <div class="input-with-icon">
                    <i data-lucide="phone"></i>
                    <form:input path="custphoneno" id="custphoneno" cssClass="input" placeholder="10-digit number"/>
                  </div>
                  <form:errors path="custphoneno" cssClass="error"/>
                </div>
                <div class="field full">
                  <label for="coursename">Course</label>
                  <form:select path="coursename" id="coursename" cssClass="select" onchange="getSelectedCourse()">
                    <form:option value="">Select course</form:option>
                    <form:options items="${model_coursename_list}"/>
                  </form:select>
                  <form:errors path="coursename" cssClass="error"/>
                </div>
                <div class="field full" id="priceDivId" hidden>
                  <div class="price-preview">
                    <div class="price-preview__old">Original <s id="originalpriceid"></s></div>
                    <div class="price-preview__now">Offer price <strong id="discountedpriceid"></strong></div>
                  </div>
                </div>
              </div>
            </section>

            <div class="form-shell__footer">
              <span class="form-shell__footer-note">Sale is linked to your employee account.</span>
              <div class="form-actions" style="margin:0">
                <button class="btn btn-primary" type="submit">
                  <i data-lucide="check" style="width:16px;height:16px"></i> Complete Sale
                </button>
              </div>
            </div>
          </form:form>
        </div>

        <aside class="form-aside">
          <div class="form-tip">
            <div class="form-tip__title"><i data-lucide="lightbulb"></i> Tip</div>
            <p>Use the customer phone from an enquiry so sales stay connected to the lead.</p>
          </div>
        </aside>
      </div>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
<script>
  function getSelectedCourse() {
    var selectedcourse = document.getElementById('coursename').value;
    var priceBox = document.getElementById('priceDivId');
    if (!selectedcourse) {
      priceBox.hidden = true;
      return;
    }
    fetch('${pageContext.request.contextPath}/getCoursePrices?selectedcourse=' + encodeURIComponent(selectedcourse))
      .then(r => r.json())
      .then(product => {
        document.getElementById('originalpriceid').textContent = '₹' + product.originalprice;
        document.getElementById('discountedpriceid').textContent = '₹' + product.discountedprice;
        priceBox.hidden = false;
      })
      .catch(() => { priceBox.hidden = true; });
  }
</script>
</body>
</html>
