package bank_project;



import java.io.*;
import java.net.http.HttpResponse;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;


class dashbord_section extends admin_log{
	public void count_all_account(Connection conn , HttpServletRequest request) {
		try {
				Statement s = conn.createStatement() ;
				String query = "select * from bank_account" ;
				ResultSet rs = s.executeQuery(query);
				
				int all_account = 0 ;
				int pending_account = 0 ;
				
				while(rs.next()) {
					String status = rs.getString("account_status");
					if(status.equals("pending")) {
						pending_account++;
					}
					all_account++;
				}
				
				request.setAttribute("pending_account", pending_account);
				request.setAttribute("all_account", all_account);
				
		} catch (Exception e) {
			e.getStackTrace();
		}
	}
	
	public void count_all_transactions(Connection conn , HttpServletRequest request) {
		try {
				Statement s = conn.createStatement() ;
				String query = "select * from transactions where status = 'settled' ";
				ResultSet rs = s.executeQuery(query) ;
				
				int all_money = 0 ;
				
				while(rs.next()) {
					float temp = rs.getFloat("amount") ;
					all_money += Math.round(temp) ;
				}
				
				request.setAttribute("all_money",all_money);
			
		} catch (Exception e) {
			e.getStackTrace();
		}
	}

	public void all_pending_account(Connection conn , HttpServletRequest request) {
		try {
				Statement s = conn.createStatement() ;
				String query = "select * from bank_account where account_status = 'pending'" ;
				ResultSet rs = s.executeQuery(query) ;
				
				List<Map<String , String>> all_pending_account = new ArrayList<>() ; 
				while(rs.next()) {
					Map<String, String> row = new HashMap<>();
					
					String f_name = rs.getString("first_name") ;
					String l_name = rs.getString("last_name") ;
					
					String full_name = f_name + " " + l_name ;
					
					row.put("full_name", full_name) ;
					
					row.put("account_type", rs.getString("account_type")) ;
					row.put("account_creat_date", String.valueOf(rs.getDate("account_creat_date"))) ;
					
					
					
					all_pending_account.add(row);
				}
				
				request.setAttribute("all_pending_account",all_pending_account);
				
		} catch (Exception e) {
			e.getStackTrace();
		}
	}
	
	public void all_transactions(Connection conn , HttpServletRequest request) {
		try {
				Statement s = conn.createStatement() ;
				String query = "select * from transactions" ;
				ResultSet rs = s.executeQuery(query) ;
				
				List<Map<String , String>> all_transactions = new ArrayList<>() ; 
				while(rs.next()) {
					Map<String, String> row = new HashMap<>();
					
					
					
					row.put("account_number", String.valueOf(rs.getInt("account_number"))) ;
					
					row.put("amount", String.valueOf(rs.getFloat("amount"))) ;
					row.put("txn_type", rs.getString("txn_type")) ;
					
					
					
					all_transactions.add(row);
				}
			
				request.setAttribute("all_transactions",all_transactions);
			
		} catch (Exception e) {
			e.getStackTrace();
		}
	}
	
	public void all_employee(Connection conn , HttpServletRequest request) {
		try {
				Statement statement = conn.createStatement();
				String query = "select * from employee" ;
				ResultSet rs = statement.executeQuery(query);
				
				List<Map<String, String>> all_employee= new ArrayList<>();
				
					while(rs.next()) {
						Map<String, String> row = new HashMap<>();
						
						 row.put("employee_id", String.valueOf(rs.getInt("employee_id"))) ;
						 
						 String f_name = rs.getString("first_name") ;
						 String l_name = rs.getString("last_name") ;
						 String full_name = f_name + " " + l_name ;
						 
						 row.put("full_name", full_name) ;
						 row.put("role", rs.getString("role")) ;
						 row.put("branch", rs.getString("branch")) ;
						 
	
						
						 all_employee.add(row);
					}
					request.setAttribute("all_employee", all_employee);
			
		} catch (Exception e) {
			e.getStackTrace();
		}
	}
	
