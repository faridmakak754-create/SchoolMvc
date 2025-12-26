<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.NoticeDao, model.Notice, java.util.List" %>
<%
    // Fetch all active notices, newest first
    NoticeDao dao = new NoticeDao();
    List<Notice> noticeList = dao.getAllActiveNoticesDesc(); 
%>


<%@ include file="header.jsp" %>
<link rel="stylesheet" href="css/style.css">
  <!-- scroll text  -->
  <div class="container">
    <div class="alert alert-primary marquee-box" style="margin-bottom:5px">
      <span class="marquee-text">
        <a href=""> Admission open Register Now 2026-27<img src="photo/new1.gif"> || First Come First Serve|| Limited Seat
          With 20% Offer</a>
      </span>
    </div>
  </div>
  
  <!-- Slide Image -->
  <div id="carouselExampleDark" class="carousel carousel-dark slide">
    <div class="carousel-indicators">
      <button type="button" data-bs-target="#carouselExampleDark" data-bs-slide-to="0" class="active"
        aria-current="true" aria-label="Slide 1"></button>
      <button type="button" data-bs-target="#carouselExampleDark" data-bs-slide-to="1" aria-label="Slide 2"></button>
      <button type="button" data-bs-target="#carouselExampleDark" data-bs-slide-to="2" aria-label="Slide 3"></button>
    </div>
    <div class="carousel-inner">
      <div class="carousel-item active" data-bs-interval="10000">
        <img src="photo/1.jpg" class="d-block w-100 p-2" alt="...">
        <div class="carousel-caption d-none d-md-block">
          <h5>Classroom</h5>
          <p>The classroom is a quiet place where students learn, read, and grow every day.</p>
        </div>
      </div>
      <div class="carousel-item" data-bs-interval="2000">
        <img src="photo/2.jpg" class="d-block w-100" alt="...">
        <div class="carousel-caption d-none d-md-block">
          <h5>School Ground</h5>
          <p>The school ground is a large open area where students play games and enjoy physical activities.</p>
        </div>
      </div>
      <div class="carousel-item">
        <img src="photo/3.jpg" class="d-block w-100" alt="...">
        <div class="carousel-caption d-none d-md-block">
          <h5>Laboratory</h5>
          <p>The laboratory is a special room where students perform experiments and learn science practically.</p>
        </div>
      </div>
    </div>
    <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleDark" data-bs-slide="prev">
      <span class="carousel-control-prev-icon" aria-hidden="true"></span>
      <span class="visually-hidden">Previous</span>
    </button>
    <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleDark" data-bs-slide="next">
      <span class="carousel-control-next-icon" aria-hidden="true"></span>
      <span class="visually-hidden">Next</span>
    </button>
  </div>

  <!-- card -->
   <div class="container-fluid my-5">
  <div class="row text-center text-white g-0">

    <!-- Pre-School -->
    <div class="col-md-3 box box1">
      <div class="icon-circle bg-danger">
        <i class="fa-solid fa-clock"></i>
      </div>
      <h4>Pre-School</h4>
      <p>Learning space offering early childhood education. A perfect place for Kindergarten.</p>
      <a href="#" class="btn btn-warning rounded-pill">LEARN MORE</a>
    </div>

    <!-- After School -->
    <div class="col-md-3 box box2">
      <div class="icon-circle bg-warning">
        <i class="fa-solid fa-house"></i>
      </div>
      <h4>After School</h4>
      <p>A focus on helping students with school work but can be beneficial in other ways.</p>
      <a href="#" class="btn btn-info rounded-pill">LEARN MORE</a>
    </div>

    <!-- Play Group -->
    <div class="col-md-3 box box3">
      <div class="icon-circle bg-success">
        <i class="fa-solid fa-trophy"></i>
      </div>
      <h4>Play Group</h4>
      <p>Session where caregivers & children meet together in a relaxed environment.</p>
      <a href="#" class="btn btn-danger rounded-pill">LEARN MORE</a>
    </div>

    <!-- Prospectus -->
    <div class="col-md-3 box box4">
      <div class="icon-circle bg-danger">
        <i class="fa-solid fa-file"></i>
      </div>
      <h4>PROSPECTUS - 2023</h4>
      <p>Download Our Latest Prospectus 2023.</p>
      <a href="#" class="btn btn-success rounded-pill">Download !!</a>
    </div>

  </div>
</div>



<!-- Welcome -->

