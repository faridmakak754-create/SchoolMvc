<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%
String adminName = (String) session.getAttribute("admin_name");
String initials = "";

if (adminName != null && !adminName.trim().isEmpty()) {
    String[] parts = adminName.trim().split(" ");
    for (String part : parts) {
        initials += part.charAt(0);
    }
}
%>
<!-- session check -->
<%
if(session.getAttribute("admin_id") == null) {
    response.sendRedirect("adminlogin.jsp");
    return;
}
%>

    
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <!-- Custom CSS -->
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #1abc9c;
            --warning-color: #f39c12;
            --danger-color: #e74c3c;
            --success-color: #27ae60;
        }
        
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .sidebar {
            background-color: var(--primary-color);
            height: 100vh;
            color: white;
            box-shadow: 3px 0 10px rgba(0, 0, 0, 0.1);
            position: fixed;
            left: 0;
            top: 0;
            width: 250px;
            z-index: 1000;
        }
        
        .sidebar .nav-link {
            color: rgba(255, 255, 255, 0.8);
            padding: 12px 20px;
            border-radius: 5px;
            margin-bottom: 5px;
        }
        
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
        }
        
        .sidebar .nav-link i {
            margin-right: 10px;
        }
        
        .main-content-wrapper {
            margin-left: 250px;
        }
        
        .navbar-custom {
            background-color: white;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .stat-card {
            border-radius: 10px;
            border: none;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        
        .stat-card .card-icon {
            font-size: 2.5rem;
            opacity: 0.8;
        }
        
        .bg-students {
            background: linear-gradient(135deg, var(--secondary-color), #2980b9);
            color: white;
        }
        
        .bg-teachers {
            background: linear-gradient(135deg, var(--accent-color), #16a085);
            color: white;
        }
        
        .bg-classes {
            background: linear-gradient(135deg, var(--warning-color), #d35400);
            color: white;
        }
        
        .bg-events {
            background: linear-gradient(135deg, #9b59b6, #8e44ad);
            color: white;
        }
        
        .welcome-card {
            background: linear-gradient(135deg, var(--primary-color), #34495e);
            color: white;
            border-radius: 10px;
            border: none;
        }
        
        .user-profile {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: var(--secondary-color);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
        }
        
        /* Mobile responsive styles */
        @media (max-width: 992px) {
            .sidebar {
                transform: translateX(-100%);
                width: 280px;
            }
            
            .sidebar.show {
                transform: translateX(0);
            }
            
            .main-content-wrapper {
                margin-left: 0;
            }
            
            .sidebar-overlay {
                display: none;
                position: fixed;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background-color: rgba(0, 0, 0, 0.5);
                z-index: 999;
            }
            
            .sidebar-overlay.show {
                display: block;
            }
        }
    </style>
</head>
<body>

<!-- clear cache -->
   <% response.setHeader("Cache-control","no-cache,no-store,must-revalidate");
        if(session.getAttribute("admin_id")==null)
    {
    response.sendRedirect("adminlogin.jsp");
    }
    %>


    <!-- Sidebar Overlay for Mobile -->
    <div class="sidebar-overlay"></div>
    
    <!-- Sidebar -->
    <div class="sidebar">
        <div class="p-3 border-bottom">
            <h3 class="fw-bold mb-1"><i class="bi bi-mortarboard-fill me-2"></i>SchoolSync</h3>
            <p class="text-muted mb-0 small">Admin Dashboard</p>
        </div>
        
        <ul class="nav flex-column p-3">
            <li class="nav-item">
                <a class="nav-link active" href="#">
                    <i class="bi bi-speedometer2"></i> Dashboard
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="ViewStudent">
                    <i class="bi bi-people-fill"></i> Students
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="ViewTeacher">
                    <i class="bi bi-person-badge-fill"></i> Teachers
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="class_management.jsp">
                    <i class="bi bi-calendar-week-fill"></i> Classes
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="AddNoticeServlet">
                    <i class="bi bi-calendar-event-fill"></i> Notice
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="bi bi-file-earmark-text-fill"></i> Reports
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="bi bi-cash-stack"></i> Fees
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#">
                    <i class="bi bi-gear-fill"></i> Settings
                </a>
            </li>
        </ul>
        
        <div class="p-3 border-top position-absolute bottom-0 w-100">
            <div class="d-flex align-items-center">
                <div class="user-profile me-2">
   						 <%= initials.toUpperCase() %>
				</div>

         
            </div>
        </div>
    </div>
    
    <!-- Main Content -->
    <div class="main-content-wrapper">
        <!-- Navbar -->
        <nav class="navbar navbar-custom navbar-expand-lg px-4 py-3">
            <div class="container-fluid">
                <div class="d-flex align-items-center">
                    <button class="btn btn-outline-secondary me-3 d-lg-none" type="button" id="sidebarToggle">
                        <i class="bi bi-list"></i>
                    </button>
                    <h4 class="mb-0">Dashboard Overview</h4>
                </div>
                
                <div class="d-flex align-items-center">
                    <div class="input-group me-3 d-none d-md-flex">
                        <input type="text" class="form-control" placeholder="Search...">
                        <button class="btn btn-outline-secondary" type="button">
                            <i class="bi bi-search"></i>
                        </button>
                    </div>
                    
              
                    
                    <div class="dropdown">
                        <a href="#" class="d-flex align-items-center text-decoration-none dropdown-toggle" data-bs-toggle="dropdown">
                            <div class="user-profile me-2">
   								 <%= initials.toUpperCase() %>
							</div>

                            <div>
                                <span class="d-none d-md-inline">${admin_name}</span>
                            </div>
                        </a>
                        <div class="dropdown-menu dropdown-menu-end">
                            <a class="dropdown-item" href="#"><i class="bi bi-person-circle me-2"></i> Profile</a>
                            <a class="dropdown-item" href="#"><i class="bi bi-gear me-2"></i> Account Settings</a>
                            <div class="dropdown-divider"></div>
                            <a class="dropdown-item" href="LogoutServlet"><i class="bi bi-box-arrow-right me-2"></i> Logout</a>
                        </div>
                    </div>
                </div>
            </div>
        </nav>
        
        <!-- Main Content Area -->
        <div class="p-4">
            <!-- Welcome Card -->
            <div class="row mb-4">
                <div class="col-12">
                    <div class="card welcome-card">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col-md-8">
                                    <h4 class="card-title">Welcome back, ${admin_name}!</h4>
                                    <p class="card-text">Here's what's happening with your school today. You have 3 new student applications and 2 upcoming events this week.</p>
                                    <button class="btn btn-light">View Reports</button>
                                </div>
                                <div class="col-md-4 text-end d-none d-md-block">
                                    <i class="bi bi-mortarboard-fill display-4 opacity-50"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Stats Cards -->
            <div class="row mb-4">
                <div class="col-md-3 col-sm-6">
                    <div class="card stat-card bg-students">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h2 class="fw-bold"> <%= request.getAttribute("studentCount") %></h2>
                                    <p class="mb-0">Total Students</p>
                                </div>
                                <div class="card-icon">
                                    <i class="bi bi-people-fill"></i>
                                </div>
                            </div>
                           
                        </div>
                    </div>
                </div>
                
                <div class="col-md-3 col-sm-6">
                    <div class="card stat-card bg-teachers">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h2 class="fw-bold"> <%= request.getAttribute("teacherCount") %></h2>
                                    <p class="mb-0">Teaching Staff</p>
                                </div>
                                <div class="card-icon">
                                    <i class="bi bi-person-badge-fill"></i>
                                </div>
                            </div>
                            
                        </div>
                    </div>
                </div>
                
                <div class="col-md-3 col-sm-6">
                    <div class="card stat-card bg-classes">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h2 class="fw-bold">42</h2>
                                    <p class="mb-0">Active Classes</p>
                                </div>
                                <div class="card-icon">
                                    <i class="bi bi-calendar-week-fill"></i>
                                </div>
                            </div>
                           
                        </div>
                    </div>
                </div>
                
                <div class="col-md-3 col-sm-6">
                    <div class="card stat-card bg-events">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h2 class="fw-bold">7</h2>
                                    <p class="mb-0">Upcoming Events</p>
                                </div>
                                <div class="card-icon">
                                    <i class="bi bi-calendar-event-fill"></i>
                                </div>
                            </div>
                           
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Bootstrap JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Custom JS -->
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Mobile sidebar toggle
            const sidebarToggle = document.getElementById('sidebarToggle');
            const sidebar = document.querySelector('.sidebar');
            const overlay = document.querySelector('.sidebar-overlay');
            
            if (sidebarToggle) {
                sidebarToggle.addEventListener('click', function() {
                    sidebar.classList.toggle('show');
                    overlay.classList.toggle('show');
                });
            }
            
            // Close sidebar when clicking overlay
            if (overlay) {
                overlay.addEventListener('click', function() {
                    sidebar.classList.remove('show');
                    this.classList.remove('show');
                });
            }
            
            // Close sidebar when clicking outside on mobile
            document.addEventListener('click', function(event) {
                if (window.innerWidth < 992) {
                    if (!sidebar.contains(event.target) && !sidebarToggle.contains(event.target)) {
                        sidebar.classList.remove('show');
                        overlay.classList.remove('show');
                    }
                }
            });
        });
    </script>
</body>
</html>