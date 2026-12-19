<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<div class="command-palette" role="dialog" aria-modal="true" aria-label="Command palette">
  <div class="command-palette__panel">
    <input class="command-palette__input" type="search" placeholder="Search customers, employees, products..." data-command-input>
    <div class="command-palette__results" data-command-results></div>
  </div>
</div>

<div class="modal-backdrop" id="logoutModal" role="dialog" aria-modal="true" aria-labelledby="logoutTitle">
  <div class="modal-panel">
    <div class="modal-panel__header">
      <h3 id="logoutTitle">Confirm logout</h3>
      <button class="btn btn-ghost btn-icon" type="button" data-modal-close="logoutModal" aria-label="Close">
        <i data-lucide="x"></i>
      </button>
    </div>
    <div class="modal-panel__body">
      Are you sure you want to sign out of Premium CRM?
    </div>
    <div class="modal-panel__footer">
      <button class="btn btn-secondary" type="button" data-modal-close="logoutModal">Cancel</button>
      <a class="btn btn-danger" href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
  </div>
</div>

<div class="toast-stack" aria-live="polite"></div>