	public void admin_info(Connection conn , HttpServletRequest request) {
		try {
			
			HttpSession session = request.getSession(false);
			
			if(session != null) {
				String log_id = (String) session.getAttribute("admin_id") ;
				String password = (String) session.getAttribute("admin_password") ;
				
				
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

							request.setAttribute("admin_combin_name", combin_name);
							request.setAttribute("admin_full_name", full_name);
							request.setAttribute("admin_role", role);
							 
						}
				}
			}
			
		} catch (Exception e) {
			e.getStackTrace();
		}
		
	}
}

class account_section{
	
	public void show_approve_reject_account(Connection conn , HttpServletRequest request) {
		try {

				Statement statement = conn.createStatement();
				String query = "select * from bank_account where account_status = 'pending'" ;
				ResultSet rs = statement.executeQuery(query);
				
				List<Map<String, String>> show_approve_reject_account = new ArrayList<>();
				
				
					while(rs.next()) {
						Map<String, String> row = new HashMap<>();
						
						 row.put("account_number", String.valueOf(rs.getInt("account_number"))) ;
						 
						 String f_name = rs.getString("first_name") ;
						 String l_name = rs.getString("last_name") ;
						 String full_name = f_name + " " + l_name ;
						 
						 row.put("full_name", full_name) ;
						 row.put("account_type", rs.getString("account_type")) ;
						 row.put("account_creat_date",String.valueOf(rs.getDate("account_creat_date"))) ;
						 row.put("cibil_score", String.valueOf(rs.getInt("cibil_score"))) ;
						 row.put("account_status", rs.getString("account_status")) ;
						 
	
						
						 show_approve_reject_account.add(row);
					}
					request.setAttribute("show_approve_reject_account", show_approve_reject_account);

		} 
		catch (Exception e) {
				e.getMessage();
		}
	}
	
	public void response_approve_reject_account(Connection conn , HttpServletRequest request) {
		try {
				String action_account = request.getParameter("action_account") ;
				int account_num = Integer.parseInt(request.getParameter("account_num").toString());
				
				String query = "update bank_account set account_status = ? where account_number = ? ";
				PreparedStatement ps = conn.prepareStatement(query) ;
				
				ps.setString(1, action_account);
				ps.setInt(2, account_num);
				
				ps.executeUpdate();
			    
		} 
		catch (Exception e) {
			e.getMessage();
		}
	}
	
	public void show_all_account(Connection conn , HttpServletRequest request){
		try {  

				Statement statement = conn.createStatement();
				String query = "select * from bank_account" ;
				ResultSet rs = statement.executeQuery(query);
				
				List<Map<String, String>> all_account_show = new ArrayList<>();
				
				
					while(rs.next()) {
						Map<String, String> row = new HashMap<>();
						
						 row.put("account_number", String.valueOf(rs.getInt("account_number"))) ;
						 
						 String f_name = rs.getString("first_name") ;
						 String l_name = rs.getString("last_name") ;
						 String full_name = f_name + " " + l_name ;
						 
						 row.put("full_name", full_name) ;
						 row.put("account_type", rs.getString("account_type")) ;
						 
						 row.put("account_balance",String.valueOf(rs.getFloat("account_balance"))) ;
						 
						 row.put("account_branch", rs.getString("account_branch")) ;
						 row.put("account_status", rs.getString("account_status")) ;
						 
	
						
						 all_account_show.add(row);
					}
					request.setAttribute("all_account_show", all_account_show);
			
			
		} 
		catch (Exception e) {
				e.getMessage();
		}
	}
	
	public void response_freeze_unfreeze_account(Connection conn , HttpServletRequest request) {
		try {
			String action_freeze = request.getParameter("action_freeze") ;
			int account_freeze_num = Integer.parseInt(request.getParameter("account_freeze_num").toString());
			
			String query = "update bank_account set account_status = ? where account_number = ? ";
			PreparedStatement ps = conn.prepareStatement(query) ;
			
			ps.setString(1, action_freeze);
			ps.setInt(2, account_freeze_num);
			
			ps.executeUpdate();
		    
		} 
		catch (Exception e) {
			e.getMessage();
		}
	}
}

class transactions_section{
	
