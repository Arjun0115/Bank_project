<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bank — Notice</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;500;600;700;800&family=DM+Sans:ital,wght@0,300;0,400;0,500;1,300&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/error.css">
</head>
<body>

<!-- Logo -->
<div class="logo">
  <span class="logo-mark">Bank</span>
  <span class="logo-sub">System Notice</span>
</div>

<!-- Alert Card -->
<div class="alert-card" role="alert">

  <div class="alert-body">
    <!-- Icon -->
    

    <!-- Message -->
    <div class="alert-content">
  	<div class="alert-title" style="color:green;">Operation Successful</div>
	  <div class="alert-message" style="color:green;">
	    Data is inserted. The record saved to the database.
	  </div>
	</div>
  </div>

  <!-- Footer -->
  <div class="alert-footer">
    <span class="alert-footer-label">Error · Database</span>
    <div class="btn-group">
      <a href="javascript:history.back()" class="btn btn-ghost">← Go back</a>
    </div>
  </div>

</div>

<!-- Status bar -->
<div class="status-bar">
  <span class="status-dot"></span>
  All systems operational
</div>

</body>
</html>
