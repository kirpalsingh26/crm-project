package in.sp.main.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import in.sp.main.dto.DashboardStats;
import in.sp.main.entity.Employee;
import in.sp.main.service.DashboardService;
import in.sp.main.service.EmpService;
import in.sp.main.util.PasswordUtil;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class MainController 
{
	@Autowired
	EmpService empService;

	@Autowired
	DashboardService dashboardService;
	
	@GetMapping("/")
	public String openIndexPage()
	{
		return "index";
	}
	@GetMapping("/home")
	public String openHomePage()
	{
		return "index";
	}
	
	@GetMapping("/login")
	public String openLoginPage(HttpSession session)
	{
		if (session.getAttribute("session_role") != null) {
			return "ADMIN".equals(session.getAttribute("session_role"))
					? "redirect:/profileAdmin"
					: "redirect:/homeEmployee";
		}
		return "login";
	}
	
	int PAGE_SIZE = 5;
	@GetMapping("/emplist")
	public String openEmpListPage(
				@RequestParam(name = "redirectAttr_success", required = false) String success,
				@RequestParam(name = "redirectAttr_error", required = false) String error,
				Model model,
				@RequestParam(defaultValue = "1") int page
			)
	{
		List<Employee> list_emp = empService.getAllEmployeesService();
		
		int TOTAL_PRODUCTS = list_emp.size();
		int TOTAL_PAGES = Math.max(1, (int) Math.ceil((double) TOTAL_PRODUCTS / PAGE_SIZE));
		
		
		int LIST_START_INDEX = (page - 1) * PAGE_SIZE;
		int LIST_END_INDEX = Math.min(LIST_START_INDEX + PAGE_SIZE, TOTAL_PRODUCTS);
		
		List<Employee> new_list_emp = TOTAL_PRODUCTS == 0
				? List.of()
				: list_emp.subList(LIST_START_INDEX, LIST_END_INDEX);
		
		model.addAttribute("model_list_emp", new_list_emp);
		model.addAttribute("model_total_pages", TOTAL_PAGES);
		model.addAttribute("model_current_page", page);
		
		model.addAttribute("model_success", success);
		model.addAttribute("model_error", error);
		
		return "employees-list";
	}
	
	@GetMapping("/profileAdmin")
	public String openAdminProfilePage(Model model)
	{
		DashboardStats stats = dashboardService.getStats();
		model.addAttribute("stats", stats);
		model.addAttribute("model_count_course_sale", dashboardService.getSalesByDate());
		model.addAttribute("model_sales_by_course", dashboardService.getSalesByCourse());
		model.addAttribute("model_enquiries_by_status", dashboardService.getEnquiriesByStatus());
		model.addAttribute("model_enquiries_by_course", dashboardService.getEnquiriesByCourse());
		return "profile-admin";
	}
	
	@PostMapping("/loginForm")
	public String loginForm(
								@RequestParam("email1") String myemail,
								@RequestParam("pass1") String mypass,
								Model model,
								HttpSession session
							)
	{
		if(myemail.equals("admin@gmail.com") && mypass.equals("admin123"))
		{
			session.setAttribute("session_role", "ADMIN");
			session.setAttribute("session_name", "Admin");
			session.removeAttribute("session_employee");
			return "redirect:/profileAdmin";
		}

		Employee emp = empService.authenticate(myemail);
		if(emp != null && PasswordUtil.matches(mypass, emp.getPassword()))
		{
			if (PasswordUtil.needsRehash(emp.getPassword())) {
				emp.setPassword(PasswordUtil.hash(mypass));
				empService.updateEmployeeService(emp);
			}
			session.setAttribute("session_employee", emp);
			session.setAttribute("session_role", "EMPLOYEE");
			session.setAttribute("session_name", emp.getName());
			return "redirect:/homeEmployee";
		}

		model.addAttribute("model_error", "Invalid email or password");
		return "login";
	}
	
	@GetMapping("/addEmployee")
	public String openAddEmpPage(Model model)
	{
		model.addAttribute("modelEmpAttr", new Employee());
		return "add-employee";
	}
	
	@PostMapping("/addEmpForm")
	public String registerEmployeeForm(
											@Valid @ModelAttribute("modelEmpAttr") Employee emp,
											BindingResult br,
											Model model
										)
	{
		if(!br.hasErrors())
		{
			emp.setPassword(PasswordUtil.hash(emp.getPassword()));
			boolean status = empService.addEmployeeService(emp);
			if(status)
			{
				model.addAttribute("model_success", "Employee added successfully");
			}
			else
			{
				model.addAttribute("model_error", "Employee not added due to some error");
			}
			
			emp.setName("");
			emp.setEmail("");
			emp.setPassword("");
			emp.setPhoneno("");
		}
		
		return "add-employee";
	}
	
	@GetMapping("/logout")
	public String logout(HttpSession session)
	{
		session.invalidate();
		return "redirect:/login";
	}
	
	@GetMapping("/deleteEmployee")
	public String deleteEmployee(@RequestParam("empEmail") String email, RedirectAttributes redirectAttributes)
	{
		boolean status = empService.deleteEmployeeService(email);
		if(status)
		{
			redirectAttributes.addAttribute("redirectAttr_success", "Employee deleted successfully");
		}
		else
		{
			redirectAttributes.addAttribute("redirectAttr_error", "Employee not deleted due to some error");
		}
		
		return "redirect:/emplist";
	}
	
	@GetMapping("/editEmployee")
	public String openEditEmpPage(@RequestParam("empEmail") String email, Model model)
	{
		Employee emp = empService.authenticate(email);
		Employee formEmp = emp != null ? emp : new Employee();
		formEmp.setPassword("");
		model.addAttribute("modelEmpAttr", formEmp);
		model.addAttribute("model_emp", emp);
		
		return "edit-employee";
	}
	
	@PostMapping("/updateEmpForm")
	public String updateEmployeeForm(
											@Valid @ModelAttribute("modelEmpAttr") Employee emp,
											BindingResult br,
											Model model
										)
	{
		if(!br.hasErrors())
		{
			if (emp.getPassword() != null && !emp.getPassword().isBlank()) {
				emp.setPassword(PasswordUtil.hash(emp.getPassword()));
			}
			boolean status = empService.updateEmployeeService(emp);
			if(status)
			{
				model.addAttribute("model_success", "Employee updated successfully");
			}
			else
			{
				model.addAttribute("model_error", "Employee not updated due to some error");
			}
		}
		
		return "edit-employee";
	}
	
	@GetMapping("/profileEmployee")
	public String openEmpProfile(HttpSession session, Model model)
	{
		model.addAttribute("employee", session.getAttribute("session_employee"));
		return "profile-employee";
	}
	
	@GetMapping("/homeEmployee")
	public String openEmpHome(Model model)
	{
		DashboardStats stats = dashboardService.getStats();
		model.addAttribute("stats", stats);
		model.addAttribute("model_count_course_sale", dashboardService.getSalesByDate());
		return "home-employee";
	}

	@GetMapping("/settings")
	public String openSettingsPage()
	{
		return "settings";
	}
}
