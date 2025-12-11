<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Student Profile</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-5">
  <div class="row justify-content-center">

    <div class="col-md-8">
      <div class="card shadow-lg">
        
        <div class="card-header bg-primary text-white text-center">
          <h3>Student Profile</h3>
        </div>

        <div class="card-body">
          <div class="row">
            
            <!-- Profile Image -->
            <div class="col-md-4 text-center">
              <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
                   class="img-fluid rounded-circle mb-3" width="120">
              <h5>${student.student_name}</h5>
             
            </div>

            <!-- Profile Details -->
            <div class="col-md-8">
              <table class="table table-bordered">
                <tr>
                  <th>Student ID</th>
                  <td>${student.student_id}</td>
                </tr>
                <tr>
                  <th>Email</th>
                  <td>${student.student_email}</td>
                </tr>
                <tr>
                  <th>Phone</th>
                  <td>${student.student_phone}</td>
                </tr>
                <tr>
                  <th>Standard</th>
                  <td>${student.student_standard }</td>
                </tr>
                <tr>
                  <th>Address</th>
                  <td>${student.student_address}</td>
                </tr>
              </table>
            </div>

          </div>
          
          <div class="text-center mt-4">
            <a href="student_dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
            <a href="student_edit.jsp" class="btn btn-success">Edit Profile</a>

          </div>

        </div>

      </div>
    </div>

  </div>
</div>

</body>
</html>
