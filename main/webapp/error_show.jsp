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
    <div class="alert-icon">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16" role="img" aria-label="Error:">
        <path d="M8.982 1.566a1.13 1.13 0 0 0-1.96 0L.165 13.233c-.457.778.091 1.767.98 1.767h13.713c.889 0 1.438-.99.98-1.767L8.982 1.566zM8 5c.535 0 .954.462.9.995l-.35 3.507a.552.552 0 0 1-1.1 0L7.1 5.995A.905.905 0 0 1 8 5zm.002 6a1 1 0 1 1 0 2 1 1 0 0 1 0-2z"/>
      </svg>
    </div>

    <!-- Message -->
    <div class="alert-content">
      <div class="alert-title">Operation Failed</div>
      <div class="alert-message">Data is not inserted. The record could not be saved to the database. Please verify the input and try again.</div>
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
