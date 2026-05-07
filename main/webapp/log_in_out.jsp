<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bank — Login</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Sans:ital,wght@0,300;0,400;0,500;1,300&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/log_in_out.css">
</head>
<body>

<div class="container">

  <!-- Logo -->
  <div class="card-top">
    <span class="logo-mark">Bank</span>
    <span class="logo-sub">Portal</span>
  </div>

  <!-- Tabs -->
  <div class="tabs">
    <button class="tab-btn active" onclick="openTab(event,'admin')">Administrator</button>
    <button class="tab-btn" onclick="openTab(event,'employee')">Employee</button>
  </div>

  <!-- Admin Login -->
	<form action="log_admin" method="post">
	
	  <div id="admin" class="form-section active">
	    <div class="form-title">Admin sign-in</div>
	    <div class="form-desc">Full system access — admin credentials required.</div>
	
	    <div class="form-group">
	      <label class="form-label">Username</label>
	      <input class="form-input" type="text" name="username" placeholder="Enter username">
	    </div>
	
	    <div class="form-group">
	      <label class="form-label">Password</label>
	      <input class="form-input" type="password" name="password" placeholder="Enter password">
	    </div>
	
	    <input type="hidden" name="role" value="admin">
	
	    <button class="login-btn" type="submit">Sign in →</button>
	    <p id="adminMsg" class="message"></p>
	  </div>
	
	</form>

  <!-- Employee Login -->
	 <form action="log_emp" method="post">
	
	  <div id="employee" class="form-section">
	    <div class="form-title">Employee sign-in</div>
	    <div class="form-desc">Staff portal — use your assigned credentials.</div>
	
	    <div class="form-group">
	      <label class="form-label">Username</label>
	      <input class="form-input" type="text" name="username" placeholder="Enter username">
	    </div>
	
	    <div class="form-group">
	      <label class="form-label">Password</label>
	      <input class="form-input" type="password" name="password" placeholder="Enter password">
	    </div>
	
	    <input type="hidden" name="role" value="employee">
	
	    <button class="login-btn" type="submit">Sign in →</button>
	    <p id="empMsg" class="message"></p>
	  </div>
	
	</form>


  

</div>

<script>
function openTab(evt, role) {
  document.querySelectorAll('.form-section').forEach(s => s.classList.remove('active'));
  document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
  document.getElementById(role).classList.add('active');
  evt.currentTarget.classList.add('active');
}


</script>

</body>
</html>
