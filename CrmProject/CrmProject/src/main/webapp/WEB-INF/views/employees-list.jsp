<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Employees · Premium CRM</title>
</head>
<body>
<div class="app-shell">
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp"><jsp:param name="pageTitle" value="Employees"/></jsp:include>
    <main class="app-content fade-in">
      <div class="page-header">
        <div>
          <h1>Employees</h1>
          <p>Manage team members, contact details, and account access.</p>
        </div>
        <a class="btn btn-primary" href="${pageContext.request.contextPath}/addEmployee">
          <i data-lucide="user-plus" style="width:16px;height:16px"></i> Add Employee
        </a>
      </div>

      <div class="employees-shell">
        <c:choose>
          <c:when test="${empty model_list_emp}">
            <div class="card-body empty-state">
              <div class="empty-state__icon"><i data-lucide="users"></i></div>
              <h3>No employees found</h3>
              <p>Start by adding your first employee.</p>
              <a class="btn btn-primary" href="${pageContext.request.contextPath}/addEmployee" style="margin-top:12px">Add Employee</a>
            </div>
          </c:when>
          <c:otherwise>
            <div class="employees-toolbar">
              <div class="employees-toolbar__meta">
                <span class="badge badge-info">Page ${model_current_page} of ${model_total_pages}</span>
                <span>${fn:length(model_list_emp)} shown on this page</span>
              </div>
              <label class="employees-toolbar__search">
                <i data-lucide="search"></i>
                <input type="search" id="employeeSearch" placeholder="Search name, email, or phone..." autocomplete="off">
              </label>
            </div>

            <div class="table-wrap table-desktop">
              <table class="data-table" id="employeeTable">
                <thead>
                  <tr>
                    <th>Employee</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Status</th>
                    <th>Actions</th>
                  </tr>
                </thead>
                <tbody>
                  <c:forEach var="employee" items="${model_list_emp}">
                    <c:set var="initials" value="${fn:toUpperCase(fn:substring(employee.name, 0, 1))}" />
                    <tr data-search="${employee.name} ${employee.email} ${employee.phoneno}">
                      <td>
                        <div class="person-cell">
                          <div class="person-avatar">${initials}</div>
                          <div>
                            <div class="person-cell__name">${employee.name}</div>
                            <div class="person-cell__sub">Employee account</div>
                          </div>
                        </div>
                      </td>
                      <td>
                        <div class="contact-cell">
                          <i data-lucide="mail"></i>
                          <span>${employee.email}</span>
                        </div>
                      </td>
                      <td>
                        <div class="contact-cell">
                          <i data-lucide="phone"></i>
                          <span>${employee.phoneno}</span>
                        </div>
                      </td>
                      <td><span class="badge badge-success">Active</span></td>
                      <td>
                        <div class="table-actions">
                          <a class="btn btn-secondary btn-sm"
                            href="${pageContext.request.contextPath}/editEmployee?empEmail=${employee.email}">
                            <i data-lucide="pencil" style="width:14px;height:14px"></i> Edit
                          </a>
                          <button class="btn btn-danger btn-sm btn-icon-sm" type="button"
                            aria-label="Delete ${employee.name}"
                            data-email="${employee.email}"
                            data-name="${fn:escapeXml(employee.name)}"
                            onclick="confirmDelete(this.dataset.email, this.dataset.name)">
                            <i data-lucide="trash-2" style="width:14px;height:14px"></i>
                          </button>
                        </div>
                      </td>
                    </tr>
                  </c:forEach>
                </tbody>
              </table>
            </div>

            <div class="mobile-cards" id="employeeMobileCards" style="padding:14px">
              <c:forEach var="employee" items="${model_list_emp}">
                <c:set var="initials" value="${fn:toUpperCase(fn:substring(employee.name, 0, 1))}" />
                <div class="mobile-card" data-search="${employee.name} ${employee.email} ${employee.phoneno}">
                  <div class="mobile-card__head">
                    <div class="person-avatar person-avatar--sm">${initials}</div>
                    <div>
                      <strong>${employee.name}</strong>
                      <span>${employee.email}</span>
                    </div>
                  </div>
                  <div class="mobile-card__row"><span>Phone</span><span>${employee.phoneno}</span></div>
                  <div class="mobile-card__row"><span>Status</span><span class="badge badge-success">Active</span></div>
                  <div class="mobile-card__actions">
                    <a class="btn btn-secondary btn-sm"
                      href="${pageContext.request.contextPath}/editEmployee?empEmail=${employee.email}">Edit</a>
                    <button class="btn btn-danger btn-sm" type="button"
                      data-email="${employee.email}"
                      data-name="${fn:escapeXml(employee.name)}"
                      onclick="confirmDelete(this.dataset.email, this.dataset.name)">Delete</button>
                  </div>
                </div>
              </c:forEach>
            </div>

            <div class="card-body empty-state" id="employeeEmptyFilter" hidden>
              <div class="empty-state__icon"><i data-lucide="search-x"></i></div>
              <h3>No matching employees</h3>
              <p>Try another name, email, or phone number.</p>
            </div>

            <div class="employees-footer">
              <span class="employees-footer__note">Use search to filter the current page.</span>
              <div class="pagination">
                <a class="page-link ${model_current_page == 1 ? 'is-disabled' : ''}"
                   href="${pageContext.request.contextPath}/emplist?page=${model_current_page-1}">Prev</a>
                <c:forEach begin="1" end="${model_total_pages}" var="pageNumber">
                  <a class="page-link ${model_current_page == pageNumber ? 'is-active' : ''}"
                     href="${pageContext.request.contextPath}/emplist?page=${pageNumber}">${pageNumber}</a>
                </c:forEach>
                <a class="page-link ${model_current_page == model_total_pages ? 'is-disabled' : ''}"
                   href="${pageContext.request.contextPath}/emplist?page=${model_current_page+1}">Next</a>
              </div>
            </div>
          </c:otherwise>
        </c:choose>
      </div>
    </main>
  </div>
