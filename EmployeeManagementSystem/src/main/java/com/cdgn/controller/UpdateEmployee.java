package com.cdgn.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cdgn.dao.EmployeeDao;
import com.cdgn.model.Employee;


@WebServlet("/update")
public class UpdateEmployee extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id=Integer.parseInt(request.getParameter("id"));
		String name=request.getParameter("name");
		int age=Integer.parseInt(request.getParameter("age"));
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		String gender=request.getParameter("gender");
		String mobile=request.getParameter("mobile");
		String department=request.getParameter("department");
		String address=request.getParameter("address");
		
		Employee emp=new Employee(id,name,age,email,password,gender,mobile,department,address);
		
		EmployeeDao dao=new EmployeeDao();
		try {
			dao.updateEmployee(emp);
			dao.commit();
			RequestDispatcher rd=request.getRequestDispatcher("findAll");
			rd.forward(request, response);
		} catch (ClassNotFoundException e) {
			
			e.printStackTrace();
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		
	}

}
