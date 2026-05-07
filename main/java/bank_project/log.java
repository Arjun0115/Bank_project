package bank_project;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

class admin_log{
	
	public void log_admin_check(Connection conn , HttpServletRequest request , HttpServletResponse response) {
		try {
				String log_id = request.getParameter("username") ;
				String password = request.getParameter("password") ;
				
				HttpSession session = request.getSession();
				
				if(log_id != null && password != null) {
					String query = "select * from employee where login_id = ? and login_password = ?" ;
					PreparedStatement ps = conn.prepareStatement(query);
					
					ps.setString(1, log_id);
					ps.setString(2, password);
					
					ResultSet rs = ps.executeQuery();
					
					while (rs.next()) {
						
						String s_check = rs.getString("role") ;
						String status_check = rs.getString("status") ;
						
						
						if(status_check.equals("active")) {
							if(s_check.equals("Administrator")) {
								
								session.setAttribute("admin_id", log_id);
								session.setAttribute("admin_password", password);
								session.setAttribute("admin_role", s_check);
								request.getRequestDispatcher("bank").forward(request, response);
								
							}
							else {
								request.getRequestDispatcher("error_show.jsp").forward(request, response);
							}
						}
						else {
							request.getRequestDispatcher("freeze.jsp").forward(request, response);
						}
					}
				}
				else {
					request.getRequestDispatcher("error_show.jsp").forward(request, response);
				}
							
		} catch (Exception e) {
			e.getStackTrace();
		}
		
	}
	
	public void log_emp_check(Connection conn , HttpServletRequest request , HttpServletResponse response) {
		try {

		    String log_id = request.getParameter("username");
		    String password = request.getParameter("password");

		    HttpSession session = request.getSession();

		    if (log_id != null && password != null) {

		        String query = "select * from employee where login_id = ? and login_password = ?";

		        PreparedStatement ps = conn.prepareStatement(query);

		        ps.setString(1, log_id);
		        ps.setString(2, password);

		        ResultSet rs = ps.executeQuery();

		        while (rs.next()) {

		            String s_check = rs.getString("role");
		            String status_check = rs.getString("status");

		            if (status_check.equals("active")) {

		                if (s_check.equals("Manager")) {

		                    session.setAttribute("emp_id", log_id);
		                    session.setAttribute("emp_password", password);
		                    session.setAttribute("emp_role", s_check);
		                    
		                    request.getRequestDispatcher("manger").forward(request, response);

		                } 
		                else if (s_check.equals("Loan officer")) {

		                    request.getRequestDispatcher("loan_officer.jsp")
		                           .forward(request, response);

		                } 
		                else if (s_check.equals("Teller")) {
		                	
		                    session.setAttribute("emp_id", log_id);
		                    session.setAttribute("emp_password", password);
		                    session.setAttribute("emp_role", s_check);
		                    
		                  
		                    request.getRequestDispatcher("account").forward(request, response);
		                    

		                } 
		                else {

		                    request.getRequestDispatcher("error_show.jsp").forward(request, response);
		                }

		            } 
		            else {

		                request.getRequestDispatcher("freeze.jsp").forward(request, response);
		            }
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

}	
	
	
	
@WebServlet({"/log_admin" , "/log_emp"})
public class log extends HttpServlet {
	protected void doGet(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
		try {
				
				request.getRequestDispatcher("log_in_out.jsp").forward(request, response);
			
		} catch (Exception e) {
			e.getStackTrace();
		}
	}
	protected void doPost(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
		try {
			database_class obj_db = new database_class();
			Connection conn = obj_db.connect_database();
			
			admin_log obj_admin_log = new admin_log() ;
			
			String path = request.getServletPath();
			
			if(path.equals("/log_admin")) {
				obj_admin_log.log_admin_check(conn, request, response) ;
			}
			else if(path.equals("/log_emp")) {
				obj_admin_log.log_emp_check(conn, request, response) ;
			}
		
		} catch (Exception e) {
			e.getStackTrace();
		}
	}
}
