<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Class Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container-fluid container-md p-3 p-md-4">

    <!-- HEADER -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-2 mb-4">
        <div>
            <h3 class="mb-0">Class Management</h3>
            <small class="text-muted">Manage classes, sections, and academic years</small>
        </div>

        <button class="btn btn-primary btn-sm"
                data-bs-toggle="modal"
                data-bs-target="#addClassModal">
            + Add Class
        </button>
    </div>

    <!-- FILTER CARD -->
    <div class="card shadow-sm mb-4">
        <div class="card-body">
            <div class="row g-3">

                <div class="col-12 col-md-3">
                    <label class="form-label">Academic Year</label>
                    <select class="form-select">
                        <option selected>All</option>
                        <option>2023–2024</option>
                        <option>2024–2025</option>
                    </select>
                </div>

                <div class="col-12 col-md-3">
                    <label class="form-label">Status</label>
                    <select class="form-select">
                        <option selected>All</option>
                        <option>Active</option>
                        <option>Inactive</option>
                    </select>
                </div>

                <div class="col-12 col-md-4">
                    <label class="form-label">Search</label>
                    <input type="text" class="form-control"
                           placeholder="Search by class or section">
                </div>

                <div class="col-12 col-md-2 d-grid">
                    <label class="form-label invisible">Search</label>
                    <button class="btn btn-secondary">Search</button>
                </div>

            </div>
        </div>
    </div>

    <!-- TABLE CARD -->
    <div class="card shadow-sm">
        <div class="card-body">
            <h5 class="mb-3">Class List</h5>

            <!-- RESPONSIVE TABLE -->
            <div class="table-responsive">
                <table class="table table-bordered table-hover table-sm align-middle">

                    <thead class="table-light text-nowrap">
                        <tr>
                            <th>Class</th>
                            <th>Section</th>
                            <th>Year</th>
                            <th>Teacher</th>
                            <th>Students</th>
                            <th>Status</th>
                            <th class="text-center">Actions</th>
                        </tr>
                    </thead>

                    <tbody>
                        <tr>
                            <td>Class 10</td>
                            <td>A</td>
                            <td>2024–2025</td>
                            <td>Mr. Ali</td>
                            <td>45</td>
                            <td>
                                <span class="badge bg-success">Active</span>
                            </td>

                            <!-- ACTIONS -->
                            <td class="d-flex flex-column flex-md-row gap-1 justify-content-center">

                                <button class="btn btn-info btn-sm text-white"
                                        data-bs-toggle="modal"
                                        data-bs-target="#viewClassModal1">
                                    View
                                </button>

                                <button class="btn btn-warning btn-sm"
                                        data-bs-toggle="modal"
                                        data-bs-target="#editClassModal1">
                                    Edit
                                </button>

                                <button class="btn btn-danger btn-sm">
                                    Delete
                                </button>

                            </td>
                        </tr>
                    </tbody>

                </table>
            </div>
        </div>
    </div>

</div>

<!-- ADD CLASS MODAL -->
<div class="modal fade" id="addClassModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-fullscreen-sm-down modal-lg">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title">Add New Class</h5>
                <button type="button" class="btn-close"
                        data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <form>
                    <div class="row g-3">

                        <div class="col-12 col-md-6">
                            <label>Class Name</label>
                            <input type="text" class="form-control">
                        </div>

                        <div class="col-12 col-md-6">
                            <label>Section</label>
                            <select class="form-select">
                                <option>A</option>
                                <option>B</option>
                                <option>C</option>
                            </select>
                        </div>

                        <div class="col-12 col-md-6">
                            <label>Academic Year</label>
                            <select class="form-select">
                                <option>2023–2024</option>
                                <option>2024–2025</option>
                            </select>
                        </div>

                        <div class="col-12 col-md-6">
                            <label>Class Teacher</label>
                            <select class="form-select">
                                <option>Mr. Ali</option>
                                <option>Ms. Fatima</option>
                                <option>Mr. Khan</option>
                            </select>
                        </div>

                        <div class="col-12 col-md-6">
                            <label>Room Number</label>
                            <input type="text" class="form-control">
                        </div>

                        <div class="col-12 col-md-6">
                            <label>Status</label>
                            <select class="form-select">
                                <option>Active</option>
                                <option>Inactive</option>
                            </select>
                        </div>

                    </div>
                </form>
            </div>

            <div class="modal-footer">
                <button class="btn btn-secondary"
                        data-bs-dismiss="modal">Cancel</button>
                <button class="btn btn-primary">Save Class</button>
            </div>

        </div>
    </div>
</div>

<!-- VIEW CLASS MODAL -->
<div class="modal fade" id="viewClassModal1" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-fullscreen-sm-down modal-lg">
        <div class="modal-content">

            <div class="modal-header bg-info text-white">
                <h5 class="modal-title">Class Details</h5>
                <button class="btn-close btn-close-white"
                        data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <div class="table-responsive">
                    <table class="table table-bordered">
                        <tr><th>Class</th><td>Class 10</td></tr>
                        <tr><th>Section</th><td>A</td></tr>
                        <tr><th>Academic Year</th><td>2024–2025</td></tr>
                        <tr><th>Teacher</th><td>Mr. Ali</td></tr>
                        <tr><th>Room</th><td>Room 12</td></tr>
                        <tr><th>Students</th><td>45</td></tr>
                        <tr><th>Status</th>
                            <td><span class="badge bg-success">Active</span></td>
                        </tr>
                    </table>
                </div>
            </div>

            <div class="modal-footer">
                <button class="btn btn-secondary"
                        data-bs-dismiss="modal">Close</button>
            </div>

        </div>
    </div>
</div>

<!-- EDIT CLASS MODAL -->
<div class="modal fade" id="editClassModal1" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-fullscreen-sm-down modal-lg">
        <div class="modal-content">

            <div class="modal-header bg-warning">
                <h5 class="modal-title">Edit Class</h5>
                <button class="btn-close"
                        data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <form>
                    <div class="row g-3">

                        <div class="col-12 col-md-6">
                            <label>Class Name</label>
                            <input type="text" class="form-control" value="Class 10">
                        </div>

                        <div class="col-12 col-md-6">
                            <label>Section</label>
                            <select class="form-select">
                                <option>A</option>
                                <option selected>B</option>
                                <option>C</option>
                            </select>
                        </div>

                        <div class="col-12 col-md-6">
                            <label>Academic Year</label>
                            <select class="form-select">
                                <option>2023–2024</option>
                                <option selected>2024–2025</option>
                            </select>
                        </div>

                        <div class="col-12 col-md-6">
                            <label>Teacher</label>
                            <select class="form-select">
                                <option>Mr. Ali</option>
                                <option selected>Ms. Fatima</option>
                                <option>Mr. Khan</option>
                            </select>
                        </div>

                        <div class="col-12 col-md-6">
                            <label>Room</label>
                            <input type="text" class="form-control" value="Room 12">
                        </div>

                        <div class="col-12 col-md-6">
                            <label>Status</label>
                            <select class="form-select">
                                <option selected>Active</option>
                                <option>Inactive</option>
                            </select>
                        </div>

                    </div>
                </form>
            </div>

            <div class="modal-footer">
                <button class="btn btn-secondary"
                        data-bs-dismiss="modal">Cancel</button>
                <button class="btn btn-primary">Update</button>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
