package in.sp.main.service;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import in.sp.main.entity.Employee;
import in.sp.main.repository.EmpRepository;

@Service
public class EmpServiceImpl implements EmpService
{
	private static final Logger log = LoggerFactory.getLogger(EmpServiceImpl.class);

	@Autowired
	EmpRepository empRepository;
	
	@Override
	public boolean addEmployeeService(Employee emp) 
	{
		try
		{
			empRepository.save(emp);
			return true;
		}
		catch(Exception e)
		{
			log.error("Failed to add employee", e);
			return false;
		}
	}
	
	@Override
	public List<Employee> getAllEmployeesService()
	{
		return empRepository.findAll();
	}
	
	@Override
	public Employee authenticate(String email)
	{
		return empRepository.findByEmail(email);
	}
	
	@Override
	public boolean deleteEmployeeService(String email)
	{
		try
		{
			empRepository.deleteByEmail(email);
			return true;
		}
		catch(Exception e)
		{
			log.error("Failed to delete employee {}", email, e);
			return false;
		}
	}
	
	@Override
	public boolean updateEmployeeService(Employee emp)
	{
		try
		{
			Employee existingEmp = empRepository.findByEmail(emp.getEmail());
			if(existingEmp != null)
			{
				existingEmp.setName(emp.getName());
				if (emp.getPassword() != null && !emp.getPassword().isBlank()) {
					existingEmp.setPassword(emp.getPassword());
				}
				existingEmp.setPhoneno(emp.getPhoneno());
				empRepository.save(existingEmp);
				return true;
			}
		}
		catch(Exception e)
		{
			log.error("Failed to update employee {}", emp.getEmail(), e);
		}
		return false;
	}
}
