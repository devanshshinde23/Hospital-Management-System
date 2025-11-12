
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Dashboard | MediTrack</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Poppins', sans-serif;
        }

        .sidebar {
            height: 100vh;
            background: linear-gradient(135deg, #007bff, #00bcd4);
            color: white;
            position: fixed;
            width: 250px;
            padding: 20px;
        }

        .sidebar h3 {
            font-weight: 700;
            text-align: center;
            margin-bottom: 40px;
        }

        .sidebar a {
            color: white;
            display: block;
            text-decoration: none;
            padding: 12px 15px;
            border-radius: 10px;
            margin-bottom: 10px;
            transition: 0.3s;
        }

        .sidebar a:hover, .sidebar a.active {
            background-color: rgba(255,255,255,0.2);
        }

        .content {
            margin-left: 260px;
            padding: 30px;
        }

        .card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .logout-btn {
            background-color: white;
            color: #007bff;
            font-weight: 600;
            border-radius: 20px;
            padding: 8px 20px;
        }

        .logout-btn:hover {
            background-color: #f1f1f1;
        }
    </style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h3>MediTrack</h3>
        <a href="#" class="active">Dashboard</a>
        <a href="ViewPatient">Appointments</a>
        <a href="#">Patients</a>
        <a href="#">Prescriptions</a>
        <a href="#">Profile</a>
        <hr>
        <a href="doctorLogin.jsp" class="logout-btn text-center">Logout</a>
    </div>

    <!-- Main Content -->
    <div class="content">
        <h2>Welcome, Dr. <%= request.getAttribute("name") != null ? request.getAttribute("doctorName") : "John Doe" %> 👋</h2>
        <p class="text-muted">Here’s an overview of your daily activities</p>

        <div class="row mt-4">
            <div class="col-md-4 mb-3">
                <div class="card p-4">
                    <h5>Total Patients</h5>
                    <h2>32</h2>
                    <p class="text-muted mb-0">Admitted this week</p>
                </div>
            </div>

            <div class="col-md-4 mb-3">
                <div class="card p-4">
                    <h5>Appointments Today</h5>
                    <h2>8</h2>
                    <p class="text-muted mb-0">Scheduled for today</p>
                </div>
            </div>

            <div class="col-md-4 mb-3">
                <div class="card p-4">
                    <h5>Pending Reports</h5>
                    <h2>5</h2>
                    <p class="text-muted mb-0">To be reviewed</p>
                </div>
            </div>
        </div>

        <div class="mt-5">
            <h4>Recent Appointments</h4>
            <table class="table table-hover mt-3">
                <thead class="table-primary">
                    <tr>
                        <th>Patient Name</th>
                        <th>Date</th>
                        <th>Time</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Riya Sharma</td>
                        <td>28 Oct 2025</td>
                        <td>10:00 AM</td>
                        <td><span class="badge bg-success">Completed</span></td>
                    </tr>
                    <tr>
                        <td>Arjun Patel</td>
                        <td>28 Oct 2025</td>
                        <td>11:30 AM</td>
                        <td><span class="badge bg-warning text-dark">Pending</span></td>
                    </tr>
                    <tr>
                        <td>Neha Mehta</td>
                        <td>28 Oct 2025</td>
                        <td>02:00 PM</td>
                        <td><span class="badge bg-info text-dark">Upcoming</span></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>
