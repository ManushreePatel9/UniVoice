package com.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.bean.ComplaintBean;
import com.bean.UniBean;

import jakarta.servlet.http.HttpSession;

@org.springframework.stereotype.Controller
public class Controller {
	
	@Autowired
	JdbcTemplate stmt;
	
	@GetMapping("/signup")
	public String signup() {
		return "Signup";
	}
	@GetMapping("login")
	public String login() {
		return "Login";
	}
	@PostMapping("signup")
	public String s1(@Validated UniBean bean, BindingResult result  , Model model) {

		if (result.hasErrors()) {
			System.out.println("error in signup");
			model.addAttribute("bean",bean);
			model.addAttribute("result",result);
			return "Signup";
		}
		
		stmt.update("insert into users(enrollment,firstname,lastname,email,password,role) values (?,?,?,?,?,?)",
		bean.getEnrollment(),bean.getFirstname(),bean.getLastname(),bean.getEmail(),bean.getPassword(),"student"
		);
		return "Login";
	}
	@PostMapping("login")
	public String l1(@Validated UniBean bean , BindingResult result , Model model , HttpSession session) {
		try {
			
//			if(result.hasErrors()) {
//				System.out.println("Error in Login");
//				model.addAttribute("bean",bean);
//				model.addAttribute("result",result);
//				System.out.println(bean.getEnrollment() + " " +bean.getPassword());
//				System.out.println(result.hasErrors());
//				return "Login";
//			}
			
			System.out.println(bean.getEmail());
			System.out.println(bean.getPassword());
			UniBean user = stmt.queryForObject("select * from users where email = ? and password = ?",new BeanPropertyRowMapper<>(UniBean.class) , new Object[] {bean.getEmail() , bean.getPassword()});
			if(user.getRole().equals("student")) {
					model.addAttribute("bean",user);
					session.setAttribute("enrollment", user.getEnrollment());
					session.setAttribute("userid", user.getUserid());
					session.setAttribute("ubean", user);

				return "WelcomeStudent";
			}
			if(user.getRole().equals("admin")){
				model.addAttribute("bean",user);
				session.setAttribute("abean", user);
				session.setAttribute("enrollment", user.getEnrollment());
				return "WelcomeAdmin";
			}
			return "";
		}catch(Exception e) {
			model.addAttribute("error","Invalid enrollment/password");
			return "Login";			
		}
	}
	
//	Profile ---------
	
	@GetMapping("profile")
	public String p(Model model , HttpSession session) {
		String enrollment = (String) session.getAttribute("enrollment");
		UniBean user = stmt.queryForObject("select * from users where enrollment = ?",new BeanPropertyRowMapper<>(UniBean.class) ,new Object[] {enrollment});
		model.addAttribute("bean",user);
		return "Profile";
	}
	
	@GetMapping("edit1")
	public String e1(Model model , HttpSession session) {
//		bean
		String enrollment = (String) session.getAttribute("enrollment");
		UniBean bean = stmt.queryForObject("select * from users where enrollment = ?",new BeanPropertyRowMapper<>(UniBean.class) ,new Object[] {enrollment} );
		model.addAttribute("bean",bean);
		session.setAttribute("enrollment", enrollment);
		return "Edit";
	}
	@PostMapping("edit2")
	public String e2(UniBean bean , Model model , HttpSession session) {
		String enrollment = (String) session.getAttribute("enrollment");
		int rows = stmt.update(
		    "UPDATE users SET enrollment = ?, firstname = ?, lastname = ?, email = ?, password = ? WHERE enrollment = ?",
		    bean.getEnrollment(),
		    bean.getFirstname(),
		    bean.getLastname(),
		    bean.getEmail(),
		    bean.getPassword(),
		    enrollment
		);
		if (rows > 0) {
		    UniBean updatedUser = stmt.queryForObject(
		        "SELECT * FROM users WHERE enrollment = ?",
		        new BeanPropertyRowMapper<>(UniBean.class),
		        bean.getEnrollment()
		    );
		    session.setAttribute("ubean", updatedUser);
		}


		return "redirect:/profile";
	}
	
	@GetMapping("logout")
	public String logout(HttpSession session) {
		session.removeAttribute("enrollment");
		return "Signup";
	}
	
	@GetMapping("newcomplain")
	public String newcomplain() {
		return "NewComplain";
	}
//	
//	@PostMapping("submitcomplaint")
//	public String submitcomplaint(@Validated ComplaintBean , Model model) {
//		
//		return "ComplainSubmitted";
//	}
	
	@PostMapping("submitcomplaint")
	public String s1(@Validated ComplaintBean bean ,BindingResult result ,  Model model , HttpSession session) {
		int userid = (Integer) session.getAttribute("userid");
		System.out.println(bean.getCategory());
		if(result.hasErrors()) {
			model.addAttribute("bean",bean);
			model.addAttribute("result",result);
			return "NewComplain";
		}
		stmt.update(
			    "INSERT INTO complaints (user_id, title, category, complaint) VALUES (?,?,?,?)",
			    userid, bean.getTitle(), bean.getCategory(), bean.getComplaint()
			);
		return "ComplainSubmitted";
	}
	
	@GetMapping("welcomestudent")
	public String welcomeStudent(HttpSession session, Model model) {
	    UniBean user = stmt.queryForObject(
	        "select * from users where userid = ?",
	        new BeanPropertyRowMapper<>(UniBean.class),
	        new Object[]{session.getAttribute("userid")}
	    );
	    model.addAttribute("bean", user);
	    return "WelcomeStudent"; 
	}
	
	@GetMapping("viewcomplaints")
	public String viewcomplaints(Model model , HttpSession session) {
		List<ComplaintBean> bean = stmt.query("select * from complaints where user_id = ?",new BeanPropertyRowMapper<>(ComplaintBean.class) , new Object[] {session.getAttribute("userid")});
		model.addAttribute("bean",bean);
		return "ViewComplaints";
	}
	
}
