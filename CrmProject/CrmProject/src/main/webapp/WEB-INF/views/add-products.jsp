<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Add Course · Premium CRM</title>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Add Course"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>Add Course</h1>
          <p>Create a new course product for the sales catalog.</p>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/productsList">
          <i data-lucide="package" style="width:16px;height:16px"></i> View courses
        </a>
      </div>

      <div class="form-page">
        <div class="form-shell">
          <div class="form-shell__header">
            <div class="form-shell__icon"><i data-lucide="book-plus"></i></div>
            <div>
              <h1>Course details</h1>
              <p>Add pricing, syllabus, trainer info, and media for the catalog.</p>
            </div>
          </div>

          <form:form action="${pageContext.request.contextPath}/addCourseForm" method="post" enctype="multipart/form-data" modelAttribute="productAttr">
            <section class="form-section">
              <div class="form-section__title"><i data-lucide="book-open"></i> Course info</div>
              <p class="form-section__desc">Core details shown on the product card and detail page.</p>
              <div class="form-grid">
                <div class="field">
                  <label for="coursename">Course Name</label>
                  <div class="input-with-icon">
                    <i data-lucide="graduation-cap"></i>
                    <form:input path="coursename" id="coursename" cssClass="input" placeholder="Full Stack Java"/>
                  </div>
                </div>
                <div class="field">
                  <label for="coursevalidity">Course Validity</label>
                  <div class="input-with-icon">
                    <i data-lucide="calendar"></i>
                    <form:input path="coursevalidity" id="coursevalidity" cssClass="input" placeholder="6 months / Lifetime"/>
                  </div>
                </div>
                <div class="field full">
                  <label for="syllabus">Syllabus</label>
                  <form:textarea path="syllabus" id="syllabus" cssClass="textarea" placeholder="List modules, topics, and learning outcomes"/>
                </div>
                <div class="field full">
                  <label for="otherdetails">Other Details</label>
                  <form:textarea path="otherdetails" id="otherdetails" cssClass="textarea" placeholder="Prerequisites, schedule notes, support info"/>
                </div>
              </div>
            </section>

            <section class="form-section">
              <div class="form-section__title"><i data-lucide="indian-rupee"></i> Pricing</div>
              <p class="form-section__desc">Set list price and offer price for sales.</p>
              <div class="price-grid">
                <div class="field">
                  <label for="originalprice">Original Price</label>
                  <div class="input-with-icon">
                    <i data-lucide="tag"></i>
                    <form:input path="originalprice" id="originalprice" cssClass="input" placeholder="14999"/>
                  </div>
                </div>
                <div class="field">
                  <label for="discountedprice">Discounted Price</label>
                  <div class="input-with-icon">
                    <i data-lucide="badge-percent"></i>
                    <form:input path="discountedprice" id="discountedprice" cssClass="input" placeholder="9999"/>
                  </div>
                </div>
              </div>
            </section>

            <section class="form-section">
              <div class="form-section__title"><i data-lucide="image"></i> Media</div>
              <p class="form-section__desc">Upload course and trainer images for the catalog.</p>
              <div class="form-grid">
                <div class="field">
                  <label>Course Image</label>
                  <div class="file-field">
                    <form:input type="file" path="courseimage" id="courseimage" accept="image/*"/>
                    <div class="file-drop" data-file-label="courseimage">
                      <div class="file-drop__icon"><i data-lucide="upload" style="width:18px;height:18px"></i></div>
                      <strong>Drop course image</strong>
                      <span>PNG or JPG · click to browse</span>
                      <div class="file-drop__name" hidden></div>
                    </div>
                  </div>
                </div>
                <div class="field">
                  <label>Trainer Image</label>
                  <div class="file-field">
                    <form:input type="file" path="trainersimage" id="trainersimage" accept="image/*"/>
                    <div class="file-drop" data-file-label="trainersimage">
                      <div class="file-drop__icon"><i data-lucide="upload" style="width:18px;height:18px"></i></div>
                      <strong>Drop trainer image</strong>
                      <span>PNG or JPG · click to browse</span>
                      <div class="file-drop__name" hidden></div>
                    </div>
                  </div>
                </div>
              </div>
            </section>

            <section class="form-section">
              <div class="form-section__title"><i data-lucide="user-round"></i> Trainer</div>
              <p class="form-section__desc">Who teaches this course and their background.</p>
              <div class="form-grid">
                <div class="field">
                  <label for="trainersname">Trainer Name</label>
                  <div class="input-with-icon">
                    <i data-lucide="user"></i>
                    <form:input path="trainersname" id="trainersname" cssClass="input" placeholder="Trainer full name"/>
                  </div>
                </div>
                <div class="field">
                  <label for="trainersdetails">Trainer Details</label>
                  <form:textarea path="trainersdetails" id="trainersdetails" cssClass="textarea" placeholder="Experience, expertise, credentials"/>
                </div>
              </div>
            </section>

            <div class="form-shell__footer">
              <span class="form-shell__footer-note">Course appears in Products after saving.</span>
              <div class="form-actions" style="margin:0">
                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/productsList">Cancel</a>
                <button class="btn btn-primary" type="submit">
                  <i data-lucide="check" style="width:16px;height:16px"></i> Save Course
                </button>
              </div>
            </div>
          </form:form>
        </div>

        <aside class="form-aside">
          <div class="form-tip">
            <div class="form-tip__title"><i data-lucide="lightbulb"></i> Catalog tips</div>
            <ul>
              <li>Use a clear course name customers recognize.</li>
              <li>Discounted price should be lower than original.</li>
              <li>High-quality images improve conversion.</li>
            </ul>
          </div>
          <div class="form-tip">
            <div class="form-tip__title"><i data-lucide="image"></i> Image guide</div>
            <p>Prefer landscape course images and a clear trainer portrait for best display.</p>
          </div>
        </aside>
      </div>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
<script>
  document.querySelectorAll(".file-field input[type='file']").forEach((input) => {
    const label = document.querySelector('[data-file-label="' + input.id + '"] .file-drop__name');
    if (!label) return;
    input.addEventListener("change", () => {
      if (input.files && input.files[0]) {
        label.hidden = false;
        label.textContent = input.files[0].name;
      } else {
        label.hidden = true;
        label.textContent = "";
      }
    });
  });
</script>
</body>
</html>
