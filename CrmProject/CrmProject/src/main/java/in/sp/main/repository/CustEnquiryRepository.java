package in.sp.main.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import in.sp.main.entity.CustEnquiry;
import java.util.List;


public interface CustEnquiryRepository extends JpaRepository<CustEnquiry, Integer>
{
	boolean existsByPhoneno(String phoneno);
	List<CustEnquiry> findAllByPhoneno(String phoneno);

	@Query("SELECT status, COUNT(id) FROM CustEnquiry GROUP BY status")
	List<Object[]> countByStatus();

	@Query("SELECT interestedcourse, COUNT(id) FROM CustEnquiry GROUP BY interestedcourse ORDER BY COUNT(id) DESC")
	List<Object[]> countByInterestedCourse();
}
