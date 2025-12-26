<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Profile</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        .profile-card {
            border-radius: 15px;
            overflow: hidden;
        }
        .profile-header {
            background: linear-gradient(135deg, #0d6efd, #4e9cff);
        }
        .profile-img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border: 4px solid #fff;
            margin-top: -60px;
            background: #fff;
        }
        @media (max-width: 576px) {
            .profile-img {
                width: 100px;
                height: 100px;
                margin-top: -50px;
            }
        }
    </style>
</head>

<body class="bg-light">

<div class="container py-5">
    <div class="row justify-content-center">

        <div class="col-lg-8 col-md-10 col-12">
            <div class="card shadow profile-card">

                <!-- Header -->
                <div class="profile-header text-white text-center py-4">
                    <h4 class="mb-0">Student Profile</h4>
                </div>

                <!-- Body -->
                <div class="card-body">

                    <!-- Profile Image & Name -->
                    <div class="text-center">
                        <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
                             class="rounded-circle profile-img shadow"
                             alt="Profile Image">

                        <h5 class="mt-3 mb-1">${student.student_name}</h5>
                        <span class="text-muted">Student</span>
                    </div>

                    <!-- Profile Details -->
                    <div class="table-responsive mt-4">
                        <table class="table table-bordered align-middle">
                            <tbody>
                                <tr>
                                    <th class="bg-light w-40">Student ID</th>
                                    <td>${student.student_id}</td>
                                </tr>
                                <tr>
                                    <th class="bg-light">Email</th>
                                    <td>${student.student_email}</td>
                                </tr>
                                <tr>
                                    <th class="bg-light">Phone</th>
                                    <td>${student.student_phone}</td>
                                </tr>
                                <tr>
                                    <th class="bg-light">Standard</th>
                                    <td>${student.student_standard}</td>
                                </tr>
                                <tr>
                                    <th class="bg-light">Address</th>
                                    <td>${student.student_address}</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>

                    <!-- Buttons -->
                    <div class="d-flex justify-content-center gap-2 mt-4 flex-wrap">
                        <a href="student_dashboard.jsp" class="btn btn-outline-secondary px-4">
                            ← Back to Dashboard
                        </a>
                    </div>

                </div>

            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
