<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <title>Document</title>
</head>

<body>
  <div class="container-fluid">
  <div class="row">

    <!-- ✅ FIXED SIDEBAR -->
    <div class="col-md-3 bg-dark text-white p-3 position-fixed top-0 start-0 min-vh-100">
      <h4 class="text-center">Student Panel</h4>
      <hr>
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
          <a class="nav-link text-white" href="#">Logout</a>
        </li>
      </ul>
    </div>

    <!--MAIN CONTENT (SHIFTED RIGHT) -->
    <div class="col-md-9 offset-md-3 p-4">

      <h3 class="mb-4 text-primary">${student_name}</h3>

      <div class="row">
        <div class="col-md-4">
          <div class="card text-center shadow">
            <div class="card-body">
              <h5>Total Courses</h5>
              <h3>6</h3>
            </div>
          </div>
        </div>

        <div class="col-md-4">
          <div class="card text-center shadow">
            <div class="card-body">
              <h5>Attendance</h5>
              <h3>85%</h3>
            </div>
          </div>
        </div>

        <div class="col-md-4">
          <div class="card text-center shadow">
            <div class="card-body">
              <h5>Results</h5>
              <h3>Pass</h3>
            </div>
          </div>
        </div>
      </div>

    </div>
  </div>
</div>


    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
        crossorigin="anonymous"></script>
</body>

</html>

