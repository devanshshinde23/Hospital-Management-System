package pune.controllers;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;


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
	public String CheckdoctorCredentials(HttpSession s1,Doctor d1,@RequestParam("password") String pass) {
		
		List<Doctor> l1=pd.checkdoctordetails(d1.getName());
		if(l1.isEmpty()) {
			return "redirect:/DoctorLogin";
		}
		
		s1.setAttribute("temp",d1.getName());
		return "redirect:/DoctorDash";
	}
	
	@RequestMapping("/DoctorDash")
	public String DoctorDash(HttpSession s1,Model m) {
		
		String x=(String)s1.getAttribute("temp");
		if(x!=null) {				// It checks session has data or not if session has data then Doctor has been login .
		m.addAttribute("kk",x);
		return "DoctorDash";
		}
		else {			// IF SESSION DOSENT HAVE DATA IT WILL REDIRECT TO LOGIN PAGE 
			return "redirect:/DoctorLogin";
		}
	}
	
	@RequestMapping("/ViewPatient")
	public String ViewPatient(HttpSession s1,Model m ) {
		
		String x=(String)s1.getAttribute("temp");
		List<Patient> l1 =pd.display(x); // X is doctor name which is come form session 
		
		m.addAttribute("kk",l1);
		return "ViewPatient";
	}
	
	@RequestMapping("/Logout")
	public String Logout(HttpSession s1) {
		
		s1.invalidate();   // These method is used for clear the session data
		
		return"redirect:/DoctorLogin";
	}
	
	@RequestMapping("/DelPatient/{name}")
	public String Delpatient(@PathVariable String name) {
		
		pd.delPatient(name);
		
		return"redirect:/ViewPatient";
	}
	
	@RequestMapping("/EditPatient/{name}")
	public String EditPatient(@PathVariable String name ,Model m ) {
		List<Patient> l1=pd.editPatient(name);
		m.addAttribute("ee",l1);
		return "EditPatient";
		
	}
}
