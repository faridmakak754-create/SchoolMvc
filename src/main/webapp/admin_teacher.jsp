<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList,model.Teacher" %>
<%@ page import="java.text.SimpleDateFormat, java.util.Date" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Teacher Management System</title>

    <!-- REQUIRED FOR MOBILE -->
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container-fluid container-md mt-4">

    <!-- TOP BAR -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-3">
        <a href="AdminDashboard" class="btn btn-primary btn-sm">⬅ Back</a>

        <button class="btn btn-primary btn-sm"
                data-bs-toggle="modal"
                data-bs-target="#addTeacherModal">
            + Add Teacher
        </button>
    </div>

    <h3 class="text-center mb-4">Teacher Management System</h3>

    <!-- SEARCH -->
    <form action="ViewTeacher" method="get" class="mb-3">
        <div class="input-group">
            <input type="text" name="search" class="form-control" placeholder="Search teacher">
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
                    <th>Gender</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Subject</th>
                    <th>Join Date</th>
                    <th>Status</th>
                    <th class="text-center">Action</th>
                </tr>
            </thead>

            <tbody>

<%
ArrayList<Teacher> list =
    (ArrayList<Teacher>) request.getAttribute("TeacherList");

if (list != null && !list.isEmpty()) {
    for (Teacher t : list) {

        String rawTime = t.getCreatedAt();
        String formattedTime = "";

        try {
            SimpleDateFormat dbFormat =
                    new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            Date date = dbFormat.parse(rawTime);

            SimpleDateFormat displayFormat =
                    new SimpleDateFormat("dd MMM yyyy, hh:mm a");
            formattedTime = displayFormat.format(date);
        } catch (Exception e) {
            formattedTime = rawTime;
        }
%>

                <tr>
                    <td><%= t.getTeacher_id() %></td>
                    <td class="text-nowrap"><%= t.getTeacher_name() %></td>
                    <td><%= t.getTeacher_gender() %></td>
                    <td><%= t.getTeacher_email() %></td>
                    <td><%= t.getTeacher_phone() %></td>
                    <td><%= t.getTeacher_subject() %></td>
                    <td class="text-nowrap"><%= formattedTime %></td>

                    <!-- STATUS -->
                    <td>
                        <span class="badge
                            <%= "ACTIVE".equals(t.getTeacher_status())
                                ? "bg-success" : "bg-danger" %>">
                            <%= t.getTeacher_status() %>
                        </span>
                    </td>

                    <!-- ACTION BUTTONS -->
                    <td class="d-flex flex-column flex-md-row gap-1 justify-content-center">

                        <!-- EDIT -->
                        <button class="btn btn-warning btn-sm"
                                data-bs-toggle="modal"
                                data-bs-target="#editTeacherModal<%= t.getTeacher_id() %>">
                            Edit
                        </button>

                        <!-- DELETE -->
                        <form action="DeleteTeacherServlet" method="post"
                              onsubmit="return confirm('Are you sure you want to delete this teacher?');">
                            <input type="hidden" name="teacher_id"
                                   value="<%= t.getTeacher_id() %>">
                            <button type="submit"
                                    class="btn btn-danger btn-sm w-100">
                                Delete
                            </button>
                        </form>

                        <!-- BLOCK / UNBLOCK -->
                        <form action="BlockTeacherServlet" method="post">
                            <input type="hidden" name="id"
                                   value="<%= t.getTeacher_id() %>">
                            <input type="hidden" name="action"
                                   value="<%= "ACTIVE".equals(t.getTeacher_status())
                                       ? "block" : "unblock" %>">
                            <button class="btn btn-sm w-100
                                <%= "ACTIVE".equals(t.getTeacher_status())
                                    ? "btn-secondary" : "btn-success" %>">
                                <%= "ACTIVE".equals(t.getTeacher_status())
                                    ? "Block" : "Unblock" %>
                            </button>
                        </form>

                    </td>
                </tr>

                <!-- EDIT MODAL -->
                <div class="modal fade"
                     id="editTeacherModal<%= t.getTeacher_id() %>"
                     tabindex="-1">

                    <div class="modal-dialog modal-dialog-centered modal-fullscreen-sm-down">
                        <div class="modal-content">

                            <div class="modal-header bg-success text-white">
                                <h5 class="modal-title">Edit Teacher</h5>
                                <button type="button"
                                        class="btn-close btn-close-white"
                                        data-bs-dismiss="modal"></button>
                            </div>

                            <div class="modal-body">
                                <form action="TeacherUpdateServlet" method="post">

                                    <input type="hidden" name="teacher_id"
                                           value="<%= t.getTeacher_id() %>">

                                    <div class="mb-3">
                                        <label>Name</label>
                                        <input type="text"
                                               name="teacher_name"
                                               class="form-control"
                                               value="<%= t.getTeacher_name() %>"
                                               required>
                                    </div>

                                    <div class="row g-2 mb-3">
                                        <div class="col-12 col-md-6">
                                            <label>Email</label>
                                            <input type="email"
                                                   name="teacher_email"
                                                   class="form-control"
                                                   value="<%= t.getTeacher_email() %>">
                                        </div>

                                        <div class="col-12 col-md-6">
                                            <label>Phone</label>
                                            <input type="text"
                                                   name="teacher_phone"
                                                   class="form-control"
                                                   value="<%= t.getTeacher_phone() %>">
                                        </div>
                                    </div>

                                    <div class="mb-3">
                                        <label>Subject</label>
                                        <textarea name="teacher_subject"
                                                  class="form-control"
                                                  rows="3"><%= t.getTeacher_subject() %></textarea>
                                    </div>

                                    <div class="d-flex justify-content-end gap-2">
                                        <button type="submit"
                                                class="btn btn-primary">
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
                    <td colspan="9" class="text-center text-danger">
                        No teachers found
                    </td>
                </tr>

<%
}
%>

            </tbody>
        </table>
    </div>
</div>

<!-- ADD TEACHER MODAL -->
<div class="modal fade" id="addTeacherModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-fullscreen-sm-down">
        <div class="modal-content">

            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">Add Teacher</h5>
                <button type="button"
                        class="btn-close btn-close-white"
                        data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <form action="AddTeacherServlet" method="post">

                    <div class="mb-3">
                        <label>Teacher Name</label>
                        <input type="text"
                               name="teacher_name"
                               class="form-control" required>
                    </div>

                    <div class="mb-3">
                        <label>Gender</label>
                        <select name="teacher_gender"
                                class="form-select" required>
                            <option value="">Select</option>
                            <option>Male</option>
                            <option>Female</option>
                            <option>Other</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <label>Email</label>
                        <input type="email"
                               name="teacher_email"
                               class="form-control">
                    </div>

                    <div class="mb-3">
                        <label>Phone</label>
                        <input type="text"
                               name="teacher_phone"
                               class="form-control">
                    </div>

                    <div class="mb-3">
                        <label>Subject</label>
                        <input type="text"
                               name="teacher_subject"
                               class="form-control">
                    </div>

                    <div class="d-flex justify-content-end gap-2">
                        <button type="submit"
                                class="btn btn-success">
                            Save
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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
