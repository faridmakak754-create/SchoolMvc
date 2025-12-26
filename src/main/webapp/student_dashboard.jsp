<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!-- ==== SESSION CHHECK ==== -->
<%
if(session.getAttribute("student_id") == null) {
    response.sendRedirect("student_login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* Desktop sidebar */
.sidebar-desktop {
    width: 250px;
    position: fixed;
    top: 0;
    left: 0;
    height: 100vh;
}

/* Main content spacing for desktop */
@media (min-width: 768px) {
    .content {
        margin-left: 250px;
    }
}
</style>
</head>

<body class="bg-light">
<!-- ======= CLEAR CACHE ====== -->
   <% response.setHeader("Cache-control","no-cache,no-store,must-revalidate");
        if(session.getAttribute("student_id")==null)
    {
    response.sendRedirect("index.jsp");
    }
    %>


<!-- ===== MOBILE NAVBAR ===== -->
<nav class="navbar navbar-light bg-white shadow-sm d-md-none">
    <div class="container-fluid">
        <button class="btn btn-outline-primary" data-bs-toggle="offcanvas" data-bs-target="#mobileSidebar">
            ☰
        </button>
        <span class="navbar-brand mb-0 h6">Student Panel</span>
    </div>
</nav>

<!-- ===== DESKTOP SIDEBAR ===== -->
<div class="sidebar-desktop bg-dark text-white p-3 d-none d-md-block">
    <h5 class="text-center">Student Panel</h5>
    <hr>
    <ul class="nav flex-column">
        <li class="nav-item"><a class="nav-link text-white" href="#">Dashboard</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="StudentProfileServlet">My Profile</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="#">Courses</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="#">Results</a></li>
        <li class="nav-item"><a class="nav-link text-white" href="#">Logout</a></li>
    </ul>
</div>

<!-- ===== MOBILE SIDEBAR (OFFCANVAS) ===== -->
<div class="offcanvas offcanvas-start bg-dark text-white"
     id="mobileSidebar" style="width:260px">

  <div class="offcanvas-header border-bottom border-secondary">
    <h5>Student Panel</h5>
    <button class="btn-close btn-close-white" data-bs-dismiss="offcanvas"></button>
  </div>

  <div class="offcanvas-body">
    <ul class="nav flex-column">
      <li class="nav-item">
        <a class="nav-link text-white" href="#">Dashboard</a>
      </li>
      <li class="nav-item">
        <a class="nav-link text-white" href="StudentProfileServlet">My Profile</a>
      </li>
      <li class="nav-item">
        <a class="nav-link text-white" href="#">Courses</a>
      </li>
      <li class="nav-item">
        <a class="nav-link text-white" href="#">Results</a>
      </li>
      <li class="nav-item">
        <a class="nav-link text-danger" href="LogoutServlet">Logout</a>
      </li>
    </ul>
  </div>
</div>


<!-- ===== MAIN CONTENT ===== -->
<div class="content p-4">
    <h4 class="text-primary mb-4">${student_name}</h4>

    <div class="row g-3">
        <div class="col-md-4">
            <div class="card text-center shadow-sm">
                <div class="card-body">
                    <h6>Total Courses</h6>
                    <h3>6</h3>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card text-center shadow-sm">
                <div class="card-body">
                    <h6>Attendance</h6>
                    <h3>85%</h3>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card text-center shadow-sm">
                <div class="card-body">
                    <h6>Result</h6>
                    <h3 class="text-success">Pass</h3>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
