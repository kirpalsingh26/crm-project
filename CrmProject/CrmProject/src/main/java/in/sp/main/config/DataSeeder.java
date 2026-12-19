package in.sp.main.config;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import in.sp.main.entity.CustEnquiry;
import in.sp.main.entity.CustFollowup;
import in.sp.main.entity.Employee;
import in.sp.main.entity.Product;
import in.sp.main.entity.SaleCourse;
import in.sp.main.repository.CustEnquiryRepository;
import in.sp.main.repository.CustFollowupRepository;
import in.sp.main.repository.EmpRepository;
import in.sp.main.repository.ProductRepository;
import in.sp.main.repository.SaleCourseRepository;
import in.sp.main.util.PasswordUtil;

@Component
public class DataSeeder implements CommandLineRunner {

	private static final Logger log = LoggerFactory.getLogger(DataSeeder.class);

	private final EmpRepository empRepository;
	private final ProductRepository productRepository;
	private final CustEnquiryRepository custEnquiryRepository;
	private final CustFollowupRepository custFollowupRepository;
	private final SaleCourseRepository saleCourseRepository;

	public DataSeeder(
			EmpRepository empRepository,
			ProductRepository productRepository,
			CustEnquiryRepository custEnquiryRepository,
			CustFollowupRepository custFollowupRepository,
			SaleCourseRepository saleCourseRepository) {
		this.empRepository = empRepository;
		this.productRepository = productRepository;
		this.custEnquiryRepository = custEnquiryRepository;
		this.custFollowupRepository = custFollowupRepository;
		this.saleCourseRepository = saleCourseRepository;
	}

	@Override
	public void run(String... args) {
		seedEmployees();
		seedProducts();
		seedEnquiriesAndFollowups();
		seedSales();
		log.info("Sample data ready. Admin: admin@gmail.com/admin123 | Employee: riya@crm.com/emp123");
	}

	private void seedEmployees() {
		upsertEmployee("Riya Sharma", "riya@crm.com", "emp123", "9876543210");
		upsertEmployee("Aman Verma", "aman@crm.com", "emp123", "9876543211");
		upsertEmployee("Neha Kapoor", "neha@crm.com", "emp123", "9876543212");
	}

	private void upsertEmployee(String name, String email, String rawPassword, String phone) {
		Employee existing = empRepository.findByEmail(email);
		if (existing != null) {
			existing.setName(name);
			existing.setPhoneno(phone);
			if (PasswordUtil.needsRehash(existing.getPassword())
					|| !PasswordUtil.matches(rawPassword, existing.getPassword())) {
				existing.setPassword(PasswordUtil.hash(rawPassword));
			}
			empRepository.save(existing);
			return;
		}

		Employee emp = new Employee();
		emp.setName(name);
		emp.setEmail(email);
		emp.setPassword(PasswordUtil.hash(rawPassword));
		emp.setPhoneno(phone);
		empRepository.save(emp);
	}

	private void seedProducts() {
		upsertProduct(
				"Core Java",
				"OOPs, Collections, Multithreading, JDBC",
				"4999",
				"2999",
				"12 months",
				"/uploads/core_java_by_deepak_smart_programming.jpg",
				"Deepak Sir",
				"Java trainer with 10+ years experience",
				"/uploads/deepak%20sir.jpg",
				"Includes practice assignments");
		upsertProduct(
				"Advance Java",
				"Servlets, JSP, JDBC advanced, Maven",
				"6999",
				"4499",
				"12 months",
				"/uploads/advance_java_by_deepak_smart_programming.jpg",
				"Deepak Sir",
				"Enterprise Java specialist",
				"/uploads/deepak%20sir.jpg",
				"Project-based learning");
		upsertProduct(
				"Spring Boot",
				"Spring MVC, Spring Boot, JPA, REST APIs",
				"9999",
				"6999",
				"18 months",
				"/uploads/spring_and_springboot_course_by_deepak_smart_programming.jpg",
				"Deepak Sir",
				"Spring framework expert",
				"/uploads/deepak%20sir.jpg",
				"Includes CRM mini project");
	}

	private void upsertProduct(
			String name,
			String syllabus,
			String original,
			String discounted,
			String validity,
			String courseImg,
			String trainer,
			String trainerDetails,
			String trainerImg,
			String other) {
		Product existing = productRepository.findByCoursename(name);
		if (existing != null) {
			return;
		}
		Product p = new Product();
		p.setCoursename(name);
		p.setSyllabus(syllabus);
		p.setOriginalprice(original);
		p.setDiscountedprice(discounted);
		p.setCoursevalidity(validity);
		p.setCourseImagePath(courseImg);
		p.setTrainersname(trainer);
		p.setTrainersdetails(trainerDetails);
		p.setTrainersImagePath(trainerImg);
		p.setOtherdetails(other);
		productRepository.save(p);
	}