<div class="container my-5">
  <div class="row align-items-center">

    <!--  LEFT IMAGE -->
    <div class="col-md-6 mb-4 mb-md-0">
      <img src="photo/5.jpg" class="img-fluid rounded shadow" alt="Students">
    </div>

    <!--  RIGHT CONTENT -->
    <div class="col-md-6">
      <h2 class="welcome-title">
        Welcome to Learning Towards Excellence
      </h2>

      <p class="mt-3">
        We are part of the whole education system in the state and we are going to give a lion share of supporting and promoting the quality based education system without compromising any communities’ faith.
      </p>

      <p>
        MCS offers the young generation to mold the future of our country, in addition to Holistic Education, Innovative Learning and Creative Research that can correspond to the current technological and global scientific progress, along with well-rounded education which has balance between practice and theories.
      </p>

      <a href="#" class="btn discover-btn mt-3 bg-danger">DISCOVER MORE</a>
    </div>

  </div>
</div>


<div class="stats-bg py-5">
  <div class="container">
    <div class="row text-center justify-content-center">

      <!-- Students -->
      <div class="col-md-3 col-6 mb-4">
        <div class="diamond d1">
          <h2>852</h2>
        </div>
        <p class="stat-text">Students</p>
      </div>

      <!-- Teachers -->
      <div class="col-md-3 col-6 mb-4">
        <div class="diamond d2">
          <h2>25</h2>
        </div>
        <p class="stat-text">Teachers</p>
      </div>

      <!-- Class Rooms -->
      <div class="col-md-3 col-6 mb-4">
        <div class="diamond d3">
          <h2>32</h2>
        </div>
        <p class="stat-text">Class Rooms</p>
      </div>

      <!-- Van/Bus -->
      <div class="col-md-3 col-6 mb-4">
        <div class="diamond d4">
          <h2>10</h2>
        </div>
        <p class="stat-text">Van/Bus</p>
      </div>

    </div>
  </div>
</div>



 <div class="container my-5">
  <!-- Row with Notice + Download -->
  <div class="row g-4">

    <!-- ===== NOTICE SECTION ===== -->
    <div class="col-md-6">
      <div class="card shadow">
        <div class="card-header bg-primary text-white text-center">
          <h5 class="mb-0">Latest Notices</h5>
        </div>
        <div class="card-body">
          <marquee direction="up" height="200px" scrollamount="2"
                   onmouseover="this.stop()" onmouseout="this.start()">
            <ul class="list-unstyled mb-0">
              <% if (noticeList != null && !noticeList.isEmpty()) {
                   int i = 0;
                   for (Notice n : noticeList) { i++; %>
              <li class="mb-2">
                <a href="#" class="text-decoration-none"
                   data-bs-toggle="modal"
                   data-bs-target="#noticeModal<%= n.getNotice_id() %>">
                  🔔 <%= n.getNotice_title() %>
                  <% if (i == 1) { %>
                    <span class="badge bg-danger ms-2">NEW</span>
                  <% } %><br>
                  <small class="text-muted">📅 <%= n.getNotice_date() %></small>
                </a>
              </li>
              <% } } else { %>
              <li class="text-muted">No notices available</li>
              <% } %>
            </ul>
          </marquee>
        </div>
      </div>
    </div>
    
    <%-- ========================== MODALS ========================== --%>
<%
if (noticeList != null) {
    for (Notice n : noticeList) {
%>
<div class="modal fade" id="noticeModal<%= n.getNotice_id() %>" tabindex="-1">
  <div class="modal-dialog modal-lg modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header bg-primary text-white">
        <h5 class="modal-title"><%= n.getNotice_title() %></h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <p class="text-muted">📅 <%= n.getNotice_date() %></p>
        <p><%= n.getNotice_content() %></p>
      </div>
      <div class="modal-footer">
        <button class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
      </div>
    </div>
  </div>
</div>
<% } } %>

    <!-- ===== DOWNLOAD SECTION ===== -->
    <div class="col-md-6">
      <div class="card shadow">
        <div class="card-header bg-success text-white text-center">
          <h5 class="mb-0">Downloads</h5>
        </div>
        <div class="card-body">
          <ul class="list-group">
            <li class="list-group-item d-flex justify-content-between align-items-center">
              Admission Form
              <a href="#" class="btn btn-sm btn-primary">Download</a>
            </li>
            <li class="list-group-item d-flex justify-content-between align-items-center">
              Holiday Homework
              <a href="#" class="btn btn-sm btn-primary">Download</a>
            </li>
            <li class="list-group-item d-flex justify-content-between align-items-center">
              Exam Time Table
              <a href="#" class="btn btn-sm btn-primary">Download</a>
            </li>
            <li class="list-group-item d-flex justify-content-between align-items-center">
              School Prospectus
              <a href="#" class="btn btn-sm btn-primary">Download</a>
            </li>
          </ul>
        </div>
      </div>
    </div>

  </div> <!-- end row -->
</div> <!-- end container -->

<%@ include file="footer.jsp" %>
