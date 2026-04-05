<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Construction Workforce Registration</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<style>
body {
	margin: 0;
	padding: 0;
	font-family: 'Segoe UI', sans-serif;
	background: url("images/construction-bg.jpg") no-repeat center center/cover;
	height: 100vh;
	animation: bgmove 25s infinite alternate ease-in-out;
}

/* subtle background movement */
@
keyframes bgmove { 0%{
	background-position: center top;
}

100
%
{
background-position
:
center
bottom;
}
}

/* overlay */
.overlay {
	background: rgba(0, 0, 0, 0.75);
	height: 100vh;
}

/* animated card */
.card {
	width: 430px;
	border-radius: 18px;
	backdrop-filter: blur(12px);
	background: rgba(255, 255, 255, 0.08);
	border: 1px solid rgba(255, 255, 255, 0.2);
	box-shadow: 0 10px 35px rgba(0, 0, 0, 0.6);
	color: white;
	animation: floatCard 3s ease-in-out infinite alternate;
}

/* floating animation */
@
keyframes floatCard { 0%{
	transform: translateY(0px);
}

100
%
{
transform
:
translateY(
-8px
);
}
}

/* title */
.title {
	font-weight: 600;
	letter-spacing: 1px;
}

/* icon style */
.input-group-text {
	background: #0d6efd;
	color: white;
	border: none;
}

/* inputs */
.form-control, .form-select {
	border: none;
	transition: 0.3s;
}

/* focus glow */
.form-control:focus, .form-select:focus {
	box-shadow: 0 0 10px #3a8bfd;
	transform: scale(1.02);
}

/* register button */
.btn-register {
	background: linear-gradient(45deg, #0d6efd, #3a8bfd);
	border: none;
	border-radius: 8px;
	font-weight: 600;
	transition: 0.4s;
}

/* hover animation */
.btn-register:hover {
	transform: scale(1.05);
	box-shadow: 0 6px 16px rgba(0, 0, 0, 0.5);
}

/* login link */
a {
	color: #9ec5fe;
	transition: 0.3s;
}

a:hover {
	color: white;
}
</style>

</head>

<body>

	<div class="overlay d-flex justify-content-center align-items-center">

		<div class="card p-4">

			<h3 class="text-center title mb-4">👷 Construction Workforce
				Registration</h3>

			<form action="RegisterController" method="post" autocomplete="off">

				<div class="mb-3 input-group">
					<span class="input-group-text"><i class="bi bi-person"></i></span>
					<input type="text" name="name" placeholder="Full Name"
						class="form-control" required>
				</div>

				<div class="mb-3 input-group">
					<span class="input-group-text"><i class="bi bi-envelope"></i></span>
					<input type="email" name="email" placeholder="Email Address"
						class="form-control" required autocomplete="new-email">
				</div>

				<div class="mb-3 input-group">
					<span class="input-group-text"><i class="bi bi-lock"></i></span> <input
						type="password" name="password" placeholder="Password"
						class="form-control" required autocomplete="new-password">
				</div>

				<div class="mb-3 input-group">
					<span class="input-group-text"><i class="bi bi-telephone"></i></span>
					<input type="text" name="phone" placeholder="Phone Number"
						class="form-control">
				</div>

				<div class="mb-3 input-group">
					<span class="input-group-text"><i class="bi bi-geo-alt"></i></span>
					<input type="text" name="address" placeholder="Address"
						class="form-control">
				</div>

				<div class="mb-3 input-group">
					<span class="input-group-text"><i class="bi bi-briefcase"></i></span>
					<select name="role" class="form-select" required>
						<option value="">Select Role</option>
						<option value="EMPLOYEE">Employee</option>
						<option value="WORKER">Worker</option>
					</select>
				</div>

				<div class="mb-3 input-group">
					<span class="input-group-text"><i class="bi bi-calendar"></i></span>
					<input type="date" name="joining_date" class="form-control">
				</div>

				<button type="submit" class="btn btn-register w-100">Register</button>

				<div class="text-center mt-3">
					<a href="login.jsp">Already have an account? Login</a>
				</div>

			</form>

		</div>

	</div>

</body>
<script>

const form = document.querySelector("form");
const name = document.querySelector("input[name='name']");
const email = document.querySelector("input[name='email']");
const password = document.querySelector("input[name='password']");
const phone = document.querySelector("input[name='phone']");
const role = document.querySelector("select[name='role']");

// helper function
function showError(input, message) {
    input.classList.add("is-invalid");
    input.classList.remove("is-valid");
    input.nextElementSibling?.remove();

    const error = document.createElement("div");
    error.className = "invalid-feedback d-block";
    error.innerText = message;
    input.parentNode.appendChild(error);
}

function showSuccess(input) {
    input.classList.remove("is-invalid");
    input.classList.add("is-valid");
    input.parentNode.querySelector(".invalid-feedback")?.remove();
}

// Name validation
name.addEventListener("input", () => {
    if (name.value.trim().length < 3) {
        showError(name, "Name must be at least 3 characters");
    } else {
        showSuccess(name);
    }
});

// Email validation
email.addEventListener("input", () => {
    const pattern = /^[^ ]+@[^ ]+\.[a-z]{2,3}$/;
    if (!pattern.test(email.value)) {
        showError(email, "Enter valid email");
    } else {
        showSuccess(email);
    }
});

// Password validation
password.addEventListener("input", () => {
    const pass = password.value;
    const strong = /^(?=.*[A-Z])(?=.*[0-9])(?=.*[@#$%^&+=]).{6,}$/;

    if (!strong.test(pass)) {
        showError(password, "Min 6 chars, 1 uppercase, 1 number, 1 special char");
    } else {
        showSuccess(password);
    }
});

// Phone validation
phone.addEventListener("input", () => {
    const pattern = /^[6-9]\d{9}$/;

    if (phone.value !== "" && !pattern.test(phone.value)) {
        showError(phone, "Enter valid 10-digit Indian number");
    } else {
        showSuccess(phone);
    }
});

// Role validation
role.addEventListener("change", () => {
    if (role.value === "") {
        showError(role, "Please select role");
    } else {
        showSuccess(role);
    }
});

// Final submit check
form.addEventListener("submit", (e) => {

    let valid = true;

    if (name.value.trim().length < 3) {
        showError(name, "Name required");
        valid = false;
    }

    if (!email.value.includes("@")) {
        showError(email, "Valid email required");
        valid = false;
    }

    if (password.value.length < 6) {
        showError(password, "Password too short");
        valid = false;
    }

    if (phone.value !== "" && phone.value.length !== 10) {
        showError(phone, "Invalid phone number");
        valid = false;
    }

    if (role.value === "") {
        showError(role, "Select role");
        valid = false;
    }

    if (!valid) {
        e.preventDefault(); // stop form submission
    }

});

</script>
</html>