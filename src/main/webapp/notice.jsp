<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*, model.Notice" %>
<!DOCTYPE html>
<html>
<head>
  <title>Notice Management</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    .notice-textarea { white-space: pre-wrap; }
    @media (max-width: 576px) {
      .action-btns { display: flex; flex-direction: column; gap: 6px; }
    }
  </style>
</head>
<body class="bg-light">
<div class="container-fluid container-md mt-4">

  <!-- HEADER -->
  <div class="row mb-3 align-items-center">
    <div class="col-12 col-md-4 mb-2">
     <a href="AdminDashboard" class="btn btn-primary btn-sm">
  ← Back
</a>

    </div>
    <div class="col-12 col-md-4 text-center mb-2">
      <h4 class="mb-0">Notice Management</h4>
    </div>
    <div class="col-12 col-md-4 text-md-end">
      <button class="btn btn-success w-100 w-md-auto"
              data-bs-toggle="modal" data-bs-target="#addNoticeModal">
        + Add Notice
      </button>
    </div>
  </div>

  <!-- TABLE -->
  <div class="card shadow-sm">
    <div class="card-body table-responsive">
      <table class="table table-bordered table-hover align-middle">
        <thead class="table-dark">
          <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Date</th>
            <th>For</th>
            <th>Status</th>
            <th class="text-center">Actions</th>
          </tr>
        </thead>

        <tbody>
        <%
          List<Notice> noticeList = (List<Notice>) request.getAttribute("noticeList");
          if (noticeList != null && !noticeList.isEmpty()) {
            for (Notice n : noticeList) {
        %>
          <tr>
            <td><%= n.getNotice_id() %></td>
            <td><%= n.getNotice_title() %></td>
            <td><%= n.getNotice_date() %></td>
            <td><%= n.getNotice_for() %></td>
            <td>
              <span class="badge <%= "ACTIVE".equals(n.getStatus()) ? "bg-success" : "bg-danger" %>">
                <%= n.getStatus() %>
              </span>
            </td>
            <td class="text-center">
              <div class="action-btns">
                <button class="btn btn-warning btn-sm"
                        data-bs-toggle="modal"
                        data-bs-target="#editNoticeModal<%= n.getNotice_id() %>">
                  Edit
                </button>

               <form action="DeleteNoticeServlet" method="post" onsubmit="return confirm('Delete this notice?');" class="d-inline">
  <input type="hidden" name="notice_id" value="<%= n.getNotice_id() %>">
  <button type="submit" class="btn btn-danger btn-sm">
    Delete
  </button>
</form>

              </div>
            </td>
          </tr>

          <!-- ==================== Edit Notice Modal ==================== -->
          <div class="modal fade" id="editNoticeModal<%= n.getNotice_id() %>" tabindex="-1">
            <div class="modal-dialog modal-lg modal-dialog-centered">
              <div class="modal-content">
                <div class="modal-header bg-warning text-white">
                  <h5 class="modal-title">Edit Notice</h5>
                  <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                  <form action="UpdateNoticeServlet" method="post">
                    <input type="hidden" name="notice_id" value="<%= n.getNotice_id() %>">

                    <div class="mb-3">
                      <label class="form-label">Title</label>
                      <input type="text" name="notice_title" class="form-control"
                             value="<%= n.getNotice_title() %>" required>
                    </div>

                    <div class="mb-3">
                      <label class="form-label">Date</label>
                      <input type="date" name="notice_date" class="form-control"
                             value="<%= n.getNotice_date() %>" required>
                    </div>

                    <div class="mb-3">
                      <label class="form-label">Content</label>
                      <textarea name="notice_content" class="form-control notice-textarea"
                                rows="4" required><%= n.getNotice_content() %></textarea>
                    </div>

                    <div class="mb-3">
                      <label class="form-label">Notice For</label>
                      <select name="notice_for" class="form-select">
                        <option <%= "All".equals(n.getNotice_for()) ? "selected" : "" %>>All</option>
                        <option <%= "Students".equals(n.getNotice_for()) ? "selected" : "" %>>Students</option>
                        <option <%= "Teachers".equals(n.getNotice_for()) ? "selected" : "" %>>Teachers</option>
                        <option <%= "Parents".equals(n.getNotice_for()) ? "selected" : "" %>>Parents</option>
                      </select>
                    </div>

                    <div class="mb-3">
                      <label class="form-label">Status</label>
                      <select name="status" class="form-select">
                        <option value="ACTIVE" <%= "ACTIVE".equals(n.getStatus()) ? "selected" : "" %>>Active</option>
                        <option value="INACTIVE" <%= "INACTIVE".equals(n.getStatus()) ? "selected" : "" %>>Inactive</option>
                      </select>
                    </div>

                    <div class="text-end">
                      <button type="submit" class="btn btn-primary">Update</button>
                      <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    </div>
                  </form>
                </div>
              </div>
            </div>
          </div>

        <% } } else { %>
          <tr>
            <td colspan="6" class="text-center text-muted">No notices found</td>
          </tr>
        <% } %>
        </tbody>
      </table>

    </div>
  </div>

</div>

<!-- ==================== Add Notice Modal ==================== -->
<div class="modal fade" id="addNoticeModal" tabindex="-1">
  <div class="modal-dialog modal-lg modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header bg-success text-white">
        <h5 class="modal-title">Add Notice</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <form action="AddNoticeServlet" method="post">
          <div class="mb-3">
            <label class="form-label">Title</label>
            <input type="text" name="notice_title" class="form-control" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Date</label>
            <input type="date" name="notice_date" class="form-control" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Content</label>
            <textarea name="notice_content" class="form-control notice-textarea" rows="4" required></textarea>
          </div>
          <div class="mb-3">
            <label class="form-label">Notice For</label>
            <select name="notice_for" class="form-select">
              <option>All</option>
              <option>Students</option>
              <option>Teachers</option>
              <option>Parents</option>
            </select>
          </div>
          <div class="mb-3">
            <label class="form-label">Status</label>
            <select name="status" class="form-select">
              <option value="ACTIVE">Active</option>
              <option value="INACTIVE">Inactive</option>
            </select>
          </div>
          <div class="text-end">
            <button type="submit" class="btn btn-success">Add Notice</button>
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