	public void show_transations(Connection conn , HttpServletRequest request ) {
		try {
				Statement statement = conn.createStatement();
				String query = "select * from transactions" ;
				ResultSet rs = statement.executeQuery(query);
				
				List<Map<String, String>> show_all_transactions = new ArrayList<>();
				
					while(rs.next()) {
						Map<String, String> row = new HashMap<>();
						
						 row.put("txn_id", String.valueOf(rs.getInt("txn_id"))) ;
						 row.put("account_number", String.valueOf(rs.getInt("account_number"))) ;
						 row.put("description", rs.getString("description")) ;
						 
						 row.put("amount" , String.valueOf(rs.getFloat("amount"))) ;
						 row.put("txn_type", rs.getString("txn_type")) ;
						 row.put("txn_date" , String.valueOf(rs.getDate("txn_date"))) ;
						 row.put("status" , rs.getString("status")) ;
						
						 show_all_transactions.add(row);
					}
					request.setAttribute("show_all_transactions", show_all_transactions);
				
		} 
		catch (Exception e) {
			e.getMessage();
		}
	}
	
	public void response_approve_reject_transations(Connection conn , HttpServletRequest request) {
		try {
			String action_tran_approve = request.getParameter("action_tran_approve") ;
			int account_tran_id = Integer.parseInt(request.getParameter("account_tran_id").toString());
			
			String query = "update transactions set status = ? where txn_id = ? ";
			PreparedStatement ps = conn.prepareStatement(query) ;
			
			System.out.println(account_tran_id);
			System.out.println(action_tran_approve);
			
			ps.setString(1, action_tran_approve);
			ps.setInt(2, account_tran_id);
			
			ps.executeUpdate();
		    
		} 
		catch (Exception e) {
			e.getMessage();
		}
	}
	
	public void show_loan_requests(Connection conn , HttpServletRequest request ) {
		try {
			Statement statement = conn.createStatement();
			String query = "select * from loan" ;
			ResultSet rs = statement.executeQuery(query);
			
			
			int loan_request_pending = 0 ;
			int loan_request_sanctioned = 0 ;
			int loan_request_rejected = 0 ;
			int loan_money = 0 ;
			
			List<Map<String, String>> show_all_loan_request = new ArrayList<>();
			
			
				while(rs.next()) {
					Map<String, String> row = new HashMap<>();

					 row.put("loan_id", String.valueOf(rs.getInt("loan_id"))) ;
					 row.put("applicant_name", rs.getString("applicant_name")) ;
					 row.put("loan_type", rs.getString("loan_type")) ;
					 row.put("amount" , String.valueOf(rs.getFloat("amount"))) ;
					 row.put("tenure", String.valueOf(rs.getInt("tenure"))) ;
					 row.put("cibil_score", String.valueOf(rs.getInt("cibil_score"))) ;
					 row.put("applied_on" , String.valueOf(rs.getDate("applied_on"))) ;
					 row.put("status", rs.getString("status")) ;
					 
					 String status_check = rs.getString("status") ;
					 
					 if(status_check.equals("pending")) {
						 loan_request_pending++;
					 }
					 else if(status_check.equals("sanctioned")) {
						 loan_request_sanctioned++;
						 Float temp = rs.getFloat("amount") ;
						 loan_money += Math.round(temp) ;
					 }
					 else if(status_check.equals("rejected")){
						 loan_request_rejected++;
					}
					 
					 show_all_loan_request.add(row);
				}
				
				request.setAttribute("show_all_loan_request", show_all_loan_request );
				
				request.setAttribute("loan_request_pending", loan_request_pending);
				request.setAttribute("loan_request_sanctioned", loan_request_sanctioned);
				request.setAttribute("loan_request_rejected", loan_request_rejected);
				request.setAttribute("loan_money", loan_money);
			
		} 
		catch (Exception e) {
			e.getMessage();
		}
	}
	
