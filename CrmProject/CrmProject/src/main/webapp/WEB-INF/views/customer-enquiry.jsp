<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Customer Enquiry · Premium CRM</title>
  <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Enquiries"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>Customer Enquiry</h1>
          <p>Capture leads and schedule follow-ups.</p>
        </div>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/customerFolloupPage">
          <i data-lucide="calendar-clock" style="width:16px;height:16px"></i> Follow-ups
        </a>
      </div>

      <div class="form-page">
        <div class="form-shell">
          <div class="form-shell__header">
            <div class="form-shell__icon"><i data-lucide="message-square-plus"></i></div>
            <div>
              <h1>New enquiry</h1>
              <p>Enter phone first — existing customers will open history instead.</p>
            </div>
          </div>

          <form:form action="${pageContext.request.contextPath}/custEnquiryForm" method="post" modelAttribute="modelCustEnquiryAttr">
            <section class="form-section">
              <div class="form-section__title"><i data-lucide="user"></i> Customer</div>
              <p class="form-section__desc">Contact details for this lead.</p>
              <div class="form-grid">
                <div class="field">
                  <label for="phonenoInput">Phone</label>
                  <div class="input-with-icon">
                    <i data-lucide="phone"></i>
                    <form:input path="phoneno" cssClass="input" id="phonenoInput" placeholder="10-digit number"/>
                  </div>
                  <button type="button" id="getHistoryBtn" class="btn btn-secondary btn-sm" style="display:none;margin-top:8px" onclick="custEnquiryHistory()">
                    <i data-lucide="history" style="width:14px;height:14px"></i> Get History
                  </button>
                  <form:errors path="phoneno" cssClass="error"/>
                </div>
                <div class="field">
                  <label for="nameInput">Name</label>
                  <div class="input-with-icon">
                    <i data-lucide="user"></i>
                    <form:input path="custEnquiry.name" id="nameInput" cssClass="input" placeholder="Customer name"/>
                  </div>
                  <form:errors path="custEnquiry.name" cssClass="error"/>
                </div>
              </div>
            </section>

            <section class="form-section">
              <div class="form-section__title"><i data-lucide="book-open"></i> Interest</div>
              <p class="form-section__desc">Course and how they reached you.</p>
              <div class="form-grid">
                <div class="field">
                  <label for="interestedcourseInput">Interested Course</label>
                  <form:select path="custEnquiry.interestedcourse" id="interestedcourseInput" cssClass="select">
                    <form:option value="">Select course</form:option>
                    <form:options items="${model_coursename_list}"/>
                  </form:select>
                </div>
                <div class="field">
                  <label for="enquirytypeInput">Enquiry Type / Source</label>
                  <form:select path="custEnquiry.enquirytype" id="enquirytypeInput" cssClass="select">
                    <form:option value="">Select source</form:option>
                    <form:option value="Call">Call</form:option>
                    <form:option value="Mail">Mail</form:option>
                    <form:option value="Website">Website</form:option>
                    <form:option value="Social Networking">Social Networking</form:option>
                  </form:select>
                </div>
                <div class="field full">
                  <label for="discussionInput">Discussion / Notes</label>
                  <form:textarea path="custEnquiry.discussion" id="discussionInput" cssClass="textarea" placeholder="What did you discuss?"/>
                </div>
              </div>
            </section>

            <section class="form-section">
              <div class="form-section__title"><i data-lucide="flag"></i> Status & follow-up</div>
              <p class="form-section__desc">Open leads can schedule a follow-up date.</p>
              <div class="form-grid">
                <div class="field">
                  <label for="statusInput">Status</label>
                  <form:select path="custEnquiry.status" id="statusInput" cssClass="select" onchange="handleOption()">
                    <form:option value="">Select status</form:option>
                    <form:option value="New / Open">New / Open</form:option>
                    <form:option value="Interested - Closed">Interested - Closed</form:option>
                    <form:option value="Not Interested - Closed">Not Interested - Closed</form:option>
                    <form:option value="Purchased - Closed">Purchased - Closed</form:option>
                  </form:select>
                </div>
                <div class="field">
                  <label for="followupdateInput">Follow-up Date</label>
                  <form:input type="date" path="custFollowup.followupdate" id="followupdateInput" cssClass="input"/>
                </div>
                <div class="field">
                  <label for="calltoInput">Call Direction</label>
                  <form:select path="custEnquiry.callto" id="calltoInput" cssClass="select">
                    <form:option value="">Select</form:option>
                    <form:option value="Customer to Company">Customer to Company</form:option>
                    <form:option value="Company to Customer">Company to Customer</form:option>
                  </form:select>
                </div>
              </div>
            </section>

            <div class="form-shell__footer">
              <span class="form-shell__footer-note">Closed statuses disable the follow-up date.</span>
              <div class="form-actions" style="margin:0">
                <button class="btn btn-primary" type="submit" id="addEnquiryBtnId">
                  <i data-lucide="plus" style="width:16px;height:16px"></i> Add Enquiry
                </button>
              </div>
            </div>
          </form:form>
        </div>

        <aside class="form-aside">
          <div class="form-tip">
            <div class="form-tip__title"><i data-lucide="lightbulb"></i> Tip</div>
            <p>If the phone already exists, use Get History to continue the conversation instead of creating a duplicate lead.</p>
          </div>
          <div class="form-tip">
            <div class="form-tip__title"><i data-lucide="info"></i> Status guide</div>
            <ul>
              <li><strong>New / Open</strong> — still in pipeline</li>
              <li><strong>Interested / Purchased</strong> — converted</li>
              <li><strong>Not Interested</strong> — closed lost</li>
            </ul>
          </div>
        </aside>
      </div>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
<script>
  $(function () {
    $('#phonenoInput').on('keyup', function () {
      var phoneNumber = $(this).val();
      $.ajax({
        url: '${pageContext.request.contextPath}/checkPhoneNumberAvailability',
        data: { phoneNumber: phoneNumber },
        success: function (response) {
          if (response === 'exist') {
            $('#phonenoInput').css('border-color', 'var(--danger)');
            $("#nameInput,#discussionInput,#followupdateInput").prop('readonly', true);
            $("#interestedcourseInput,#enquirytypeInput,#statusInput,#calltoInput,#addEnquiryBtnId").prop('disabled', true);
            $('#getHistoryBtn').show();
          } else {
            $('#phonenoInput').css('border-color', '');
            $("#nameInput,#discussionInput,#followupdateInput").prop('readonly', false);
            $("#interestedcourseInput,#enquirytypeInput,#statusInput,#calltoInput,#addEnquiryBtnId").prop('disabled', false);
            $('#getHistoryBtn').hide();
          }
        }
      });
    });
  });
  function custEnquiryHistory() {
    var phoneNumber = $('#phonenoInput').val();
    if (phoneNumber) {
      window.location.href = '${pageContext.request.contextPath}/custEnquiryHistoryPage?phno=' + encodeURIComponent(phoneNumber);
    }
  }
  function handleOption() {
    $('#followupdateInput').prop('readonly', document.getElementById('statusInput').value !== 'New / Open');
  }
</script>
</body>
</html>
