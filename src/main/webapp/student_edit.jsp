<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <title>Edit Student Profile</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-5">
  <div class="row justify-content-center">

    <div class="col-md-8">
      <div class="card shadow-lg">
        
        <div class="card-header bg-success text-white text-center">
          <h3>Edit Student Profile</h3>
        </div>

        <div class="card-body">

         
          <form action="update-profile.jsp" method="post">

            <!-- Name -->
            <div class="mb-3">
              <label class="form-label">Student Name</label>
              <input type="text" name="student_name" class="form-control" value="Rahul Sharma" required>
            </div>

            <!-- Email & Phone -->
            <div class="row mb-3">
              <div class="col-md-6">
                <label class="form-label">Email</label>
                <input type="email" name="student_email" class="form-control" value="rahul@gmail.com" required>
              </div>
              <div class="col-md-6">
                <label class="form-label">Phone</label>
                <input type="text" name="student_phone" class="form-control" value="9876543210" required>
              </div>
            </div>

            

            <!-- Address -->
            <div class="mb-3">
              <label class="form-label">Address</label>
              <textarea name="student_address" class="form-control">Lucknow, Uttar Pradesh</textarea>
            </div>

            <!-- Buttons -->
            <div class="text-center">
              <button type="submit" class="btn btn-primary">Update Profile</button>
              <a href="student_profile.jsp" class="btn btn-secondary">Cancel</a>
            </div>

          </form>

        </div>

      </div>
    </div>

  </div>
</div>

</body>
</html>
