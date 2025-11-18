package test.Dao;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;

import pune.Models.Doctor;
import pune.Models.Patient;
import pune.FetchAll.*;

public class PatientDao {

	JdbcTemplate t1;


	public void setT1(JdbcTemplate t1) {
		this.t1 = t1;
	}


	public void register(Patient p1) {
		
		  t1.update("insert into patient (name, email, phone,doctor , department, date)values('"+p1.getName()+"','"+p1.getEmail()+"','"+p1.getPhone()+"','"+p1.getDoctor()+"','"+p1.getDepartment()+"','"+p1.getDate()+"')");
	}


	public void DoctorReg(Doctor d1) {
		 
		t1.update("insert into Doctor (name , email , specialization , phone , license) values('"+d1.getName()+"','"+d1.getEmail()+"','"+d1.getSpecialization()+"', '"+d1.getPhone()+"', '"+d1.getLicense()+"')");
	}
	
	public List<Doctor> getDoctorData() {
		List<Doctor> l1= t1.query("select * from Doctor ", new fetchDoctorInfo());
		
		return l1;
	}


	public List<Doctor> checkdoctordetails(String name) {
		
		List<Doctor> l1= t1.query("select * from doctor where name='"+name+"'" , new FetchDoctorEmail() );
		return l1;
	} 
	
	
	public List<Patient> display(String x ) {
		List<Patient> p1=t1.query("select * from patient where doctor ='"+x+"'", new fetchPatient());
		
		return p1;

	}


	public void delPatient(String name) {
		t1.update("delete from Patient where name='"+name+"'");
		
	}


	public List<Patient> editPatient(String name) {
		List<Patient> l1= t1.query("select * from Patient where name='"+name+"'", new FetchRecord());
		return l1;
		
	}

	
	
	
	

}
