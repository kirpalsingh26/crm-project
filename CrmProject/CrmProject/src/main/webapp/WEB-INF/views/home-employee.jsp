<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Employee Dashboard · Premium CRM</title>
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.1/dist/chart.umd.min.js"></script>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp">
      <jsp:param name="pageTitle" value="Dashboard"/>
    </jsp:include>
    <main class="app-content fade-in">
      <section class="welcome-banner">
        <div>
          <h1>Welcome, ${session_employee.name}</h1>
          <p>Your CRM workspace for enquiries, follow-ups, and sales.</p>
        </div>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/customerEnquiryPage">
          <i data-lucide="plus" style="width:16px;height:16px"></i> New Enquiry
        </a>
      </section>

      <section class="kpi-grid">
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="message-square"></i></span></div>
          <div class="kpi-card__label">Total Leads</div>
          <div class="kpi-card__value">${stats.totalEnquiries}</div>
          <div class="kpi-card__delta up">+12.5% <span>vs last month</span></div>
        </article>
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="calendar-clock"></i></span></div>
          <div class="kpi-card__label">Follow-ups Today</div>
          <div class="kpi-card__value">${stats.followupsToday}</div>
          <div class="kpi-card__delta"><span>due today</span></div>
        </article>
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="badge-check"></i></span></div>
          <div class="kpi-card__label">Converted</div>
          <div class="kpi-card__value">${stats.convertedLeads}</div>
          <div class="kpi-card__delta up">+6.4% <span>vs last month</span></div>
        </article>
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="shopping-cart"></i></span></div>
          <div class="kpi-card__label">Total Sales</div>
          <div class="kpi-card__value">${stats.totalSales}</div>
          <div class="kpi-card__delta up">+8.1% <span>vs last month</span></div>
        </article>
      </section>

      <section class="dashboard-grid">
        <div class="card chart-card">
          <div class="card-header"><h2 class="card-title">Sales Overview</h2></div>
          <div class="card-body"><canvas id="salesChart" height="120"></canvas></div>
        </div>
        <div class="card">
          <div class="card-header"><h2 class="card-title">Quick Actions</h2></div>
          <div class="card-body quick-actions">
            <a class="quick-action" href="${pageContext.request.contextPath}/customerEnquiryPage">
              <span class="quick-action__icon"><i data-lucide="message-square" style="width:16px;height:16px"></i></span>
              <div>
                <strong>Customer Enquiry</strong>
                <span>Capture a new lead</span>
              </div>
            </a>
            <a class="quick-action" href="${pageContext.request.contextPath}/customerFolloupPage">
              <span class="quick-action__icon"><i data-lucide="calendar-clock" style="width:16px;height:16px"></i></span>
              <div>
                <strong>Today's Follow-ups</strong>
                <span>Calls scheduled for today</span>
              </div>
            </a>
            <a class="quick-action" href="${pageContext.request.contextPath}/saleCourse">
              <span class="quick-action__icon"><i data-lucide="shopping-cart" style="width:16px;height:16px"></i></span>
              <div>
                <strong>Record a Sale</strong>
                <span>Log a course conversion</span>
              </div>
            </a>
          </div>
        </div>
      </section>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
<script>
  const labels = [
    <c:forEach items="${model_count_course_sale}" var="row" varStatus="status">
      "${row[0]}"<c:if test="${!status.last}">,</c:if>
    </c:forEach>
  ];
  const values = [
    <c:forEach items="${model_count_course_sale}" var="row" varStatus="status">
      ${row[1]}<c:if test="${!status.last}">,</c:if>
    </c:forEach>
  ];
  const ctx = document.getElementById('salesChart');
  if (ctx && window.Chart) {
    new Chart(ctx, {
      type: 'bar',
      data: {
        labels: labels.length ? labels : ['No data'],
        datasets: [{
          data: values.length ? values : [0],
          backgroundColor: '#4F46E5',
          borderRadius: 8
        }]
      },
      options: {
        responsive: true,
        plugins: { legend: { display: false } },
        scales: { y: { beginAtZero: true } }
      }
    });
  }
</script>
</body>
</html>
