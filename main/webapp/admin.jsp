<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@page import="java.sql.*,java.util.*" %>
 
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bank — Administrator Portal</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Sans:ital,wght@0,300;0,400;0,500;1,300&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<%
		int pending_account = (int) request.getAttribute("pending_account") ;
		int all_account = (int) request.getAttribute("all_account") ;
		int all_money = (int) request.getAttribute("all_money") ;
	%>
<div class="shell">
  <!-- SIDEBAR -->
  <nav class="sidebar">
    <div class="logo">
      <div class="logo-mark">Bank</div>
      <div class="logo-sub">Administrator Portal</div>
    </div>
		
    <div class="nav-group">
      <div class="nav-group-label">Overview</div>
      <div class="nav-item active" data-sec="dashboard">
        <svg class="nav-icon" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5"><rect x="1" y="1" width="6" height="6" rx="1.5"/><rect x="9" y="1" width="6" height="6" rx="1.5"/><rect x="1" y="9" width="6" height="6" rx="1.5"/><rect x="9" y="9" width="6" height="6" rx="1.5"/></svg>
        Dashboard
      </div>
    </div>

    <div class="nav-group">
      <div class="nav-group-label">Accounts</div>
      <div class="nav-item" data-sec="approvals">
        <svg class="nav-icon" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M13 6l-5 5-2-2M1 8a7 7 0 1014 0A7 7 0 001 8z"/></svg>
        Account approvals
        <span class="nav-badge"><%=pending_account %></span>
      </div>
      <div class="nav-item" data-sec="accounts">
        <svg class="nav-icon" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5"><rect x="1" y="3" width="14" height="10" rx="1.5"/><path d="M1 7h14"/></svg>
        All accounts
      </div>
    </div>

    <div class="nav-group">
      <div class="nav-group-label">Finance</div>
      <div class="nav-item" data-sec="transactions">
        <svg class="nav-icon" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M2 5h12M10 2l3 3-3 3M14 11H2M6 8l-3 3 3 3"/></svg>
        Transactions
      </div>
      <div class="nav-item" data-sec="loans">
        <svg class="nav-icon" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M2 8h12M8 2v12"/><circle cx="8" cy="8" r="7"/></svg>
        Loan requests
      </div>
      <div class="nav-item" data-sec="loan-history">
        <svg class="nav-icon" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5"><rect x="2" y="2" width="12" height="12" rx="1.5"/><path d="M5 6h6M5 9h4"/><path d="M10 11l1.5 1.5L14 10" stroke-width="1.6"/></svg>
        Loan history
      </div>
    </div>

    <div class="nav-group">
      <div class="nav-group-label">Staff</div>
      <div class="nav-item" data-sec="employees">
        <svg class="nav-icon" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5"><circle cx="8" cy="5" r="3"/><path d="M2 14c0-3.3 2.7-6 6-6s6 2.7 6 6"/></svg>
        Employees
      </div>
      <div class="nav-item" data-sec="create-emp">
        <svg class="nav-icon" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5"><circle cx="6" cy="5" r="3"/><path d="M1 14c0-2.8 2.2-5 5-5h2m3-2v6m-3-3h6"/></svg>
        Create employee
      </div>
    </div>
	<%
		String admin_combin_name = (String) request.getAttribute("admin_combin_name");
		String admin_full_name = (String) request.getAttribute("admin_full_name");
		String admin_role = (String) request.getAttribute("admin_role");
	%>
    <div class="sidebar-footer">
      <div class="admin-info">
        <div class="admin-avatar"><%=admin_combin_name %></div>
        <div>
          <div class="admin-name"><%=admin_full_name %></div>
          <div class="admin-role"><%=admin_role %></div>
        </div>
      </div>
    </div>
  </nav>

  <!-- MAIN -->
  <div class="main">
    <div class="topbar">
      <div class="page-title" id="page-title">Dashboard</div>
      <div class="topbar-right">
      <form action="bank" method="post">
      		<button class="topbar-btn btn-danger" name="log_out" value="out">Log out</button>
      </form>
        
      </div>
    </div>

    <div class="content">

      <!-- DASHBOARD -->
      <div class="section active" id="sec-dashboard">
        <div class="section-header">
          <div>
            <h2>Dashboard</h2>
            <p>Administrator overview — 11 April 2026</p>
          </div>
        </div>

        <div class="metrics">
          <div class="metric blue">
            <div class="metric-glow"></div>
            <div class="metric-label">Total accounts</div>
            <div class="metric-val blue"><%=all_account %></div>
            <div class="metric-sub">All account</div>
            <div class="progress"><div class="progress-fill" style="width:72%;background:var(--accent)"></div></div>
          </div>
          <div class="metric amber">
            <div class="metric-glow"></div>
            <div class="metric-label">Pending approvals</div>
            <div class="metric-val amber"><%=pending_account %></div>
            <div class="metric-sub">Needs action today</div>
            <div class="progress"><div class="progress-fill" style="width:15%;background:var(--amber)"></div></div>
          </div>
          <div class="metric green">
            <div class="metric-glow"></div>
            <div class="metric-label">Today's volume</div>
            <div class="metric-val green">₹<%=all_money %></div>
            <div class="metric-sub">&#x2191; 18% vs yesterday</div>
            <div class="progress"><div class="progress-fill" style="width:68%;background:var(--green)"></div></div>
          </div>
        </div>

        <div class="two-col">
          <div class="card">
            <div class="card-head">
              <span class="card-title">Pending account requests</span>
            </div>
            <div class="tbl-wrap">
              <table>
                <thead><tr><th>Name</th><th>Type</th><th>Date</th><th>Status</th></tr></thead>
                <tbody>
               	<%
					    List<Map<String, String>> all_pending_account = (List<Map<String, String>>) request.getAttribute("all_pending_account");
						
               			if( all_pending_account != null){
				        	for (Map<String, String> row : all_pending_account){
               	%>
                  <tr>
                  <td><%=row.get("full_name") %></td>
                  <td><%=row.get("account_type") %></td>
                  <td><%=row.get("account_creat_date") %></td>
                  <td><span class="badge badge-pending">Pending</span></td>
                  </tr>  
                <% } } %>

                </tbody>
              </table>
            </div>
          </div>
          <div class="card">
            <div class="card-head">
              <span class="card-title">Recent transactions</span>
            </div>
            <div class="tbl-wrap">
              <table>
                <thead><tr><th>Account</th><th>Amount</th><th>Type</th></tr></thead>
                <tbody>
                <%
					    List<Map<String, String>> all_transactions = (List<Map<String, String>>) request.getAttribute("all_transactions");
						
               			if( all_transactions != null){
				        	for (Map<String, String> row : all_transactions){
               	%>
                  <tr>
                  <td><%=row.get("account_number") %></td>
                  <td>₹<%=row.get("amount") %></td>
                  
                  <% if(row.get("txn_type").equals("credit")){%>
                  		<td><span class="badge badge-credit">Credit</span></td>
                  <%}else{ %>
                  		<td><span class="badge badge-debit">Debit</span></td>
                  <%} %>
                  
                  </tr>
                  
                  <%}} %>
                </tbody>
              </table>
            </div>
          </div>
        </div>

        <div class="card">
          <div class="card-head">
            <span class="card-title">Staff on duty — 11 Apr 2026</span>
          </div>
          <div class="tbl-wrap">
            <table>
              <thead><tr><th>Emp ID</th><th>Name</th><th>Role</th><th>Branch</th></tr></thead>
              <tbody>
              <%
              	List<Map<String, String>> all_employee = (List<Map<String, String>>) request.getAttribute("all_employee");
				
     			if(all_employee != null){
		        	for (Map<String, String> row : all_employee){
		        			
              %>
              
                <tr>
                <td><%=row.get("employee_id") %></td>
                <td><%=row.get("full_name") %></td>
                
                <%if(row.get("role").equals("Administrator")){ %>
                		<td><span class="badge badge-admin">Administrator</span></td>
                <%}else if(row.get("role").equals("Manager")){ %>
                		<td><span class="badge badge-manager">Manager</span></td>
                <%}else{ %>
                		<td><span class="badge badge-teller"><%=row.get("role") %></span></td>
               	<%} %>
               	<td><%=row.get("branch") %></td>

                </tr>
                <% } } %>
            
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- APPROVALS -->
      <div class="section" id="sec-approvals">
        <div class="section-header">
          <div><h2>Account approvals</h2><p>Review and approve or reject new account applications.</p></div>
        </div>
        <div class="alert alert-warn">&#9888; <%=pending_account %> applications are awaiting your approval. Please review each application carefully before approving.</div>
        <div class="card">
          <div class="card-head"><span class="card-title">Pending applications</span></div>
          <div class="tbl-wrap">
            <table>
              <thead><tr><th>Applicant</th><th>Account type</th><th>Applied on</th><th>CIBIL</th><th>Status</th><th>Actions</th></tr></thead>
              <tbody>
                 <%
                  	List<Map<String, String>> show_approve_reject_account = (List<Map<String, String>>) request.getAttribute("show_approve_reject_account");
                	if(show_approve_reject_account != null){
						for(Map<String, String> row : show_approve_reject_account){
					%>
				
				
                	  <tr>
	                  <td><%=row.get("full_name") %></td>
	                  <td><%=row.get("account_type") %></td>
	                  <td><%=row.get("account_creat_date") %></td>
	                  <td style="color:var(--green);font-weight:600"><%=row.get("cibil_score") %></td>
	                  <td><span class="badge badge-pending">Pending</span></td>
                  
					    <td>
					    <form action="bank" method="POST">
					        <input type="hidden" name="account_num" value="<%=row.get("account_number") %>">
					        <button class="btn btn-success btn-sm" name="action_account" value="active">&#10003; Approve</button>
					        <button class="btn btn-danger btn-sm" name="action_account" value="rejected">&#x2715; Reject</button>
					        </form>
					    </td>
                </tr>
				
				<% } }%>
				
				
				
					
					
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- ALL ACCOUNTS -->
      <div class="section" id="sec-accounts">
        <div class="section-header">
          <div><h2>All accounts</h2><p>Search, filter and manage all customer accounts.</p></div>
          <button class="btn btn-primary">&#x21E9; Export CSV</button>
        </div>
        <div class="card">
          <div class="tbl-wrap">
            <table>
              <thead><tr><th>Account ID</th><th>Name</th><th>Type</th><th>Balance</th><th>Branch</th><th>Status</th><th>Actions</th></tr></thead>
              <tbody>
               <%
                  	List<Map<String, String>> all_account_show = (List<Map<String, String>>) request.getAttribute("all_account_show");
                	if(all_account_show != null){
						for(Map<String, String> row : all_account_show){
								String s_check = row.get("account_status") ;
				%>
              
              
                <tr>
                  <td style="font-family:var(--font-head);font-size:11px;color:var(--text3)"><%=row.get("account_number") %></td>
                  <td style="font-weight:500;color:var(--text)"><%=row.get("full_name") %></td>
                  <td><%=row.get("account_type") %></td>
                  <td style="font-weight:600;color:var(--green)"><%=row.get("account_balance") %></td>
                  <td>Main Branch</td>
                  
                  
                  <%if(s_check.equals("active")){ %>
                  
                  		<td><span class="badge badge-active">Active</span></td>
                  
                  <%}else if(s_check.equals("pending")){ %>
                  
                   		<td><span class="badge badge-pending">Pending</span></td>
                  
                  <%}else if(s_check.equals("freeze")){ %>
                  
                   		<td><span class="badge badge-suspended">Freeze</span></td>
                  
                  <%}else{ %>
                  		<td><span class="badge badge-suspended">Rejected</span></td>
                  		
                  <% } %>
                  	<td>
	                   <form action="bank" method="POST">
	                  		<input type="hidden" name="account_freeze_num" value="<%=row.get("account_number") %>">
	                   		<button class="btn btn-warn btn-sm" name="action_freeze" value="freeze">❄ Freeze</button>
	                   		<button class="btn btn-success btn-sm" name="action_freeze" value="pending">❄ Unfreeze</button>
	                    </form>
                   </td>
                  </tr>
                  
				<% } } %>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- TRANSACTIONS -->
      <div class="section" id="sec-transactions">
        <div class="section-header">
          <div><h2>Transactions</h2><p>Full transaction ledger with filtering and export.</p></div>
          <button class="btn btn-primary">&#x21E9; Export</button>
        </div>
        <div class="tag-row">
          <div class="tag">All</div>
        </div>
        <div class="card">
          <div class="tbl-wrap">
            <table>
              <thead><tr><th>Txn ID</th><th>Account</th><th>Description</th><th>Amount</th><th>Type</th><th>Date</th><th>Status</th><th>Actions</th></tr></thead>
              <tbody>
               <%
                  	List<Map<String, String>> show_all_transactions = (List<Map<String, String>>) request.getAttribute("show_all_transactions");
                	if(show_all_transactions != null){
						for(Map<String, String> row : show_all_transactions){
						
				%>
						
                <tr>
                  <td style="font-family:var(--font-head);font-size:11px;color:var(--text3)"><%=row.get("txn_id") %></td>
                  <td><%=row.get("account_number") %></td>
                  <td><%=row.get("description") %></td>
                  <td style="font-weight:600">₹<%=row.get("amount") %></td>
                  
                  <%if(row.get("txn_type").equals("credit")){ %>
                  	<td><span class="badge badge-credit">Credit</span></td>
                  
                  <%}else{ %>
                  		<td><span class="badge badge-debit">Debit</span></td> 
                  <%} %>
                  
                  <td><%=row.get("txn_date") %></td>
                  
                  <%if(row.get("status").equals("pending")){ %>
                  
                  			<td><span class="btn btn-warn btn-sm"><%=row.get("status") %></span></td>
                  			<td>
                  				<form action="bank" method="POST">
	                  				<input type="hidden" name="account_tran_id" value="<%=row.get("txn_id")%>">
                  					<button class="btn btn-success btn-sm" name="action_tran_approve" value="settled">&#10003; Approve</button>
                  					<button class="btn btn-danger btn-sm" name="action_tran_approve" value="rejected">&#10060; Reject</button>
                  				</form>
                  		</td>
                  
                 
                  <%}else if(row.get("status").equals("settled")){ %>
                  			<td><span class="badge badge-active"><%=row.get("status") %></span></td>
		                	<td><button class="btn btn-ghost btn-sm" style="color:var(--green);" >&#10003; Approved</button></td>
                  			
                  	
               	  <%}else{ %>
		                  	<td><span class="badge badge-suspended" "><%=row.get("status") %></span></td>
		                	<td><button class="btn btn-danger btn-sm" style="color:var(--red);" >&#10060; Rejected</button></td>	
                  <%} %>   
                   
               </tr>
               
                  <%}} %>
               
                
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- LOANS -->
      <div class="section" id="sec-loans">
        <div class="section-header">
          <div><h2>Loan requests</h2><p>Review and sanction loan applications.</p></div>
        </div>
        <div class="card">
          <div class="tbl-wrap">
            <table>
              <thead><tr><th>Loan ID</th><th>Applicant</th><th>Type</th><th>Amount</th><th>Tenure</th><th>CIBIL</th><th>Status</th><th>Actions</th></tr></thead>
              <tbody>
                 <%
                  	List<Map<String, String>> show_all_loan_request = (List<Map<String, String>>) request.getAttribute("show_all_loan_request");
                	if(show_all_loan_request != null){
						for(Map<String, String> row : show_all_loan_request){
							
				%>
				
                <tr>
                  <td><%=row.get("loan_id")%></td>
                  <td><%=row.get("applicant_name")%></td>
                  <td><%=row.get("loan_type")%></td>
                  <td style="font-weight:600">₹<%=row.get("amount")%></td>
                  <td><%=row.get("tenure")%>yrs</td>
                  <td style="color:var(--green);font-weight:600"><%=row.get("cibil_score")%></td>
                  
                  <%if(row.get("status").equals("pending")){ %>
                  <td><span class="badge badge-pending">Pending</span></td>
                  
                  <td>
	                  <form action="bank" method="POST">
	                  		<input type="hidden" name="account_loan_id" value="<%=row.get("loan_id")%>">
		                  	<button class="btn btn-success btn-sm" name="action_loan" value="sanctioned">Sanction</button> 
		                  	<button class="btn btn-danger btn-sm"  name="action_loan" value="rejected">Reject</button>
		               </form>
                  </td>
                  <%}else if(row.get("status").equals("under review")){ %>
               
                
                	<td><span class="badge badge-review">Under review</span></td>
                  	<td><button class="btn btn-ghost btn-sm" >Wait for approval</button></td>
                  	
                	 <%}else if(row.get("status").equals("rejected")){ %>
              					 <td><span class="badge badge-suspended">Rejected</span></td>
	                  			<td><button class="btn btn-ghost btn-sm" style="color:var(--red);" >Rejected</button></td>
           			<%}else { %>

	                  <td><span class="badge badge-active">Sanctioned</span></td>
	                  <td><button class="btn btn-ghost btn-sm" style="color:var(--green);">Sanctioned</button></td>
                  <%} %>
                  
                   </tr> 
                   
               <%} } %>  
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- LOAN HISTORY -->
      <div class="section" id="sec-loan-history">
        <div class="section-header">
          <div><h2>Loan history</h2><p>All sanctioned and rejected loan applications.</p></div>
          <button class="btn btn-primary">&#x21E9; Export CSV</button>
        </div>
			<% 
				int loan_request_pending = Integer.parseInt( request.getAttribute("loan_request_pending").toString());
				int loan_request_sanctioned = Integer.parseInt(request.getAttribute("loan_request_sanctioned").toString());
				int loan_request_rejected = Integer.parseInt(request.getAttribute("loan_request_rejected").toString());
				int loan_money = Integer.parseInt(request.getAttribute("loan_money").toString());
			%>
       <div class="metrics" style="grid-template-columns:repeat(4,minmax(0,1fr));margin-bottom:20px">
          <div class="metric green"><div class="metric-glow"></div><div class="metric-label">Sanctioned</div>
          <div class="metric-val green"><%=loan_request_sanctioned %></div><div class="metric-sub">Approved loans</div></div>
          
          <div class="metric red"><div class="metric-glow"></div><div class="metric-label">Rejected</div>
          <div class="metric-val red"><%=loan_request_rejected %></div><div class="metric-sub">Declined loans</div></div>
          
          <div class="metric blue"><div class="metric-glow"></div><div class="metric-label">Total disbursed</div>
          <div class="metric-val blue">₹<%=loan_money%></div><div class="metric-sub">Sanctioned amount</div></div>
          
          <div class="metric amber"><div class="metric-glow"></div><div class="metric-label">Pending</div>
          <div class="metric-val amber"><%=loan_request_pending %></div><div class="metric-sub">Awaiting decision</div></div>
        </div>

        <div class="tag-row">
          <div class="tag">All</div>
         
        </div>

        <div class="card">
          <div class="tbl-wrap">
            <table>
              <thead>
                <tr><th>Loan ID</th><th>Applicant</th><th>Type</th><th>Amount</th><th>Tenure</th><th>CIBIL</th><th>Applied On</th><th>Decided On</th><th>Status</th><th>Action taken</th></tr>
              </thead>
              <tbody>
               <%
               		List<Map<String, String>> show_all_loan_history  = (List<Map<String, String>>) request.getAttribute("show_all_loan_history ");
                  	
                	if(show_all_loan_history  != null){
						for(Map<String, String> row : show_all_loan_history ){
								
								
				%>
                <tr>
                  <td style="font-family:var(--font-head);font-size:11px;color:var(--text3)"><%=row.get("loan_id")%></td>
                  <td style="font-weight:500;color:var(--text)"><%=row.get("applicant_name")%></td>
                  <td><%=row.get("loan_type")%></td>
                  <td style="font-weight:600">₹<%=row.get("amount")%></td>
                  <td><%=row.get("tenure")%> yrs</td>
                  <td style="color:var(--green);font-weight:600"><%=row.get("cibil_score")%></td>
                  <td style="color:var(--text2);font-size:12px"><%=row.get("applied_on")%></td>
                  
                  <%if(row.get("status").equals("pending")){ %>
		                  <td style="color:var(--text3)">—</td>
		                  <td><span class="badge badge-pending">Pending</span></td>
		                  <td style="color:var(--text3);font-size:12px">— Awaiting decision</td>
                	<%}else if(row.get("status").equals("under review")){ %>
                
	              		<td style="color:var(--text3)">—</td>
	                  	<td><span class="badge badge-review">Under review</span></td>
	                  	<td style="color:var(--text3);font-size:12px">— Awaiting decision</td>
          			<%}else if(row.get("status").equals("sanctioned")){ %>
          				<td style="color:var(--text3)"><%=row.get("decided_on")%></td>
	                  	<td><span class="badge badge-active">&#10003; Sanctioned</span></td>
	                  	<td style="color:var(--green);font-size:12px;font-weight:600">&#9989; Approved by Admin</td>
	                  
       				<%}else{ %>
       					<td style="color:var(--text3)"><%=row.get("decided_on")%></td>
	                  <td><span class="badge badge-suspended">&#x2715; Rejected</span></td>
	                  <td style="color:var(--red);font-size:12px;font-weight:600">&#10060; Rejected by Admin</td>
               		<%} %>
               
               
                </tr>
                <%}} %>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- EMPLOYEES -->
      <div class="section" id="sec-employees">
        <div class="section-header">
          <div><h2>Employee directory</h2><p>Manage staff accounts, roles and access levels.</p></div>
          <button class="btn btn-primary">+ New employee</button>
        </div>
        <div class="card">
          <div class="tbl-wrap">
            <table>
              <thead><tr><th>Emp ID</th><th>Name</th><th>Role</th><th>Login ID</th><th>Branch</th><th>Access</th><th>Status</th><th>Actions</th></tr></thead>
              <tbody>
               <%
                  	List<Map<String, String>> all_employee_show = (List<Map<String, String>>) request.getAttribute("all_employee_show");
                	if(all_employee_show != null){
						for(Map<String, String> row : all_employee_show){
							
				%>
              
                 <tr>
	                  <td style="font-family:var(--font-head);font-size:11px;color:var(--text3)"><%=row.get("employee_id") %></td>
	                  <td style="font-weight:500;color:var(--text)"><%=row.get("full_name") %></td>

	                   <%if(row.get("role").equals("Manager")){ %>
	                   
			                  <td><span class="badge badge-manager">Manager</span></td>
			                  
	                	<%}else if(row.get("role").equals("Administrator")){ %>
	                	
	                		 <td><span class="badge badge-admin">Administrator</span></td>
	
	          			<%}else { %>
	
	                   		<td><span class="badge badge-teller"><%=row.get("role") %></span></td>
	                   		
	                 	<%} %>

	                  <td style="color:var(--text3);font-size:12px"><%=row.get("login_id") %></td>
	                  <td><%=row.get("branch") %></td>
	                  <td style="font-size:12px"><%=row.get("access_level") %></td>
	                  
	                  <%if(row.get("status").equals("freeze")){ %>
	                  	<td><span class="badge badge-suspended"><%=row.get("status")%></span></td> 
	                  <%}else{ %>
	                  		<td><span class="badge badge-active"><%=row.get("status")%></span></td> 
	                  <%} %>
	                  
	                  
	                  
	                  <td>
	                  	<form action="bank" method="POST">
		                  	<input type="hidden" name="employee_id" value="<%=row.get("employee_id") %>">
		                   	<button class="btn btn-warn btn-sm" name="employee_action" value="freeze">❄ Freeze</button>
		                   	<button class="btn btn-success btn-sm" name="employee_action" value="active">❄ Unfreeze</button>
		                  </form>
		              </td>

                   </tr> 
                   <%}} %>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- CREATE EMPLOYEE -->
      <div class="section" id="sec-create-emp">
  <div class="section-header">
    <div>
      <h2>Create employee</h2>
      <p>Onboard a new staff member and assign login credentials.</p>
    </div>
  </div>

  <div class="card" style="max-width:640px">
    <div class="card-head">
      <span class="card-title">New employee details</span>
    </div>

    <!-- FORM START -->
    <form action="bank_emp_add" method="post">
      
      <div class="form-grid">
        <div class="form-group">
          <label class="form-label">First name</label>
          <input class="form-input" name="firstName" placeholder="e.g. Rahul">
        </div>

        <div class="form-group">
          <label class="form-label">Last name</label>
          <input  class="form-input" name="lastName" placeholder="e.g. Verma">
        </div>

        <div class="form-group">
          <label class="form-label">Enter password</label>
          <input class="form-input" name="password" placeholder="Enter password" >
        </div>

        <div class="form-group">
          <label class="form-label">Login ID</label>
          <input class="form-input" name="loginId" placeholder="Auto from name">
        </div>

        <div class="form-group">
          <label class="form-label">Role</label>
          <select class="form-select" name="role">
            <option value="Teller" >Teller</option>
            <option value="Manager" >Manager</option>
            <option value="Loan officer" >Loan officer</option>
            <option value="Administrator" >Administrator</option>
            <option value="Auditor" >Auditor</option>
          </select>
        </div>

        <div class="form-group">
          <label class="form-label">Branch</label>
          <select class="form-select" name="branch">
            <option value="Main Branch" >Main Branch</option>
            <option value="East Branch" >East Branch</option>
            <option value="West Branch" >West Branch</option>
            <option value="HQ" >HQ</option>
          </select>
        </div>

        <div class="form-group">
          <label class="form-label">Email</label>
          <input class="form-input" type="email" name="email" placeholder="emp@nexabank.in">
        </div>

        <div class="form-group">
          <label class="form-label">Mobile</label>
          <input class="form-input" name="mobile" placeholder="+91 XXXXX XXXXX">
        </div>

        <div class="form-group">
          <label class="form-label">Joining date</label>
          <input class="form-input" type="date" name="joiningDate" readonly style="opacity:.6">
        </div>

        <div class="form-group">
          <label class="form-label">Access level</label>
          <select class="form-select" name="accessLevel">
            <option value="Level 1" >Level 1 — Basic</option>
            <option value="Level 2" >Level 2 — Intermediate</option>
            <option value="Level 3" >Level 3 — Full access</option>
          </select>
        </div>
      </div>

      <div class="divider"></div>

      <div style="display:flex;gap:12px;align-items:center;flex-wrap:wrap">
        <button type="submit" class="btn btn-primary btn-lg">Create employee</button>
        
      </div>

    </form>
    <!-- FORM END -->

  </div>
</div>

    </div>
  </div>
</div>

<script src="js/script.js"></script>
<div id="toast"><span class="toast-dot"></span></div>

</body>
</html>




