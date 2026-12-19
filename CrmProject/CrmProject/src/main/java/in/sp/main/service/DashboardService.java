package in.sp.main.service;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import in.sp.main.dto.DashboardStats;
import in.sp.main.repository.CustEnquiryRepository;
import in.sp.main.repository.CustFollowupRepository;
import in.sp.main.repository.EmpRepository;
import in.sp.main.repository.ProductRepository;
import in.sp.main.repository.SaleCourseRepository;

@Service
public class DashboardService {

	@Autowired
	private EmpRepository empRepository;

	@Autowired
	private CustEnquiryRepository custEnquiryRepository;

	@Autowired
	private CustFollowupRepository custFollowupRepository;

	@Autowired
	private ProductRepository productRepository;

	@Autowired
	private SaleCourseRepository saleCourseRepository;

	public DashboardStats getStats() {
		DashboardStats stats = new DashboardStats();
		stats.setTotalEmployees(empRepository.count());
		long enquiries = custEnquiryRepository.count();
		stats.setTotalEnquiries(enquiries);
		stats.setTotalProducts(productRepository.count());
		stats.setTotalSales(saleCourseRepository.count());

		String today = LocalDate.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
		stats.setFollowupsToday(custFollowupRepository.findByFollowupdate(today).size());

		long converted = custEnquiryRepository.findAll().stream()
				.filter(e -> isConvertedStatus(e.getStatus()))
				.count();
		stats.setConvertedLeads(converted);
		stats.setConversionRate(enquiries == 0 ? 0 : (int) Math.round((converted * 100.0) / enquiries));

		return stats;
	}

	public List<Object[]> getSalesByDate() {
		DateTimeFormatter fmt = DateTimeFormatter.ofPattern("dd/MM/yyyy");
		List<Object[]> rows = saleCourseRepository.countByPurchasedDate();
		rows.sort((a, b) -> {
			try {
				LocalDate d1 = LocalDate.parse(String.valueOf(a[0]), fmt);
				LocalDate d2 = LocalDate.parse(String.valueOf(b[0]), fmt);
				return d1.compareTo(d2);
			} catch (Exception ex) {
				return String.valueOf(a[0]).compareTo(String.valueOf(b[0]));
			}
		});
		return rows;
	}

	public List<Object[]> getSalesByCourse() {
		return saleCourseRepository.countByCourseName();
	}

	public List<Object[]> getEnquiriesByStatus() {
		List<Object[]> mapped = new ArrayList<>();
		for (Object[] row : custEnquiryRepository.countByStatus()) {
			mapped.add(new Object[] { mapStatusLabel(row[0] == null ? null : String.valueOf(row[0])), row[1] });
		}
		return mapped;
	}

	public List<Object[]> getEnquiriesByCourse() {
		List<Object[]> mapped = new ArrayList<>();
		for (Object[] row : custEnquiryRepository.countByInterestedCourse()) {
			String course = row[0] == null || String.valueOf(row[0]).isBlank() ? "General" : String.valueOf(row[0]);
			mapped.add(new Object[] { course, row[1] });
		}
		return mapped;
	}

	public static String mapStatusLabel(String status) {
		if (status == null || status.isBlank()) {
			return "Unknown";
		}
		return switch (status.trim()) {
			case "1" -> "New / Open";
			case "2" -> "Interested - Closed";
			case "3" -> "Not Interested - Closed";
			case "4" -> "Purchased - Closed";
			default -> status;
		};
	}

	public static boolean isConvertedStatus(String status) {
		if (status == null || status.isBlank()) {
			return false;
		}
		String normalized = status.trim().toLowerCase();
		return normalized.equals("2")
				|| normalized.equals("3")
				|| normalized.equals("4")
				|| normalized.contains("closed")
				|| normalized.contains("purchased");
	}
}
