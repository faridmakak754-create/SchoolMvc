<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList,model.Student" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student Management System</title>

   
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container-fluid container-md mt-4">

    <!-- BACK BUTTON -->
    <div class="d-flex justify-content-start mb-3">
        <a href="AdminDashboard" class="btn btn-primary btn-sm">⬅ Back</a>
    </div>

    <h3 class="text-center mb-4">Student Management System</h3>

    <!-- SEARCH -->
    <form action="ViewStudent" method="get" class="mb-3">
        <div class="input-group">
            <input type="text" name="search" class="form-control" placeholder="Search student">
            <button class="btn btn-primary">Search</button>
        </div>
    </form>

    <!-- RESPONSIVE TABLE -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover table-sm bg-white align-middle">

            <thead class="table-dark text-nowrap">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Address</th>
                    <th>Standard</th>
                    <th>Status</th>
                    <th class="text-center">Action</th>
                </tr>
            </thead>

            <tbody>

<%
ArrayList<Student> list =
    (ArrayList<Student>) request.getAttribute("StudentList");

if (list != null && !list.isEmpty()) {
    for (Student s : list) {
%>

                <tr>
                    <td><%= s.getStudent_id() %></td>
                    <td class="text-nowrap"><%= s.getStudent_name() %></td>
                    <td><%= s.getStudent_email() %></td>
                    <td><%= s.getStudent_phone() %></td>
                    <td><%= s.getStudent_address() %></td>
                    <td><%= s.getStudent_standard() %></td>

                    <td>
                        <span class="badge
                            <%= "ACTIVE".equals(s.getStatus()) ? "bg-success" : "bg-danger" %>">
                            <%= s.getStatus() %>
                        </span>
                    </td>

                    <!-- ACTION BUTTONS -->
                    <td class="d-flex flex-column flex-md-row gap-1 justify-content-center">

                        <!-- EDIT -->
                        <button class="btn btn-warning btn-sm"
                                data-bs-toggle="modal"
                                data-bs-target="#editStudentModal<%= s.getStudent_id() %>">
                            Edit
                        </button>

                        <!-- DELETE -->
                        <form action="DeleteStudentServlet" method="post"
                              onsubmit="return confirm('Are you sure you want to delete this student?');">
                            <input type="hidden" name="student_id" value="<%= s.getStudent_id() %>">
                            <button type="submit" class="btn btn-danger btn-sm w-100">
                                Delete
                            </button>
                        </form>

                        <!-- BLOCK / UNBLOCK -->
                        <form action="BlockStudentServlet" method="post">
                            <input type="hidden" name="id" value="<%= s.getStudent_id() %>">
                            <input type="hidden" name="action"
                                   value="<%= "ACTIVE".equals(s.getStatus()) ? "block" : "unblock" %>">
                            <button class="btn btn-sm w-100
                                <%= "ACTIVE".equals(s.getStatus()) ? "btn-secondary" : "btn-success" %>">
                                <%= "ACTIVE".equals(s.getStatus()) ? "Block" : "Unblock" %>
                            </button>
                        </form>

                    </td>
                </tr>

                <!-- EDIT MODAL -->
                <div class="modal fade"
                     id="editStudentModal<%= s.getStudent_id() %>"
                     tabindex="-1">

                    <div class="modal-dialog modal-dialog-centered modal-fullscreen-sm-down">
                        <div class="modal-content">

                            <div class="modal-header bg-success text-white">
                                <h5 class="modal-title">Edit Student</h5>
                                <button type="button"
                                        class="btn-close btn-close-white"
                                        data-bs-dismiss="modal"></button>
                            </div>

                            <div class="modal-body">
                                <form action="StudentUpdateServlet" method="post">

                                    <input type="hidden" name="student_id"
                                           value="<%= s.getStudent_id() %>">

                                    <div class="mb-3">
                                        <label class="form-label">Student Name</label>
                                        <input type="text" name="student_name"
                                               class="form-control"
                                               value="<%= s.getStudent_name() %>" required>
                                    </div>

                                    <div class="row g-2 mb-3">
                                        <div class="col-12 col-md-6">
                                            <label>Email</label>
                                            <input type="email" name="student_email"
                                                   class="form-control"
                                                   value="<%= s.getStudent_email() %>">
                                        </div>

                                        <div class="col-12 col-md-6">
                                            <label>Phone</label>
                                            <input type="text" name="student_phone"
                                                   class="form-control"
                                                   value="<%= s.getStudent_phone() %>">
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label>Address</label>
                                        <textarea name="student_address"
                                                  class="form-control"
                                                  rows="3"><%= s.getStudent_address() %></textarea>
                                    </div>

                                    <div class="d-flex justify-content-end gap-2">
                                        <button type="submit" class="btn btn-primary">
                                            Update
                                        </button>
                                        <button type="button"
                                                class="btn btn-secondary"
                                                data-bs-dismiss="modal">
                                            Cancel
                                        </button>
                                    </div>

                                </form>
                            </div>

                        </div>
                    </div>
                </div>

<%
    }
} else {
%>

                <tr>
                    <td colspan="8" class="text-center text-danger">
                        No students found
                    </td>
                </tr>

<%
}
%>

            </tbody>
        </table>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
