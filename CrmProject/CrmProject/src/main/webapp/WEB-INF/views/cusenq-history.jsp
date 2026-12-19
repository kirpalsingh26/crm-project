<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Enquiry History · Premium CRM</title>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Enquiry History"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>Enquiry History</h1>
          <p>Previous conversations for this customer.</p>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/customerEnquiryPage">
          <i data-lucide="arrow-left" style="width:16px;height:16px"></i> Back
        </a>
      </div>

      <div class="card" style="margin-bottom:16px">
        <div class="card-header">
          <h2 class="card-title">Past enquiries</h2>
          <c:if test="${not empty model_custenq}">
            <span class="badge badge-info">${model_custenq[0].phoneno}</span>
          </c:if>
        </div>
        <div class="card-body">
          <c:choose>
            <c:when test="${empty model_custenq}">
              <div class="empty-state"><h3>No history found</h3><p>Start a new enquiry for this phone.</p></div>
            </c:when>
            <c:otherwise>
              <div class="table-wrap">
                <table class="data-table">
                  <thead>
                    <tr>
                      <th>Name</th>
                      <th>Phone</th>
                      <th>Course</th>
                      <th>Status</th>
                      <th>Date</th>
                      <th>Discussion</th>
                    </tr>
                  </thead>
                  <tbody>
                    <c:forEach var="item" items="${model_custenq}">
                      <tr>
                        <td>${item.name}</td>
                        <td>${item.phoneno}</td>
                        <td>${item.interestedcourse}</td>
                        <td>
                          <c:choose>
                            <c:when test="${item.status == '1'}"><span class="badge badge-info">New / Open</span></c:when>
                            <c:when test="${item.status == '2'}"><span class="badge badge-success">Interested - Closed</span></c:when>
                            <c:when test="${item.status == '3'}"><span class="badge badge-warning">Not Interested - Closed</span></c:when>
                            <c:when test="${item.status == '4'}"><span class="badge badge-success">Purchased - Closed</span></c:when>
                            <c:when test="${item.status == 'New / Open'}"><span class="badge badge-info">${item.status}</span></c:when>
                            <c:when test="${fn:contains(item.status, 'Not Interested')}"><span class="badge badge-warning">${item.status}</span></c:when>
                            <c:when test="${fn:contains(item.status, 'Closed')}"><span class="badge badge-success">${item.status}</span></c:when>
                            <c:otherwise><span class="badge badge-neutral">${item.status}</span></c:otherwise>
                          </c:choose>
                        </td>
                        <td>${item.enquirydate} ${item.enquirytime}</td>
                        <td>${item.discussion}</td>
                      </tr>
                    </c:forEach>
                  </tbody>
                </table>
              </div>
            </c:otherwise>
          </c:choose>
        </div>
      </div>

      <div class="form-page">
        <div class="form-shell">
          <div class="form-shell__header">
            <div class="form-shell__icon"><i data-lucide="plus-circle"></i></div>
            <div>
              <h1>Add another enquiry</h1>
              <p>Continue the conversation with an updated status and notes.</p>
            </div>
          </div>

          <form:form action="${pageContext.request.contextPath}/custEnquiryForm" method="post" modelAttribute="modelCustEnquiryAttr">
            <c:if test="${not empty model_custenq}">
              <form:hidden path="phoneno" value="${model_custenq[0].phoneno}"/>
            </c:if>
            <section class="form-section">
              <div class="form-section__title"><i data-lucide="message-square"></i> Update</div>
              <p class="form-section__desc">New discussion details for this phone number.</p>
              <div class="form-grid">
                <div class="field">
                  <label>Name</label>
                  <form:input path="custEnquiry.name" cssClass="input" placeholder="Customer name"/>
                </div>
                <div class="field">
                  <label>Course</label>
                  <form:select path="custEnquiry.interestedcourse" cssClass="select">
                    <form:option value="">Select course</form:option>
                    <form:options items="${model_coursename_list}"/>
                  </form:select>
                </div>
                <div class="field full">
                  <label>Discussion</label>
                  <form:textarea path="custEnquiry.discussion" cssClass="textarea" placeholder="Latest conversation notes"/>
                </div>
                <div class="field">
                  <label>Type</label>
                  <form:select path="custEnquiry.enquirytype" cssClass="select">
                    <form:option value="Call">Call</form:option>
                    <form:option value="Mail">Mail</form:option>
                    <form:option value="Website">Website</form:option>
                    <form:option value="Social Networking">Social Networking</form:option>
                  </form:select>
                </div>
                <div class="field">
                  <label>Status</label>
                  <form:select path="custEnquiry.status" cssClass="select">
                    <form:option value="New / Open">New / Open</form:option>
                    <form:option value="Interested - Closed">Interested - Closed</form:option>
                    <form:option value="Not Interested - Closed">Not Interested - Closed</form:option>
                    <form:option value="Purchased - Closed">Purchased - Closed</form:option>
                  </form:select>
                </div>
                <div class="field">
                  <label>Follow-up Date</label>
                  <form:input type="date" path="custFollowup.followupdate" cssClass="input"/>
                </div>
                <div class="field">
                  <label>Call To</label>
                  <form:select path="custEnquiry.callto" cssClass="select">
                    <form:option value="Company to Customer">Company to Customer</form:option>
                    <form:option value="Customer to Company">Customer to Company</form:option>
                  </form:select>
                </div>
              </div>
            </section>

            <div class="form-shell__footer">
              <span class="form-shell__footer-note">Linked to the same phone number above.</span>
              <div class="form-actions" style="margin:0">
                <button class="btn btn-primary" type="submit">
                  <i data-lucide="save" style="width:16px;height:16px"></i> Save Enquiry
                </button>
              </div>
            </div>
          </form:form>
        </div>

        <aside class="form-aside">
          <div class="form-tip">
            <div class="form-tip__title"><i data-lucide="lightbulb"></i> Tip</div>
            <p>Update status to Purchased when they buy, then record the sale on the Sale Course page.</p>
          </div>
        </aside>
      </div>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
</body>
</html>
