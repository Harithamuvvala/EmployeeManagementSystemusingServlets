package com.cdgn.model;

public class Employee {
	private int id;
	private String name;
	private int age;
	private String email;
	private String password;
	private String gender;
	private String mobile;
	private String department;
	private String address;
	public Employee() {
		
	}
	
	public Employee(String name, int age, String email, String password, String gender, String mobile,
			String department, String address) {
		
		this.name = name;
		this.age = age;
		this.email = email;
		this.password = password;
		this.gender = gender;
		this.mobile = mobile;
		this.department = department;
		this.address = address;
	}

	public Employee(int id, String name, int age, String email, String password, String gender, String mobile,
			String department, String address) {
		this.id=id;
		this.name = name;
		this.age = age;
		this.email = email;
		this.password = password;
		this.gender = gender;
		this.mobile = mobile;
		this.department = department;
		this.address = address;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public int getAge() {
		return age;
	}

	public void setAge(int age) {
		this.age = age;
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

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getMobile() {
		return mobile;
	}

	public void setMobile(String mobile) {
		this.mobile = mobile;
	}

	public String getDepartment() {
		return department;
	}

	public void setDepartment(String department) {
		this.department = department;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	@Override
	public String toString() {
		return "Employee [id=" + id + ", name=" + name + ", age=" + age + ", email=" + email + ", password=" + password
				+ ", gender=" + gender + ", mobile=" + mobile + ", department=" + department + ", address=" + address
				+ "]";
	}
	

}
