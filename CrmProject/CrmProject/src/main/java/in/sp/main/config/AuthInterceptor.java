package in.sp.main.config;

import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Component
public class AuthInterceptor implements HandlerInterceptor {

	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
			throws Exception {
		HttpSession session = request.getSession(false);
		boolean authenticated = session != null && session.getAttribute("session_role") != null;

		if (!authenticated) {
			response.sendRedirect(request.getContextPath() + "/login");
			return false;
		}

		String role = String.valueOf(session.getAttribute("session_role"));
		String path = request.getRequestURI().substring(request.getContextPath().length());

		if (isAdminOnly(path) && !"ADMIN".equals(role)) {
			response.sendRedirect(request.getContextPath() + "/homeEmployee");
			return false;
		}

		return true;
	}

	private boolean isAdminOnly(String path) {
		return path.startsWith("/emplist")
				|| path.startsWith("/addEmployee")
				|| path.startsWith("/addEmpForm")
				|| path.startsWith("/deleteEmployee")
				|| path.startsWith("/editEmployee")
				|| path.startsWith("/updateEmpForm")
				|| path.startsWith("/profileAdmin")
				|| path.startsWith("/addProducts")
				|| path.startsWith("/addCourseForm");
	}
}
