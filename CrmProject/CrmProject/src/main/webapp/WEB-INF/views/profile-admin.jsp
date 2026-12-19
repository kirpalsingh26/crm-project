<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Admin Dashboard · Premium CRM</title>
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
          <h1>Admin Dashboard</h1>
          <p>Live overview of leads, sales performance, and team capacity.</p>
          <div class="welcome-banner__stats">
            <div class="welcome-banner__stat">
              <strong>${stats.totalSales}</strong>
              <span>Total sales</span>
            </div>
            <div class="welcome-banner__stat">
              <strong>${stats.totalEnquiries}</strong>
              <span>Enquiries</span>
            </div>
            <div class="welcome-banner__stat">
              <strong>${stats.convertedLeads}</strong>
              <span>Converted</span>
            </div>
          </div>
        </div>
        <div class="welcome-banner__actions">
          <a class="btn btn-secondary" href="${pageContext.request.contextPath}/productsList">
            <i data-lucide="package" style="width:16px;height:16px"></i> Courses
          </a>
          <a class="btn btn-primary" href="${pageContext.request.contextPath}/addEmployee">
            <i data-lucide="user-plus" style="width:16px;height:16px"></i> Add Employee
          </a>
        </div>
      </section>

      <section class="quick-links">
        <a class="quick-link" href="${pageContext.request.contextPath}/emplist">
          <span class="quick-link__icon"><i data-lucide="users" style="width:16px;height:16px"></i></span>
          <div><strong>Employees</strong><span>${stats.totalEmployees} active</span></div>
        </a>
        <a class="quick-link" href="${pageContext.request.contextPath}/productsList">
          <span class="quick-link__icon"><i data-lucide="book-open" style="width:16px;height:16px"></i></span>
          <div><strong>Catalog</strong><span>${stats.totalProducts} courses</span></div>
        </a>
        <a class="quick-link" href="${pageContext.request.contextPath}/addProducts">
          <span class="quick-link__icon"><i data-lucide="plus-circle" style="width:16px;height:16px"></i></span>
          <div><strong>Add course</strong><span>Grow catalog</span></div>
        </a>
        <a class="quick-link" href="${pageContext.request.contextPath}/settings">
          <span class="quick-link__icon"><i data-lucide="settings" style="width:16px;height:16px"></i></span>
          <div><strong>Settings</strong><span>Preferences</span></div>
        </a>
      </section>

      <section class="kpi-grid">
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="users"></i></span></div>
          <div class="kpi-card__label">Active Employees</div>
          <div class="kpi-card__value">${stats.totalEmployees}</div>
          <div class="kpi-card__delta up">team capacity <span>ready</span></div>
        </article>
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="message-square"></i></span></div>
          <div class="kpi-card__label">Total Enquiries</div>
          <div class="kpi-card__value">${stats.totalEnquiries}</div>
          <div class="kpi-card__delta up">pipeline <span>active</span></div>
        </article>
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="shopping-bag"></i></span></div>
          <div class="kpi-card__label">Total Sales</div>
          <div class="kpi-card__value">${stats.totalSales}</div>
          <div class="kpi-card__delta up">conversions <span>recorded</span></div>
        </article>
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="package"></i></span></div>
          <div class="kpi-card__label">Products / Courses</div>
          <div class="kpi-card__value">${stats.totalProducts}</div>
          <div class="kpi-card__delta"><span>in catalog</span></div>
        </article>
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="calendar-clock"></i></span></div>
          <div class="kpi-card__label">Follow-ups Today</div>
          <div class="kpi-card__value">${stats.followupsToday}</div>
          <div class="kpi-card__delta"><span>scheduled today</span></div>
        </article>
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="badge-check"></i></span></div>
          <div class="kpi-card__label">Converted Leads</div>
          <div class="kpi-card__value">${stats.convertedLeads}</div>
          <div class="kpi-card__delta up">closed <span>status</span></div>
        </article>
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="percent"></i></span></div>
          <div class="kpi-card__label">Conversion Rate</div>
          <div class="kpi-card__value">${stats.conversionRate}%</div>
          <div class="kpi-card__delta"><span>leads closed</span></div>
        </article>
        <article class="kpi-card">
          <div class="kpi-card__top"><span class="kpi-card__icon"><i data-lucide="activity"></i></span></div>
          <div class="kpi-card__label">Open Pipeline</div>
          <div class="kpi-card__value">${stats.totalEnquiries - stats.convertedLeads}</div>
          <div class="kpi-card__delta"><span>still open</span></div>
        </article>
      </section>

      <section class="dashboard-charts">
        <div class="card chart-card chart-card--wide chart-card--tall">
          <div class="card-header">
            <h2 class="card-title">Sales over time</h2>
            <span class="chart-card__meta">Line · purchases by date</span>
          </div>
          <div class="card-body"><canvas id="salesLineChart" height="110"></canvas></div>
        </div>

        <div class="card chart-card">
          <div class="card-header">
            <h2 class="card-title">Sales by course</h2>
            <span class="chart-card__meta">Doughnut</span>
          </div>
          <div class="card-body"><canvas id="salesCourseChart" height="160"></canvas></div>
        </div>

        <div class="card chart-card">
          <div class="card-header">
            <h2 class="card-title">Enquiry status</h2>
            <span class="chart-card__meta">Pie</span>
          </div>
          <div class="card-body"><canvas id="enquiryStatusChart" height="160"></canvas></div>
        </div>

        <div class="card chart-card">
          <div class="card-header">
            <h2 class="card-title">Interest by course</h2>
            <span class="chart-card__meta">Bar</span>
          </div>
          <div class="card-body"><canvas id="enquiryCourseChart" height="160"></canvas></div>
        </div>

        <div class="card chart-card">
          <div class="card-header">
            <h2 class="card-title">Workspace pulse</h2>
            <span class="chart-card__meta">Radar</span>
          </div>
          <div class="card-body"><canvas id="pulseRadarChart" height="160"></canvas></div>
        </div>
      </section>

      <section class="dashboard-grid">
        <div class="card">
          <div class="card-header">
            <h2 class="card-title">Recent Activity</h2>
          </div>
          <div class="card-body activity-list">
            <div class="activity-item">
              <div class="activity-item__dot"><i data-lucide="users"></i></div>
              <div>
                <div class="activity-item__title">${stats.totalEmployees} employees in the workspace</div>
                <div class="activity-item__meta">Team management · Ready</div>
              </div>
            </div>
            <div class="activity-item">
              <div class="activity-item__dot"><i data-lucide="package"></i></div>
              <div>
                <div class="activity-item__title">${stats.totalProducts} products available</div>
                <div class="activity-item__meta">Catalog synced · Today</div>
              </div>
            </div>
            <div class="activity-item">
              <div class="activity-item__dot"><i data-lucide="shopping-cart"></i></div>
              <div>
                <div class="activity-item__title">${stats.totalSales} course sales recorded</div>
                <div class="activity-item__meta">Sales pipeline · Updated</div>
              </div>
            </div>
            <div class="activity-item">
              <div class="activity-item__dot"><i data-lucide="calendar-clock"></i></div>
              <div>
                <div class="activity-item__title">${stats.followupsToday} follow-ups due today</div>
                <div class="activity-item__meta">Follow-up board · Live</div>
              </div>
            </div>
          </div>
        </div>
        <div class="card">
          <div class="card-header">
            <h2 class="card-title">Quick Actions</h2>
          </div>
          <div class="card-body quick-actions">
            <a class="quick-action" href="${pageContext.request.contextPath}/addEmployee">
              <span class="quick-action__icon"><i data-lucide="user-plus" style="width:16px;height:16px"></i></span>
              <div><strong>Add employee</strong><span>Create a new team login</span></div>
            </a>
            <a class="quick-action" href="${pageContext.request.contextPath}/addProducts">
              <span class="quick-action__icon"><i data-lucide="book-plus" style="width:16px;height:16px"></i></span>
              <div><strong>Add course</strong><span>Publish to catalog</span></div>
            </a>
            <a class="quick-action" href="${pageContext.request.contextPath}/emplist">
              <span class="quick-action__icon"><i data-lucide="users" style="width:16px;height:16px"></i></span>
              <div><strong>Manage team</strong><span>Edit or remove access</span></div>
            </a>
          </div>
        </div>
      </section>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