	private void seedEnquiriesAndFollowups() {
		if (custEnquiryRepository.count() > 0) {
			return;
		}

		String today = LocalDate.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
		String todayDisplay = LocalDate.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
		String tomorrow = LocalDate.now().plusDays(1).format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));

		saveEnquiry("Rohit Mehta", "9123456780", "Core Java", "Asked about batch timing", "Call", "New / Open",
				"Company to Customer", todayDisplay, "10:15:00", "riya@crm.com");
		saveEnquiry("Sneha Patel", "9123456781", "Spring Boot", "Interested in weekend batch", "Website", "Interested - Closed",
				"Customer to Company", todayDisplay, "11:40:00", "aman@crm.com");
		saveEnquiry("Vikas Singh", "9123456782", "Advance Java", "Requested demo class", "Social Networking", "New / Open",
				"Company to Customer", todayDisplay, "14:05:00", "neha@crm.com");
		saveEnquiry("Pooja Nair", "9123456783", "Spring Boot", "Purchased after counseling", "Call", "Purchased - Closed",
				"Company to Customer", todayDisplay, "16:20:00", "riya@crm.com");

		saveFollowup("9123456780", today);
		saveFollowup("9123456782", today);
		saveFollowup("9123456781", tomorrow);
	}

	private void saveEnquiry(
			String name,
			String phone,
			String course,
			String discussion,
			String type,
			String status,
			String callTo,
			String date,
			String time,
			String empEmail) {
		CustEnquiry e = new CustEnquiry();
		e.setName(name);
		e.setPhoneno(phone);
		e.setInterestedcourse(course);
		e.setDiscussion(discussion);
		e.setEnquirytype(type);
		e.setStatus(status);
		e.setCallto(callTo);
		e.setEnquirydate(date);
		e.setEnquirytime(time);
		e.setEmpemail(empEmail);
		custEnquiryRepository.save(e);
	}

	private void saveFollowup(String phone, String date) {
		CustFollowup f = new CustFollowup();
		f.setPhoneno(phone);
		f.setFollowupdate(date);
		custFollowupRepository.save(f);
	}

	private void seedSales() {
		// Keep chart interesting: ensure at least 18 sales across many dates.
		if (saleCourseRepository.count() >= 18) {
			return;
		}

		DateTimeFormatter fmt = DateTimeFormatter.ofPattern("dd/MM/yyyy");
		LocalDate today = LocalDate.now();

		// Original baseline sales (only if DB is empty)
		if (saleCourseRepository.count() == 0) {
			saveSale("9123456783", "Spring Boot", "riya@crm.com", today.minusDays(2).format(fmt), "12:00:00");
			saveSale("9123456781", "Core Java", "aman@crm.com", today.minusDays(1).format(fmt), "15:30:00");
			saveSale("9123456780", "Advance Java", "neha@crm.com", today.format(fmt), "17:10:00");
		}

		// 15 additional sales on different dates (uneven counts = varied Sales Overview chart)
		Object[][] extraSales = {
				{ "9800000001", "Core Java", "riya@crm.com", 14, "09:10:00" },
				{ "9800000002", "Spring Boot", "aman@crm.com", 12, "10:20:00" },
				{ "9800000003", "Advance Java", "neha@crm.com", 12, "11:05:00" },
				{ "9800000004", "Core Java", "riya@crm.com", 10, "12:40:00" },
				{ "9800000005", "Spring Boot", "aman@crm.com", 9, "13:15:00" },
				{ "9800000006", "Advance Java", "neha@crm.com", 9, "14:00:00" },
				{ "9800000007", "Core Java", "riya@crm.com", 9, "15:45:00" },
				{ "9800000008", "Spring Boot", "aman@crm.com", 7, "16:10:00" },
				{ "9800000009", "Advance Java", "neha@crm.com", 7, "17:25:00" },
				{ "9800000010", "Core Java", "riya@crm.com", 5, "09:50:00" },
				{ "9800000011", "Spring Boot", "aman@crm.com", 4, "11:30:00" },
				{ "9800000012", "Advance Java", "neha@crm.com", 4, "13:55:00" },
				{ "9800000013", "Core Java", "riya@crm.com", 3, "10:05:00" },
				{ "9800000014", "Spring Boot", "aman@crm.com", 1, "18:20:00" },
				{ "9800000015", "Advance Java", "neha@crm.com", 0, "19:00:00" }
		};

		var existingSales = saleCourseRepository.findAll();
		for (Object[] row : extraSales) {
			String phone = (String) row[0];
			String course = (String) row[1];
			String emp = (String) row[2];
			int daysAgo = (Integer) row[3];
			String time = (String) row[4];
			String date = today.minusDays(daysAgo).format(fmt);

			boolean exists = existingSales.stream()
					.anyMatch(s -> phone.equals(s.getCustphoneno()) && date.equals(s.getDate()));
			if (!exists) {
				saveSale(phone, course, emp, date, time);
			}
		}

		log.info("Sales overview sample expanded to {} records across multiple dates",
				saleCourseRepository.count());
	}

	private void saveSale(String phone, String course, String empEmail, String date, String time) {
		SaleCourse sale = new SaleCourse();
		sale.setCustphoneno(phone);
		sale.setCoursename(course);
		sale.setEmpemailid(empEmail);
		sale.setDate(date);
		sale.setTime(time);
		saleCourseRepository.save(sale);
	}
}
