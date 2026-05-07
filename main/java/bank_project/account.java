package bank_project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

class account_create{
	public void add_account(Connection conn , HttpServletRequest request , HttpServletResponse response) {
		try {
			System.out.println("called the add");
			String f_name = request.getParameter("f_name") ;
			String l_name = request.getParameter("l_name") ;
			String date_value = request.getParameter("date") ;
			String gender = request.getParameter("gender") ;
			String branch = request.getParameter("branch") ;
			String account_type = request.getParameter("account_type") ;
			String user_name = request.getParameter("user_name") ;
			String email_value = request.getParameter("email") ;
			String tel_num = request.getParameter("tel_num") ;
			String address = request.getParameter("address") ;
			String id_type = request.getParameter("id_type") ;
			String id_num = request.getParameter("id_num") ;
			
			
			
			if(f_name != null && l_name != null) {
				
				if(data_check(user_name, email_value, tel_num, request, response) != false){  
					Date d = Date.valueOf(date_value) ;
					
					String query = "INSERT INTO bank_account "
					        + "(first_name, last_name, date_of_birth, gender, account_type, "
					        + "account_tag, email, phone, address, id_type, id_number, account_branch) "
					        + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

					PreparedStatement ps = conn.prepareStatement(query);
					
					ps.setString(1, f_name);
					ps.setString(2, l_name);
					ps.setDate(3, d);
					ps.setString(4, gender);
					ps.setString(5, account_type);
					ps.setString(6, user_name);
					ps.setString(7, email_value);
					ps.setString(8, tel_num);
					ps.setString(9, address);
					ps.setString(10, id_type);
					ps.setString(11, id_num);
					ps.setString(12, branch);
					
					ps.executeUpdate();
				}
				else {
					request.getRequestDispatcher("error_show.jsp").forward(request, response);
				}
			}
			else {
				request.getRequestDispatcher("error_show.jsp").forward(request, response);
			}
			
		}
		catch (Exception e) {
			e.getStackTrace();
		}
	}
	
	public boolean data_check(String log_id , String email , String mobile , HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {
		
			
			System.out.println("called function");
			int count = mobile.length();
			log_id = log_id.replaceAll("^@+", "") ;
			
			log_id = "@" + log_id ;
			try {
				Long.parseLong(mobile) ;
				System.out.println("valid");
				if(count >= 10 && email.endsWith("@gmail.com")) {
					return true ;
				}
				else {
					request.getRequestDispatcher("error_show.jsp").forward(request, response);	
				}
			} catch (Exception e) {
				
				return false ;
			}
		return false ;
	}
	
	public void emp_info(Connection conn , HttpServletRequest request) {
		try {
			
			HttpSession session = request.getSession(false);
			
			if(session != null) {
				String log_id = (String) session.getAttribute("emp_id") ;
				String password = (String) session.getAttribute("emp_password") ;
				System.out.println(log_id);
				
				if(log_id != null && password != null) {
					String query = "select * from employee where login_id = ? and login_password = ?" ;
					PreparedStatement ps = conn.prepareStatement(query);
					
					ps.setString(1, log_id);
					ps.setString(2, password);
					
					ResultSet rs = ps.executeQuery();
				
						while(rs.next()) {
							String f_name = rs.getString("first_name") ;
							String l_name = rs.getString("last_name") ;
							String full_name = f_name + " " + l_name ;
							
							
							String combin_name = f_name.charAt(0) +""+ l_name.charAt(0) ;
							String role = rs.getString("role") ;

							request.setAttribute("emp_combin_name", combin_name);
							request.setAttribute("emp_full_name", full_name);
							request.setAttribute("emp_role", role);
							 
						}
				}
			}
			
		} catch (Exception e) {
			e.getStackTrace();
		}
		
	}

}









@WebServlet({"/account" , "/account_add" ,"/log_out"})
public class account extends HttpServlet {
		protected void doGet(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
			try {
					database_class obj_db = new database_class();
					Connection conn = obj_db.connect_database();
					account_create obj_account = new account_create();
					
					obj_account.emp_info(conn, request);
						
					request.getRequestDispatcher("bank_account_create.jsp").forward(request, response);
				
			} catch (Exception e) {
				e.getStackTrace();
			}
		}
		protected void doPost(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
			try {
					database_class obj_db = new database_class();
					Connection conn = obj_db.connect_database();
					account_create obj_account = new account_create();
					log_out_button obj_log_out_button = new log_out_button();
					
					String path = request.getServletPath();
					
					if(path.equals("/account_add")) {
						obj_account.add_account(conn, request , response);
					}
					else if(path.equals("/log_out")) {
						obj_log_out_button.out(request, response);
					}
					
					
					response.sendRedirect("account");
				
			} catch (Exception e) {
				e.getStackTrace();
			}
		}
		
			
			
}