<script>
(function () {
  if (!window.Chart) return;

  const isDark = document.documentElement.getAttribute('data-theme') === 'dark';
  const tick = isDark ? '#A1A1AA' : '#64748B';
  const grid = isDark ? '#27272A' : '#E2E8F0';
  const palette = ['#4F46E5', '#0284C7', '#16A34A', '#D97706', '#DC2626', '#7C3AED', '#0891B2', '#CA8A04'];

  function pairs(labels, values, fallbackLabel) {
    if (!labels.length) return { labels: [fallbackLabel || 'No data'], values: [0] };
    return { labels, values };
  }

  const salesLabels = [
    <c:forEach items="${model_count_course_sale}" var="row" varStatus="status">
      "${row[0]}"<c:if test="${!status.last}">,</c:if>
    </c:forEach>
  ];
  const salesValues = [
    <c:forEach items="${model_count_course_sale}" var="row" varStatus="status">
      ${row[1]}<c:if test="${!status.last}">,</c:if>
    </c:forEach>
  ];

  const courseSaleLabels = [
    <c:forEach items="${model_sales_by_course}" var="row" varStatus="status">
      "${row[0]}"<c:if test="${!status.last}">,</c:if>
    </c:forEach>
  ];
  const courseSaleValues = [
    <c:forEach items="${model_sales_by_course}" var="row" varStatus="status">
      ${row[1]}<c:if test="${!status.last}">,</c:if>
    </c:forEach>
  ];

  const statusLabels = [
    <c:forEach items="${model_enquiries_by_status}" var="row" varStatus="status">
      "${empty row[0] ? 'Unknown' : row[0]}"<c:if test="${!status.last}">,</c:if>
    </c:forEach>
  ];
  const statusValues = [
    <c:forEach items="${model_enquiries_by_status}" var="row" varStatus="status">
      ${row[1]}<c:if test="${!status.last}">,</c:if>
    </c:forEach>
  ];

  const interestLabels = [
    <c:forEach items="${model_enquiries_by_course}" var="row" varStatus="status">
      "${empty row[0] ? 'General' : row[0]}"<c:if test="${!status.last}">,</c:if>
    </c:forEach>
  ];
  const interestValues = [
    <c:forEach items="${model_enquiries_by_course}" var="row" varStatus="status">
      ${row[1]}<c:if test="${!status.last}">,</c:if>
    </c:forEach>
  ];

  const sales = pairs(salesLabels, salesValues, 'No sales');
  const byCourse = pairs(courseSaleLabels, courseSaleValues, 'No courses');
  const byStatus = pairs(statusLabels, statusValues, 'No enquiries');
  const byInterest = pairs(interestLabels, interestValues, 'No interest data');

  const lineEl = document.getElementById('salesLineChart');
  if (lineEl) {
    new Chart(lineEl, {
      type: 'line',
      data: {
        labels: sales.labels,
        datasets: [{
          label: 'Sales',
          data: sales.values,
          borderColor: '#4F46E5',
          backgroundColor: 'rgba(79,70,229,.14)',
          fill: true,
          tension: 0.35,
          pointRadius: 3,
          pointBackgroundColor: '#4F46E5'
        }]
      },
      options: {
        responsive: true,
        plugins: { legend: { display: false } },
        scales: {
          x: { ticks: { color: tick }, grid: { color: grid } },
          y: { beginAtZero: true, ticks: { color: tick, precision: 0 }, grid: { color: grid } }
        }
      }
    });
  }

  const doughnutEl = document.getElementById('salesCourseChart');
  if (doughnutEl) {
    new Chart(doughnutEl, {
      type: 'doughnut',
      data: {
        labels: byCourse.labels,
        datasets: [{
          data: byCourse.values,
          backgroundColor: palette,
          borderWidth: 0
        }]
      },
      options: {
        responsive: true,
        plugins: {
          legend: {
            position: 'bottom',
            labels: { color: tick, boxWidth: 12, padding: 14 }
          }
        },
        cutout: '62%'
      }
    });
  }

  const pieEl = document.getElementById('enquiryStatusChart');
  if (pieEl) {
    new Chart(pieEl, {
      type: 'pie',
      data: {
        labels: byStatus.labels,
        datasets: [{
          data: byStatus.values,
          backgroundColor: palette,
          borderWidth: 0
        }]
      },
      options: {
        responsive: true,
        plugins: {
          legend: {
            position: 'bottom',
            labels: { color: tick, boxWidth: 12, padding: 14 }
          }
        }
      }
    });
  }

  const barEl = document.getElementById('enquiryCourseChart');
  if (barEl) {
    new Chart(barEl, {
      type: 'bar',
      data: {
        labels: byInterest.labels,
        datasets: [{
          label: 'Enquiries',
          data: byInterest.values,
          backgroundColor: 'rgba(2,132,199,.75)',
          borderRadius: 8,
          maxBarThickness: 42
        }]
      },
      options: {
        responsive: true,
        plugins: { legend: { display: false } },
        scales: {
          x: { ticks: { color: tick }, grid: { display: false } },
          y: { beginAtZero: true, ticks: { color: tick, precision: 0 }, grid: { color: grid } }
        }
      }
    });
  }

  const radarEl = document.getElementById('pulseRadarChart');
  if (radarEl) {
    new Chart(radarEl, {
      type: 'radar',
      data: {
        labels: ['Employees', 'Enquiries', 'Sales', 'Products', 'Follow-ups', 'Converted'],
        datasets: [{
          label: 'Workspace',
          data: [
            ${stats.totalEmployees},
            ${stats.totalEnquiries},
            ${stats.totalSales},
            ${stats.totalProducts},
            ${stats.followupsToday},
            ${stats.convertedLeads}
          ],
          borderColor: '#7C3AED',
          backgroundColor: 'rgba(124,58,237,.18)',
          pointBackgroundColor: '#7C3AED'
        }]
      },
      options: {
        responsive: true,
        plugins: { legend: { display: false } },
        scales: {
          r: {
            beginAtZero: true,
            ticks: { display: false },
            grid: { color: grid },
            angleLines: { color: grid },
            pointLabels: { color: tick }
          }
        }
      }
    });
  }
})();
</script>
</body>
</html>
