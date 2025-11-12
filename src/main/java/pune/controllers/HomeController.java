package pune.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jdk.javadoc.internal.doclets.toolkit.util.DocFinder;
import pune.Models.Doctor;
import pune.Models.Patient;
import test.Dao.PatientDao;

@Controller
public class HomeController {
	
	@Autowired
	PatientDao pd;

	@RequestMapping("/Add")
	public void add() {
		int a =10, b=20,c;
		c=a+b;
		System.out.println("Addition is "+c);
	}
	
	@RequestMapping("/show")
	public void show() {
		
		System.out.println("Hello Welcome to MVC ");
	}
	@RequestMapping("/ab")
	public String one() {
		return "register";
		
	}
	
	@RequestMapping("/appointmentForm")
	public String xyz(@ModelAttribute Patient p1) {
		System.out.println(" Appointment form submitted successfully ");
		pd.register(p1);
		
		
		return "success";
	}
	
	@RequestMapping("/patientApp")
	public String patientApp(Model m) {
		
		List<Doctor> dp =pd.getDoctorData();
		m.addAttribute("temp", dp);
		return "patientApp";
	}
	@RequestMapping("/doctorReg")
	public String doctorReg() {
		
		
		return "doctorReg";
	}
	
	// Save doctor info // Saves the information of the doctor 
	
	@RequestMapping("/saveDoctorInfo")
	public String saveDoctorInfo(@ModelAttribute Doctor d1) {
		
		pd.DoctorReg(d1);
		
		return null;
	}

	//DoctorLogin
	
	@RequestMapping("/DoctorLogin")
	public String DoctorLogin() {
		
		return "DoctorLogin";
	}
	
	// CheckDoctorCredintial
	@RequestMapping("/CheckdoctorCredentials")
	public String CheckdoctorCredentials(Doctor d1,@RequestParam("password") String pass) {
		
		List<Doctor> l1=pd.checkdoctordetails(d1.getName());
		if(l1.isEmpty()) {
			return "redirect:/DoctorLogin";
		}
		return "redirect:/DoctorDash";
	}
	
	@RequestMapping("/DoctorDash")
	public String DoctorDash() {
		
		return "DoctorDash";
	}
	
	@RequestMapping("/ViewPatient")
	public String ViewPatient() {
		
		return "ViewPatient";
	}
}
