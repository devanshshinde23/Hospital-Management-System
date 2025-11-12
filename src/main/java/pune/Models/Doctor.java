package pune.Models;

public class Doctor {

	private String name;
	private String email;
	private String specialization;
	private String phone;
	private String license ;
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getSpecialization() {
		return specialization;
	}
	public void setSpecialization(String specialization) {
		this.specialization = specialization;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getLicense() {
		return license;
	}
	public void setLicense(String license) {
		this.license = license;
	}
	@Override
	public String toString() {
		return "Doctor [name=" + name + ", email=" + email + ", specialization=" + specialization + ", phone=" + phone
				+ ", License=" + license + "]";
	}
	
	
}
