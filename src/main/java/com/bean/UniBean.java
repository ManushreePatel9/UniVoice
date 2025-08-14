package com.bean;

import org.hibernate.validator.constraints.Length;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;

public class UniBean {
	
	@NotBlank(message = "Enter Enrollment")
	@Pattern(regexp = "[0-9]+", message = "Only numerics allowed")
	String enrollment;
	
	@NotBlank(message = "Enter First Name")
	@Pattern(regexp = "[a-zA-Z]+", message = "Only letters allowed")
	String firstname;
	
	@NotBlank(message = "Enter Last Name")
	@Pattern(regexp = "[a-zA-Z]+", message = "Only letters allowed")
	String lastname;
	
	@NotBlank(message = "Enter Email")
	@Pattern(regexp = "[a-zA-Z0-9]+@[a-z]+\\.[a-z]+", message = "Enter Valid Email")
	String email;
	
	@Length(min=2,max=5,message="Enter Password min 2 and max 5")
	String password;
	String role;
	
	int userid;
	String created_at;
	
	

	public String getCreated_at() {
		return created_at;
	}

	public void setCreated_at(String created_at) {
		this.created_at = created_at;
	}

	public int getUserid() {
		return userid;
	}

	public void setUserid(int userid) {
		this.userid = userid;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public String getEnrollment() {
		return enrollment;
	}

	public void setEnrollment(String enrollment) {
		this.enrollment = enrollment;
	}

	public String getFirstname() {
		return firstname;
	}

	public void setFirstname(String firstname) {
		this.firstname = firstname;
	}

	public String getLastname() {
		return lastname;
	}

	public void setLastname(String lastname) {
		this.lastname = lastname;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
}
