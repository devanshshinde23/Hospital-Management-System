<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Hospital Management System</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    body {
      background-color: #f4f8fb;
      color: #333;
    }

    header {
      background-color: #0077b6;
      color: white;
      padding: 20px 40px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    header h1 {
      font-size: 24px;
    }

    nav a {
      color: white;
      text-decoration: none;
      margin-left: 20px;
      font-weight: 500;
    }

    .hero {
      background: linear-gradient(to right, #0077b6, #00b4d8);
      color: white;
      text-align: center;
      padding: 80px 20px;
    }

    .hero h2 {
      font-size: 38px;
      margin-bottom: 10px;
    }

    .hero p {
      font-size: 18px;
      margin-bottom: 25px;
    }

    .btn {
      background-color: white;
      color: #0077b6;
      border: none;
      padding: 12px 25px;
      font-size: 16px;
      border-radius: 8px;
      cursor: pointer;
      transition: 0.3s;
    }

    .btn:hover {
      background-color: #023e8a;
      color: white;
    }

    section {
      padding: 60px 20px;
      text-align: center;
    }

    .appointment-section {
      background-color: #caf0f8;
    }

    form {
      background: white;
      max-width: 600px;
      margin: 0 auto;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0 5px 15px rgba(0,0,0,0.1);
      text-align: left;
    }

    form h3 {
      text-align: center;
      margin-bottom: 20px;
      color: #0077b6;
    }

    label {
      font-weight: 500;
      display: block;
      margin-top: 10px;
    }

    input, select, textarea {
      width: 100%;
      padding: 10px;
      margin-top: 6px;
      border-radius: 6px;
      border: 1px solid #ccc;
      outline: none;
      font-size: 15px;
    }

    input:focus, select:focus, textarea:focus {
      border-color: #0077b6;
    }

    textarea {
      resize: none;
    }

    form button {
      margin-top: 20px;
      width: 100%;
      background-color: #0077b6;
      color: white;
      border: none;
      padding: 12px;
      font-size: 16px;
      border-radius: 8px;
      cursor: pointer;
      transition: 0.3s;
    }

    form button:hover {
      background-color: #023e8a;
    }

    footer {
      background-color: #0077b6;
      color: white;
      text-align: center;
      padding: 15px;
      margin-top: 50px;
    }

    @media (max-width: 768px) {
      .hero h2 { font-size: 28px; }
      form { width: 90%; }
    }
  </style>
</head>
<body>

  <header>
    <h1> MediTrack Hospital</h1>
    <nav>
      <a href="#">Home</a>
      <a href="#services">Services</a>
      <a href="patientApp">Book Appointment</a>
      <a href="#contact">Contact</a>
      <a class="nav-link" href="doctorReg">Doctor Register</a>
    </nav>
  </header>

  <section class="hero">
    <h2>Your Health, Our Priority</h2>
    <p>Modern care with trusted doctors and advanced facilities.</p>
    <a href="#appointment"><button class="btn">Book Appointment</button></a>
  </section>

  <section id="services">
    <h2>Our Services</h2>
    <p>We provide 24/7 Emergency Care, General Checkups, Surgery, and more.</p>
  </section>

 <!-- <section class="appointment-section" id="appointment">
    <h2>Book an Appointment</h2>
    <form  action="appointmentForm" method="post">
      <h3>Appointment Form</h3>
      <label for="name">Full Name:</label>
      <input type="text" id="name" name="name" placeholder="Enter your full name" required>

      <label for="email">Email:</label>
      <input type="email" id="email" name="email" placeholder="Enter your email" required>

      <label for="phone">Phone Number:</label>
      <input type="tel" id="phone" name="phone" placeholder="Enter your phone number" required>


	
      <label for="department">Select Department:</label>
      <select id="department" name="department" required>
        <option value="">-- Select Department --</option>
        <option value="Cardiology">Cardiology</option>
        <option value="Orthopedics">Orthopedics</option>
        <option value="Neurology">Neurology</option>
        <option value="Pediatrics">Pediatrics</option>
        <option value="General Medicine">General Medicine</option>
      </select>

      <label for="date">Preferred Date:</label>
      <input type="date" id="date" name="date" required>

      

      <button type="submit">Submit Appointment</button>
    </form>
  </section>-->

  <footer id="contact">
    <p>© 2025 MediTrack Hospital | All Rights Reserved</p>
    <p>Email: info@meditrack.com | Phone: +91 98765 43210</p>
  </footer>

  <script>
    // Simple success message
    document.getElementById("appointmentForm").addEventListener("submit", function(e){
      e.preventDefault();
      alert("✅ Your appointment has been submitted successfully!");
      this.reset();
    });
  </script>
  


</body>
</html>