	public void response_loan(Connection conn , HttpServletRequest request) {
		try {
			String action_loan = request.getParameter("action_loan") ;
			int account_loan_id = Integer.parseInt(request.getParameter("account_loan_id").toString());
			
			String query = "update loan  set status = ?, decided_on = current_timestamp where loan_id = ?;";
			PreparedStatement ps = conn.prepareStatement(query) ;
			
			ps.setString(1, action_loan);
			ps.setInt(2, account_loan_id);
			
			ps.executeUpdate();
		    
		} 
		catch (Exception e) {
			e.getMessage();
		}
	}
	
	public void show_all_loan_history (Connection conn , HttpServletRequest request) {
		try {
			Statement statement = conn.createStatement();
			String query = "select * from loan" ;
			ResultSet rs = statement.executeQuery(query);

			List<Map<String, String>> show_all_loan_history  = new ArrayList<>();
			
			
				while(rs.next()) {
					Map<String, String> row = new HashMap<>();

					 row.put("loan_id", String.valueOf(rs.getInt("loan_id"))) ;
					 row.put("applicant_name", rs.getString("applicant_name")) ;
					 row.put("loan_type", rs.getString("loan_type")) ;
					 row.put("amount" , String.valueOf(rs.getFloat("amount"))) ;
					 row.put("tenure", String.valueOf(rs.getInt("tenure"))) ;
					 row.put("cibil_score", String.valueOf(rs.getInt("cibil_score"))) ;
					 row.put("applied_on" , String.valueOf(rs.getDate("applied_on"))) ;
					 row.put("decided_on" , String.valueOf(rs.getDate("decided_on"))) ;
					 row.put("status", rs.getString("status")) ;
  
					 show_all_loan_history.add(row);
				}
				
				request.setAttribute("show_all_loan_history ", show_all_loan_history );	
			
		} 
		catch (Exception e) {
			e.getMessage();
		}
	
	}
	
}


class employee_section{
	public void show_all_employee(Connection conn , HttpServletRequest request) {
		try {
			Statement statement = conn.createStatement();
			String query = "select * from employee" ;
			ResultSet rs = statement.executeQuery(query);

			List<Map<String, String>> all_employee_show  = new ArrayList<>();
			
			
				while(rs.next()) {
					Map<String, String> row = new HashMap<>();

					row.put("employee_id", String.valueOf(rs.getInt("employee_id"))) ;

					String f_name = rs.getString("first_name") ;
					String l_name = rs.getString("last_name") ;
					String full_name = f_name + " " + l_name ;

					row.put("full_name", full_name) ;


					row.put("role", rs.getString("role")) ;
					row.put("login_id", rs.getString("login_id")) ;
					row.put("branch", rs.getString("branch")) ;

					row.put("status", rs.getString("status")) ;
					row.put("access_level", rs.getString("access_level")) ;
  
					all_employee_show.add(row);
				}
				
				request.setAttribute("all_employee_show", all_employee_show );	
			
		} 
		catch (Exception e) {
			e.getMessage();
		}
	}
	
	public void freeze_unfrezze_employee(Connection conn , HttpServletRequest request) {
		try {
			String employee_action = request.getParameter("employee_action") ;
			int employee_id = Integer.parseInt(request.getParameter("employee_id").toString());
			
			String query = "update employee set status = ? where employee_id = ?";
			PreparedStatement ps = conn.prepareStatement(query) ;
			
			System.out.println(employee_id);
			System.out.println(employee_action);
			
			ps.setString(1, employee_action);
			ps.setInt(2, employee_id);
			
			ps.executeUpdate();
		    
		} 
		catch (Exception e) {
			e.getMessage();
		}
	}
	
