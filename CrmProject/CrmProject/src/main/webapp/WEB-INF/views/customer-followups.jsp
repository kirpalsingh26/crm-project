<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Follow-ups · Premium CRM</title>
  <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Follow-ups"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>Follow-ups</h1>
          <p>Today's and scheduled customer follow-ups.</p>
        </div>
        <div class="field" style="min-width:220px;margin:0">
          <label for="datePickerId">Select date</label>
          <input type="date" class="input" id="datePickerId" onchange="getSelectedDate()" value="${param.selectedDate}"/>
        </div>
      </div>

      <div class="card">
        <div class="card-header">
          <h2 class="card-title">Scheduled calls</h2>
          <span class="badge badge-neutral">${fn:length(model_followups)} due</span>
        </div>
        <div class="card-body">
          <div class="table-wrap table-desktop">
            <table class="data-table" id="followupTable">
              <thead>
                <tr>
                  <th>#</th>
                  <th>Phone</th>
                  <th>Priority</th>
                  <th>Action</th>
                </tr>
              </thead>
              <tbody>
                <c:choose>
                  <c:when test="${empty model_followups}">
                    <tr>
                      <td colspan="4">
                        <div class="empty-state">
                          <h3>No follow-ups</h3>
                          <p>Nothing scheduled for this date.</p>
                          <a class="btn btn-secondary btn-sm" href="${pageContext.request.contextPath}/customerEnquiryPage">Add enquiry</a>
                        </div>
                      </td>
                    </tr>
                  </c:when>
                  <c:otherwise>
                    <c:forEach var="followup" items="${model_followups}" varStatus="loop">
                      <tr>
                        <td>${loop.index+1}</td>
                        <td><strong>${followup.phoneno}</strong></td>
                        <td><span class="badge badge-warning">Scheduled</span></td>
                        <td>
                          <button class="btn btn-secondary btn-sm" type="button" onclick="cusEnquiryHistory('${followup.phoneno}')">
                            <i data-lucide="history" style="width:14px;height:14px"></i> View history
                          </button>
                        </td>
                      </tr>
                    </c:forEach>
                  </c:otherwise>
                </c:choose>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
<script>
  function getSelectedDate() {
    var selectedDate = $("#datePickerId").val();
    window.location.href = '${pageContext.request.contextPath}/customerFolloupPage?selectedDate=' + encodeURIComponent(selectedDate);
  }
  function cusEnquiryHistory(phoneNumber) {
    if (phoneNumber) {
      window.location.href = '${pageContext.request.contextPath}/custEnquiryHistoryPage?phno=' + encodeURIComponent(phoneNumber);
    }
  }
</script>
</body>
</html>
