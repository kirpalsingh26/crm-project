<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <jsp:include page="layout/head.jsp"/>
  <title>Settings · Premium CRM</title>
</head>
<body>
<div class="app-shell" data-settings-page>
  <jsp:include page="layout/sidebar.jsp"/>
  <div class="app-main">
    <jsp:include page="layout/topbar.jsp">
      <jsp:param name="pageTitle" value="Settings"/>
    </jsp:include>
    <main class="app-content fade-in">
      <section class="settings-hero">
        <div class="settings-hero__content">
          <div class="settings-hero__eyebrow"><i data-lucide="sliders-horizontal" style="width:14px;height:14px"></i> Preferences</div>
          <h1>Settings</h1>
          <p>Personalize appearance, alerts, and workspace behavior. Changes apply instantly in this browser.</p>
        </div>
        <div class="settings-hero__actions">
          <div class="settings-save-pill is-saved" data-settings-save-pill>
            <span class="settings-save-pill__dot"></span>
            <span data-settings-save-text>All changes saved</span>
          </div>
          <button class="btn btn-secondary btn-sm" type="button" data-settings-reset>
            <i data-lucide="rotate-ccw" style="width:14px;height:14px"></i> Reset
          </button>
        </div>
      </section>

      <div class="settings-summary">
        <div class="settings-summary__card">
          <strong>Theme</strong>
          <span data-settings-theme-label>Light</span>
        </div>
        <div class="settings-summary__card">
          <strong>Alerts on</strong>
          <span data-settings-alerts-count>2</span>
        </div>
        <div class="settings-summary__card">
          <strong>Sidebar</strong>
          <span data-settings-sidebar-label>Expanded</span>
        </div>
      </div>

      <div class="settings-layout">
        <nav class="settings-nav" aria-label="Settings sections">
          <div class="settings-nav__label">Sections</div>
          <button class="settings-nav__btn is-active" type="button" data-settings-nav="profile">
            <span class="settings-nav__icon"><i data-lucide="user"></i></span>
            <span class="settings-nav__copy"><strong>Profile</strong><span>Your account</span></span>
          </button>
          <button class="settings-nav__btn" type="button" data-settings-nav="appearance">
            <span class="settings-nav__icon"><i data-lucide="palette"></i></span>
            <span class="settings-nav__copy"><strong>Appearance</strong><span>Theme & motion</span></span>
          </button>
          <button class="settings-nav__btn" type="button" data-settings-nav="notifications">
            <span class="settings-nav__icon"><i data-lucide="bell"></i></span>
            <span class="settings-nav__copy"><strong>Notifications</strong><span>Alert preferences</span></span>
          </button>
          <button class="settings-nav__btn" type="button" data-settings-nav="workspace">
            <span class="settings-nav__icon"><i data-lucide="layout"></i></span>
            <span class="settings-nav__copy"><strong>Workspace</strong><span>Layout & search</span></span>
          </button>
          <button class="settings-nav__btn" type="button" data-settings-nav="account">
            <span class="settings-nav__icon"><i data-lucide="shield"></i></span>
            <span class="settings-nav__copy"><strong>Account</strong><span>Session & security</span></span>
          </button>
          <div class="settings-nav__footer">
            <button class="settings-nav__btn" type="button" data-open-search>
              <span class="settings-nav__icon"><i data-lucide="search"></i></span>
              <span class="settings-nav__copy"><strong>Quick search</strong><span>Ctrl + K</span></span>
            </button>
          </div>
        </nav>

        <div class="settings-panels">
          <section class="settings-panel is-active" data-settings-panel="profile">
            <div class="settings-panel__intro">
              <div>
                <h2>Profile</h2>
                <p>Signed-in identity and workspace access for this session.</p>
              </div>
            </div>
            <div class="settings-section">
              <div class="settings-profile">
                <div class="settings-profile__avatar-wrap">
                  <c:choose>
                    <c:when test="${session_role == 'ADMIN'}">
                      <img src="${pageContext.request.contextPath}/images/admin_profile_pic.png" alt="">
                    </c:when>
                    <c:otherwise>
                      <div class="person-avatar">${fn:toUpperCase(fn:substring(session_employee.name, 0, 1))}</div>
                    </c:otherwise>
                  </c:choose>
                  <span class="settings-profile__status" title="Active"></span>
                </div>
                <div class="settings-profile__meta">
                  <h2>
                    <c:choose>
                      <c:when test="${session_role == 'ADMIN'}">Admin</c:when>
                      <c:otherwise>${session_employee.name}</c:otherwise>
                    </c:choose>
                  </h2>
                  <p>
                    <c:choose>
                      <c:when test="${session_role == 'ADMIN'}">admin@gmail.com</c:when>
                      <c:otherwise>${session_employee.email}</c:otherwise>
                    </c:choose>
                  </p>
                  <div class="settings-profile__badges">
                    <span class="badge badge-info">${session_role}</span>
                    <span class="badge badge-success">Active</span>
                  </div>
                </div>
              </div>

              <div class="settings-stats">
                <div class="settings-stat">
                  <strong>Role</strong>
                  <span>${session_role}</span>
                </div>
                <div class="settings-stat">
                  <strong>Access</strong>
                  <span>
                    <c:choose>
                      <c:when test="${session_role == 'ADMIN'}">Full workspace</c:when>
                      <c:otherwise>CRM modules</c:otherwise>
                    </c:choose>
                  </span>
                </div>
                <div class="settings-stat">
                  <strong>Contact</strong>
                  <span>
                    <c:choose>
                      <c:when test="${session_role == 'ADMIN'}">Admin desk</c:when>
                      <c:otherwise>${session_employee.phoneno}</c:otherwise>
                    </c:choose>
                  </span>
                </div>
              </div>

              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="id-card"></i></div>
                  <div class="settings-row__copy">
                    <h3>Account overview</h3>
                    <p>
                      <c:choose>
                        <c:when test="${session_role == 'ADMIN'}">Administrator account with full management access.</c:when>
                        <c:otherwise>Employee account used for enquiries, follow-ups, and sales.</c:otherwise>
                      </c:choose>
                    </p>
                  </div>
                </div>
                <c:choose>
                  <c:when test="${session_role == 'ADMIN'}">
                    <a class="btn btn-secondary btn-sm" href="${pageContext.request.contextPath}/profileAdmin">Open dashboard</a>
                  </c:when>
                  <c:otherwise>
                    <a class="btn btn-secondary btn-sm" href="${pageContext.request.contextPath}/profileEmployee">View profile</a>
                  </c:otherwise>
                </c:choose>
              </div>
            </div>
          </section>

          <section class="settings-panel" data-settings-panel="appearance">
            <div class="settings-panel__intro">
              <div>
                <h2>Appearance</h2>
                <p>Theme and motion preferences for a comfortable workspace.</p>
              </div>
              <span class="badge badge-neutral">Motion: <span data-settings-motion-label>Standard</span></span>
            </div>
            <div class="settings-section">
              <div class="settings-section__header">
                <h2><i data-lucide="sun-moon"></i> Theme</h2>
                <p>Preview updates instantly across Premium CRM.</p>
              </div>
              <div class="settings-row" style="display:block">
                <div class="theme-picker" role="group" aria-label="Theme">
                  <button class="theme-option" type="button" data-theme-choice="light">
                    <div class="theme-option__swatch theme-option__swatch--light"><span></span></div>
                    <div class="theme-option__label">
                      Light
                      <span class="theme-option__check"><i data-lucide="check"></i></span>
                    </div>
                  </button>
                  <button class="theme-option" type="button" data-theme-choice="dark">
                    <div class="theme-option__swatch theme-option__swatch--dark"><span></span></div>
                    <div class="theme-option__label">
                      Dark
                      <span class="theme-option__check"><i data-lucide="check"></i></span>
                    </div>
                  </button>
                  <button class="theme-option" type="button" data-theme-choice="system">
                    <div class="theme-option__swatch theme-option__swatch--system"><span></span></div>
                    <div class="theme-option__label">
                      System
                      <span class="theme-option__check"><i data-lucide="check"></i></span>
                    </div>
                  </button>
                </div>
              </div>
            </div>

            <div class="settings-section">
              <div class="settings-section__header">
                <h2><i data-lucide="sparkles"></i> Motion</h2>
                <p>Control animation intensity for a calmer interface.</p>
              </div>
              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="move"></i></div>
                  <div class="settings-row__copy">
                    <h3>Reduce motion</h3>
                    <p>Minimize transitions and hover movement effects.</p>
                  </div>
                </div>
                <div class="settings-row__control">
                  <span class="settings-row__state" data-toggle-state>Off</span>
                  <label class="toggle">
                    <input type="checkbox" id="reduceMotion">
                    <span class="toggle__track"></span>
                  </label>
                </div>
              </div>
            </div>
          </section>

          <section class="settings-panel" data-settings-panel="notifications">
            <div class="settings-panel__intro">
              <div>
                <h2>Notifications</h2>
                <p>Choose which CRM events appear in your alert tray.</p>
              </div>
            </div>
            <div class="settings-section">
              <div class="settings-section__header">
                <h2><i data-lucide="bell-ring"></i> Alerts</h2>
                <p>These preferences are stored on this device only.</p>
              </div>
              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="message-square"></i></div>
                  <div class="settings-row__copy">
                    <h3>New enquiries</h3>
                    <p>Get notified when a lead or enquiry is submitted.</p>
                  </div>
                </div>
                <div class="settings-row__control">
                  <span class="settings-row__state" data-toggle-state>Off</span>
                  <label class="toggle">
                    <input type="checkbox" id="notifyEnquiry">
                    <span class="toggle__track"></span>
                  </label>
                </div>
              </div>
              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="calendar-clock"></i></div>
                  <div class="settings-row__copy">
                    <h3>Follow-up reminders</h3>
                    <p>Reminders for follow-ups scheduled for today.</p>
                  </div>
                </div>
                <div class="settings-row__control">
                  <span class="settings-row__state" data-toggle-state>Off</span>
                  <label class="toggle">
                    <input type="checkbox" id="notifyFollowup">
                    <span class="toggle__track"></span>
                  </label>
                </div>
              </div>
              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="shopping-cart"></i></div>
                  <div class="settings-row__copy">
                    <h3>Course sales</h3>
                    <p>Alerts when a course sale is completed.</p>
                  </div>
                </div>
                <div class="settings-row__control">
                  <span class="settings-row__state" data-toggle-state>Off</span>
                  <label class="toggle">
                    <input type="checkbox" id="notifySale">
                    <span class="toggle__track"></span>
                  </label>
                </div>
              </div>
            </div>
          </section>

          <section class="settings-panel" data-settings-panel="workspace">
            <div class="settings-panel__intro">
              <div>
                <h2>Workspace</h2>
                <p>Layout shortcuts that keep daily CRM work faster.</p>
              </div>
            </div>
            <div class="settings-section">
              <div class="settings-section__header">
                <h2><i data-lucide="panels-top-left"></i> Layout</h2>
                <p>Tune the desktop shell to match how you work.</p>
              </div>
              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="panel-left"></i></div>
                  <div class="settings-row__copy">
                    <h3>Compact sidebar</h3>
                    <p>Collapse the navigation rail by default on large screens.</p>
                  </div>
                </div>
                <div class="settings-row__control">
                  <span class="settings-row__state" data-toggle-state>Off</span>
                  <label class="toggle">
                    <input type="checkbox" id="compactSidebar">
                    <span class="toggle__track"></span>
                  </label>
                </div>
              </div>
              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="search"></i></div>
                  <div class="settings-row__copy">
                    <h3>Quick search</h3>
                    <p>Jump anywhere with <kbd class="settings-kbd">Ctrl</kbd> + <kbd class="settings-kbd">K</kbd></p>
                  </div>
                </div>
                <button class="btn btn-secondary btn-sm" type="button" data-open-search>Open search</button>
              </div>
            </div>
          </section>

          <section class="settings-panel" data-settings-panel="account">
            <div class="settings-panel__intro">
              <div>
                <h2>Account</h2>
                <p>Session details and secure sign-out for this browser.</p>
              </div>
            </div>
            <div class="settings-section">
              <div class="settings-section__header">
                <h2><i data-lucide="shield-check"></i> Session</h2>
                <p>Signed-in session details for this browser.</p>
              </div>
              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="badge-check"></i></div>
                  <div class="settings-row__copy">
                    <h3>Role</h3>
                    <p>You are signed in as <strong>${session_role}</strong>.</p>
                  </div>
                </div>
                <span class="badge badge-neutral">${session_role}</span>
              </div>
              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="lock"></i></div>
                  <div class="settings-row__copy">
                    <h3>Security</h3>
                    <p>Passwords are hashed. Sign out on shared devices when finished.</p>
                  </div>
                </div>
              </div>
              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="hard-drive"></i></div>
                  <div class="settings-row__copy">
                    <h3>Local preferences</h3>
                    <p>Theme and toggles are stored in this browser only.</p>
                  </div>
                </div>
                <button class="btn btn-secondary btn-sm" type="button" data-settings-reset>Restore defaults</button>
              </div>
            </div>

            <div class="settings-section settings-danger">
              <div class="settings-section__header">
                <h2><i data-lucide="log-out"></i> Sign out</h2>
                <p>End your current session and return to the login screen.</p>
              </div>
              <div class="settings-row">
                <div class="settings-row__leading">
                  <div class="settings-row__icon"><i data-lucide="door-open"></i></div>
                  <div class="settings-row__copy">
                    <h3>Log out of Premium CRM</h3>
                    <p>You can sign back in anytime with your credentials.</p>
                  </div>
                </div>
                <button class="btn btn-danger btn-sm" type="button" data-modal-open="logoutModal">
                  <i data-lucide="log-out" style="width:14px;height:14px"></i> Logout
                </button>
              </div>
            </div>
          </section>
        </div>
      </div>
    </main>
  </div>
</div>
<jsp:include page="layout/scripts.jsp"/>
</body>
</html>