	public void add_employee(Connection conn , HttpServletRequest request , HttpServletResponse response) {
		try {
			String firstName = request.getParameter("firstName") ;
			String lastName = request.getParameter("lastName") ;
			String password = request.getParameter("password") ;
			String loginId = request.getParameter("loginId") ;
			String role = request.getParameter("role") ;
			String branch = request.getParameter("branch") ;
			String email = request.getParameter("email") ;
			String mobile = request.getParameter("mobile") ;
			String accessLevel = request.getParameter("accessLevel") ;

			String query = "INSERT INTO employee (first_name, last_name, login_password, login_id, role, branch, email, mobile, access_level) "
					+ "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
			PreparedStatement ps = conn.prepareStatement(query) ;
			
			if(firstName != null) {
				if(data_check(loginId, email, mobile , request , response) != false) {
					
					ps.setString(1, firstName);
					ps.setString(2, lastName);
					ps.setString(3, password);
					ps.setString(4, loginId);
					ps.setString(5, role);
					ps.setString(6, branch);
					ps.setString(7, email);
					ps.setString(8, mobile);
					ps.setString(9, accessLevel);  
					
					ps.executeUpdate();
				}
				else {
					request.getRequestDispatcher("error_show.jsp").forward(request, response);	
				}
			}
			
		} 
		catch (Exception e) {
			e.getMessage();
		}
	}
	
	public boolean data_check(String log_id , String email , String mobile , HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {
		try {
			int count = mobile.length();
			log_id = log_id.replaceAll("^@+", "") ;
			
			log_id = "@" + log_id ;
			
			Long.parseLong(mobile) ;
		
			if(count >= 10 && email.endsWith("@gmail.com")) {
				return true ;
			}
			else {
				request.getRequestDispatcher("error_show.jsp").forward(request, response);	
			}
			
		} catch (Exception e) {
			request.getRequestDispatcher("error_show.jsp").forward(request, response);	
		}
			
		return false ;
	}
}

class log_out_button{
	public void out(HttpServletRequest request , HttpServletResponse response) {
		try {
				String temp = request.getParameter("log_out");
				if(temp != null) {
					if(temp.equals("out")) {
						request.getRequestDispatcher("log_in_out.jsp").forward(request, response);
					}
				}
		} catch (Exception e) {
			e.getStackTrace();
		}
	}
}





@WebServlet({"/bank" , "/bank_emp_add"})
public class bank extends HttpServlet {
	protected void doGet(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
		try {
				database_class obj_db = new database_class();
				Connection conn = obj_db.connect_database();
				
				if(conn != null) {
					System.out.println("done");
				}
				else {
					System.out.println("not");
				}
				
				dashbord_section obj_dashbord = new dashbord_section();
				account_section obj_account = new account_section();
				transactions_section obj_transactions = new transactions_section();
				employee_section obj_employee = new employee_section();
				   
				obj_dashbord.admin_info(conn, request);
				obj_dashbord.count_all_account(conn, request);  
				obj_dashbord.count_all_transactions(conn, request);
				obj_dashbord.all_pending_account(conn, request);
				obj_dashbord.all_transactions(conn, request);
				obj_dashbord.all_employee(conn, request);
				
				
				obj_account.show_approve_reject_account(conn, request);
				obj_account.show_all_account(conn, request);
				
				obj_transactions.show_transations(conn, request);
				obj_transactions.show_loan_requests(conn, request);
				obj_transactions.show_all_loan_history(conn, request);
				
				obj_employee.show_all_employee(conn, request);
				
			request.getRequestDispatcher("admin.jsp").forward(request, response);
			
		} catch (Exception e) {
			e.getStackTrace();
		}
	}
	
	protected void doPost(HttpServletRequest request , HttpServletResponse response) throws ServletException , IOException{
		try {
			database_class obj_db = new database_class();
			Connection conn = obj_db.connect_database();
			
			
			account_section obj_account = new account_section();
			transactions_section obj_transactions = new transactions_section();
			employee_section obj_employee = new employee_section();
			log_out_button obj_log_out_button = new log_out_button();
			
			
			
			obj_account.response_approve_reject_account(conn, request);
			obj_account.response_freeze_unfreeze_account(conn, request);
			
			
			obj_transactions.response_approve_reject_transations(conn, request);
			obj_transactions.response_loan(conn, request);
			
			obj_employee.freeze_unfrezze_employee(conn, request);
			
			String path = request.getServletPath();
			if(path.equals("/bank_emp_add")) {
				obj_employee.add_employee(conn, request , response);
			}
			
			
			obj_log_out_button.out(request, response);
			
			response.sendRedirect("bank");
		} 
		catch (Exception e) {  
			e.getMessage();
		}
	}
}





