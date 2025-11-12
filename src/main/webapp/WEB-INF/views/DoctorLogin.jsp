<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Login | MediTrack</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #007bff, #00bcd4);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Poppins', sans-serif;
        }

        .login-card {
            background: white;
            padding: 40px 30px;
            border-radius: 20px;
            box-shadow: 0px 4px 20px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 400px;
        }

        .login-card h3 {
            font-weight: 600;
            color: #007bff;
            text-align: center;
            margin-bottom: 25px;
        }

        .btn-primary {
            width: 100%;
            border-radius: 25px;
            font-weight: 500;
        }

        .form-control {
            border-radius: 10px;
        }

        .login-footer {
            text-align: center;
            margin-top: 15px;
        }

        .login-footer a {
            text-decoration: none;
            color: #007bff;
            font-weight: 500;
        }

        .login-footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="login-card">
        <h3>Doctor Login</h3>
        <form action="CheckdoctorCredentials" method="post">
            <div class="mb-3">
                <label for="name" class="form-label">Doctor name</label>
                <input type="text" name="name" id="email" class="form-control" placeholder="Enter your email" required>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" name="password" id="password" class="form-control" placeholder="Enter your password" required>
            </div>

            <button type="submit" class="btn btn-primary" >Login</button>

            <div class="login-footer">
                <p>Not registered? <a href="doctorRegistration.jsp">Create an account</a></p>
            </div>
        </form>
    </div>

</body>
</html>