</div>

<div class="modal-backdrop" id="deleteEmpModal">
  <div class="modal-panel">
    <div class="modal-panel__header">
      <h3>Delete employee</h3>
      <button class="btn btn-ghost btn-icon" type="button" data-modal-close="deleteEmpModal"><i data-lucide="x"></i></button>
    </div>
    <div class="modal-panel__body">
      Are you sure you want to delete <strong id="deleteEmpName"></strong>? This cannot be undone.
    </div>
    <div class="modal-panel__footer">
      <button class="btn btn-secondary" type="button" data-modal-close="deleteEmpModal">Cancel</button>
      <a class="btn btn-danger" id="deleteEmpLink" href="#">Delete</a>
    </div>
  </div>
</div>

<jsp:include page="layout/scripts.jsp"/>
<script>
  function confirmDelete(email, name) {
    document.getElementById('deleteEmpName').textContent = name || email;
    document.getElementById('deleteEmpLink').href =
      '${pageContext.request.contextPath}/deleteEmployee?empEmail=' + encodeURIComponent(email);
    CRM.modal.open('deleteEmpModal');
  }

  (function () {
    const input = document.getElementById('employeeSearch');
    const empty = document.getElementById('employeeEmptyFilter');
    if (!input) return;

    input.addEventListener('input', () => {
      const q = input.value.trim().toLowerCase();
      let visible = 0;
      document.querySelectorAll('#employeeTable tbody tr, #employeeMobileCards .mobile-card').forEach((row) => {
        const hay = (row.getAttribute('data-search') || '').toLowerCase();
        const show = !q || hay.includes(q);
        row.classList.toggle('is-hidden', !show);
        if (show && row.tagName === 'TR') visible += 1;
      });
      // On mobile, count cards instead
      if (window.matchMedia('(max-width: 768px)').matches) {
        visible = 0;
        document.querySelectorAll('#employeeMobileCards .mobile-card').forEach((card) => {
          if (!card.classList.contains('is-hidden')) visible += 1;
        });
      }
      if (empty) empty.hidden = visible !== 0;
      if (window.lucide) lucide.createIcons();
    });
  })();
</script>
</body>
</html>
