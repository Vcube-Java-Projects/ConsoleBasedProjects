<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ConstructIQ Digital Platform</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap"
	rel="stylesheet">

<style>

body{
font-family:'Poppins',sans-serif;
}

/* Navbar */

.navbar{
background:rgba(0,0,0,0.8);
}

.navbar-brand{
font-weight:600;
font-size:22px;
}

/* Hero Section */

.hero{
height:100vh;
background:
linear-gradient(rgba(0,0,0,0.6),rgba(0,0,0,0.6)),
url("https://images.unsplash.com/photo-1503387762-592deb58ef4e");

background-size:cover;
background-position:center;
display:flex;
align-items:center;
color:white;
text-align:center;
}

.hero h1{
font-size:56px;
font-weight:700;
}

.hero p{
font-size:20px;
opacity:.9;
}

/* Services */

.services{
padding:80px 0;
background:#f5f7fa;
}

.service-card{
border:none;
border-radius:12px;
transition:.3s;
}

.service-card:hover{
transform:translateY(-10px);
box-shadow:0 10px 30px rgba(0,0,0,.1);
}

/* CTA */

.cta{
background:#0d6efd;
color:white;
padding:70px 0;
text-align:center;
}

/* Footer */

.footer{
background:#111;
color:white;
padding:20px;
text-align:center;
}

</style>

</head>
<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark fixed-top">

<div class="container">

<a class="navbar-brand" href="#">ConstructIQ</a>

<button class="navbar-toggler" type="button"
data-bs-toggle="collapse" data-bs-target="#nav">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse justify-content-end" id="nav">

<ul class="navbar-nav">

<li class="nav-item">
<a class="nav-link" href="index.jsp">Home</a>
</li>

<li class="nav-item">
<a class="nav-link" href="Register.jsp">Register</a>
</li>

<li class="nav-item">
<a class="nav-link" href="login.jsp">Login</a>
</li>

</ul>

</div>

</div>

</nav>

<!-- Hero Section -->

<section class="hero">

<div class="container">

<h1>ConstructIQ Digital Platform</h1>

<p class="mt-3">
Manage Projects • Track Workforce • Monitor Progress
</p>

<div class="mt-4">

<a href="Register.jsp" class="btn btn-warning btn-lg me-3">
Get Started
</a>

<a href="login.jsp" class="btn btn-outline-light btn-lg">
Login
</a>

</div>

</div>

</section>

<!-- Services Section -->

<section class="services">

<div class="container text-center">

<h2 class="mb-5 fw-bold">Platform Features</h2>

<div class="row">

<div class="col-md-4">

<div class="card service-card p-4 shadow">

<h5>Project Management</h5>

<p class="text-muted">
Create and manage construction projects efficiently.
</p>

</div>

</div>

<div class="col-md-4">

<div class="card service-card p-4 shadow">

<h5>Workforce Tracking</h5>

<p class="text-muted">
Monitor employee attendance and assignments.
</p>

</div>

</div>

<div class="col-md-4">

<div class="card service-card p-4 shadow">

<h5>Task Assignment</h5>

<p class="text-muted">
Assign tasks to workers and track progress easily.
</p>

</div>

</div>

</div>

</div>

</section>

<!-- CTA -->

<section class="cta">

<div class="container">

<h2 class="mb-3">Build Smarter with ConstructIQ</h2>

<p>Digital platform for modern construction management</p>

<a href="Register.jsp" class="btn btn-light btn-lg mt-2">
Join Now
</a>

</div>

</section>

<!-- Admin Panel -->

<section class="py-5 bg-light text-center">

<div class="container">

<h3 class="fw-bold">Admin Control Panel</h3>

<p class="text-muted">
Manage projects, workforce and system settings
</p>

<a href="login.jsp" class="btn btn-dark">
Admin Login
</a>

</div>

</section>

<!-- Footer -->

<div class="footer">

ConstructIQ Digital Platform © 2026

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>