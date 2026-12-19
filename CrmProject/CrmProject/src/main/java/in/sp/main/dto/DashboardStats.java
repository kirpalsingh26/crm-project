package in.sp.main.dto;

public class DashboardStats {

	private long totalEmployees;
	private long totalEnquiries;
	private long followupsToday;
	private long totalProducts;
	private long totalSales;
	private long convertedLeads;
	private int conversionRate;

	public long getTotalEmployees() {
		return totalEmployees;
	}

	public void setTotalEmployees(long totalEmployees) {
		this.totalEmployees = totalEmployees;
	}

	public long getTotalEnquiries() {
		return totalEnquiries;
	}

	public void setTotalEnquiries(long totalEnquiries) {
		this.totalEnquiries = totalEnquiries;
	}

	public long getFollowupsToday() {
		return followupsToday;
	}

	public void setFollowupsToday(long followupsToday) {
		this.followupsToday = followupsToday;
	}

	public long getTotalProducts() {
		return totalProducts;
	}

	public void setTotalProducts(long totalProducts) {
		this.totalProducts = totalProducts;
	}

	public long getTotalSales() {
		return totalSales;
	}

	public void setTotalSales(long totalSales) {
		this.totalSales = totalSales;
	}

	public long getConvertedLeads() {
		return convertedLeads;
	}

	public void setConvertedLeads(long convertedLeads) {
		this.convertedLeads = convertedLeads;
	}

	public int getConversionRate() {
		return conversionRate;
	}

	public void setConversionRate(int conversionRate) {
		this.conversionRate = conversionRate;
	}
}
