<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
    integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">
	<link rel="stylesheet" href="css/style.css">
    <style>
        

/*TOP STRIP */
.top-strip {
  background: #5a3a00;
  font-size: 14px;
}

.top-social a {
  color: white;
  margin-left: 12px;
  font-size: 15px;
  transition: 0.3s;
}

.top-social a:hover {
  color: #f4c430;
}

/* ✅ NAVBAR */
.navbar .nav-link {
  font-weight: 600;
  color: #000;
}

.navbar .nav-link:hover {
  color: #f4c430;
}

/* ✅ LOGIN BUTTON */
.login-btn {
  background: #f4c430;
  color: #000;
  font-weight: bold;
  padding: 8px 22px;
  border-radius: 30px;
  transition: 0.3s;
}

.login-btn:hover {
  background: #000;
  color: #fff;
}

.footer-section {
  background: #1c1c1c;
  color: #fff;
  padding: 50px 0 20px;

}

.footer-title {
  color: #f4c430;
  margin-bottom: 15px;
  font-weight: bold;
}

.footer-links {
  list-style: none;
  padding: 0;
}

.footer-links li {
  margin-bottom: 8px;
}

.footer-links a {
  color: #ddd;
  text-decoration: none;
}

.footer-links a:hover {
  color: #f4c430;
}

.footer-section p {
  color: #ccc;
}

.footer-social a {
  display: inline-block;
  width: 35px;
  height: 35px;
  background: #333;
  color: #fff;
  text-align: center;
  line-height: 35px;
  border-radius: 50%;
  margin-right: 8px;
  transition: 0.3s;
}

.footer-social a:hover {
  background: #f4c430;
  color: #000;
}

.footer-bottom {
  border-top: 1px solid #333;
  padding-top: 15px;
  color: #aaa;
  font-size: 14px;
}


    </style>
</head>
<body>
     <!-- Nabvar -->
<div class="top-strip py-2">
  <div class="container d-flex justify-content-between align-items-center text-white">

    <!-- Left Contact Info -->
    <div class="top-contact">
      <span class="me-3">
        <i class="fa-solid fa-phone"></i> +91 8119934105
      </span>
      <span>
        <i class="fa-solid fa-envelope"></i> info@fdkhanzmanipur.in
      </span>
    </div>

    <!-- Right Social Icons -->
    <div class="top-social">
      <a href="#"><i class="fa-brands fa-facebook-f"></i></a>
      <a href="#"><i class="fa-brands fa-twitter"></i></a>
      <a href="#"><i class="fa-brands fa-instagram"></i></a>
      <a href="#"><i class="fa-brands fa-linkedin-in"></i></a>
    </div>

  </div>
</div>

<nav class="navbar navbar-expand-lg bg-white shadow-sm mb-4">
  <div class="container">

    <!-- ✅ LOGO -->
    <a class="navbar-brand" href="#">
      <img src="photo/download.png" alt="logo" height="50">
    </a>

    <!-- ✅ MOBILE TOGGLE -->
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- ✅ MENU -->
    <div class="collapse navbar-collapse" id="mainNav">
      <ul class="navbar-nav mx-auto mb-2 mb-lg-0 gap-lg-4">

        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="index.jsp">Home</a>
        </li>

        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">About</a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="#">Our School</a></li>
            <li><a class="dropdown-item" href="#">Mission & Vision</a></li>
          </ul>
        </li>

        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">Academics</a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="#">Pre School</a></li>
            <li><a class="dropdown-item" href="#">Primary</a></li>
            <li><a class="dropdown-item" href="#">High School</a></li>
          </ul>
        </li>

        <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">Admission</a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="student_registration.jsp">Apply Now</a></li>
            <li><a class="dropdown-item" href="#">Eligibility</a></li>
          </ul>
        </li>

       
        <li class="nav-item">
          <a class="nav-link" href="#">Contact</a>
        </li>

      </ul>

      <!-- ✅ LOGIN BUTTON -->
      <a href="student_login.jsp" class="btn login-btn bg-primary  me-3" style="color: aliceblue;">Student Login</a>
      <a href="login.html" class="btn login-btn bg-danger"  style="color: aliceblue;"> Teacher Login</a>

    </div>
  </div>
</nav>





