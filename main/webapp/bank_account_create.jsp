<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bank — Create Account</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Sans:ital,wght@0,300;0,400;0,500;1,300&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/bank_account_create.css">
</head>
<body>

<div class="wrap">
	<%
		String emp_combin_name = (String) request.getAttribute("emp_combin_name");
		String emp_full_name = (String) request.getAttribute("emp_full_name");
		String emp_role = (String) request.getAttribute("emp_role");
	%>
  <!-- Logo + Logout -->
  <div class="top-nav" style="max-width:520px;margin:0 auto 28px;">
    <div class="logo" style="text-align:left;margin-bottom:0">
      <span class="logo-mark">Bank</span>
      <span class="logo-sub">New Account Application</span>
    </div>
    <form action="log_out" method="post">
    <div class="user-info">
      <div class="user-avatar"><%=emp_combin_name %></div>
      <span class="user-name"><%=emp_full_name %></span>
      <button class="btn-logout" name="log_out" value="out">&#x2192; Logout</button>
    </div>
    </form>
  </div>

  <!-- Card -->
  <div class="card">
    <div class="card-head">
      <div class="card-title">Create Bank Account</div>
      <div class="card-sub">Fill in the details below to submit your account request.</div>
    </div>

    <div class="card-body">
    
      <form action="account_add" method="post">

        <!-- Personal Info -->
        <div class="sec-label">Personal Information</div>

        <div class="row" style="margin-bottom:12px">
          <div class="form-group no-mb">
            <label class="form-label">First Name</label>
            <input class="form-input" type="text" name="f_name" placeholder="e.g. Rahul" required>
          </div>
          <div class="form-group no-mb">
            <label class="form-label">Last Name</label>
            <input class="form-input" type="text" name="l_name" placeholder="e.g. Verma" required>
          </div>
        </div>

        <div class="row" style="margin-bottom:12px">
          <div class="form-group no-mb">
            <label class="form-label">Date of Birth</label>
            <input class="form-input" name="date" type="date" required>
          </div>
          <div class="form-group no-mb">
            <label class="form-label">Gender</label>
            <select name="gender" class="form-select" required>
              <option value="">Select gender</option>
              <option>Male</option>
              <option>Female</option>
              <option>Other</option>
            </select>
          </div>
          <div class="form-group no-mb">
            <label class="form-label">Branch</label>
            <select name="branch" class="form-select" required>
              <option value="">Select Branch</option>
              <option>BWN</option>
            </select>
          </div>
           <div class="form-group no-mb">
            <label class="form-label">Account Type</label>
            <select name="account_type" class="form-select" required>
              <option value="">Select type</option>
              <option>Savings</option>
              <option>Salary</option>
              <option>Current</option>
            </select>
          </div>
        </div>

        <!-- Contact -->
        <div class="sec-label">Contact Details</div>

        <div class="form-group">
          <label class="form-label">Account Tag</label>
          <input class="form-input" type="text" name="user_name" placeholder="@username" required>
        </div>

        <div class="form-group">
          <label class="form-label">Email Address</label>
          <input class="form-input" type="email" name="email" placeholder="you@example.com" required>
        </div>

        <div class="form-group">
          <label class="form-label">Phone Number</label>
          <input class="form-input" type="tel" name="tel_num" placeholder="+91 XXXXX XXXXX" required>
        </div>

        <div class="form-group">
          <label class="form-label">Address</label>
          <input class="form-input" type="text" name="address" placeholder="Full residential address" required>
        </div>

        <!-- Identity -->
        <div class="sec-label">Identity Verification</div>

        <div class="row" style="margin-bottom:0">
          <div class="form-group no-mb">
            <label class="form-label">ID Type</label>
            <select name="id_type" class="form-select" required>
              <option value="">Select ID type</option>
              <option>Aadhaar</option>
              <option>PAN</option>
              <option>Passport</option>
              <option>Voter ID</option>
            </select>
          </div>
          <div class="form-group no-mb">
            <label class="form-label">ID Number</label>
            <input class="form-input" type="text"  name="id_num" placeholder="Enter ID number" required>
          </div>
        </div>

        <div style="margin-top:22px">
          <button class="submit-btn" type="submit">Submit Request →</button>
        </div>

      </form>
    </div>

  </div>

</div>
</body>
</html>
