<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | ConstructIQ Digital Platform</title>

<!-- Bootstrap 5 CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg, #1e293b, #0f172a);
    height: 100vh;
}

.login-card {
    border-radius: 15px;
    background: #ffffff;
}

.brand-title {
    font-weight: bold;
    color: #1e293b;
}

.form-control:focus {
    box-shadow: none;
    border-color: #0d6efd;
}

.btn-primary {
    border-radius: 8px;
}

.register-link {
    text-decoration: none;
    font-size: 14px;
}

.register-link:hover {
    text-decoration: underline;
}

/* Validation Styles */
.is-invalid {
    border-color: #dc3545;
}

.invalid-feedback {
    font-size: 13px;
    color: #dc3545;
}

@keyframes shake {
    0% { transform: translateX(0); }
    25% { transform: translateX(-5px); }
    50% { transform: translateX(5px); }
    75% { transform: translateX(-5px); }
    100% { transform: translateX(0); }
}
</style>
</head>
<body>

<%
String msg=request.getParameter("msg");
if("registered".equals(msg)){
%>
<p style="color:green; text-align:center;">Registration Successful</p>
<%
}
%>

<div class="container h-100 d-flex justify-content-center align-items-center">

    <div class="card login-card shadow-lg p-4" style="width:380px;">
        
        <div class="text-center mb-4">
            <h4 class="brand-title">ConstructIQ</h4>
            <p class="text-muted small">Digital Platform Access</p>
        </div>

        <form id="loginForm" action="LoginController" method="post">
            
            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control" placeholder="Enter your email">
            </div>

            <div class="mb-3">
                <label class="form-label">Password</label>
                <div class="input-group">
                    <input type="password" name="password" id="password" class="form-control" placeholder="Enter your password">
                    <button type="button" class="btn btn-outline-secondary" onclick="togglePassword()">show</button>
                </div>
            </div>

            <button type="submit" class="btn btn-primary w-100">
                Login
            </button>

        </form>

        <div class="text-center mt-3">
            <span class="text-muted small">Don't have an account?</span>
            <a href="Register.jsp" class="register-link text-primary fw-semibold">
                Register Here
            </a>
        </div>

    </div>

</div>

<!-- JavaScript Validation -->
<script>

// Form submit validation
document.getElementById("loginForm").addEventListener("submit", function(e) {

    let isValid = true;

    const email = document.querySelector("input[name='email']");
    const password = document.querySelector("input[name='password']");

    clearError(email);
    clearError(password);

    // Email validation
    if (email.value.trim() === "") {
        showError(email, "Email is required");
        isValid = false;
    } else if (!validateEmail(email.value)) {
        showError(email, "Enter a valid email address");
        isValid = false;
    }

    // Password validation
    if (password.value.trim() === "") {
        showError(password, "Password is required");
        isValid = false;
    } else if (!validatePassword(password.value)) {
        showError(password, "Password must contain 6+ chars, 1 uppercase, 1 number");
        isValid = false;
    }

    if (!isValid) {
        e.preventDefault();
        shakeForm();
    }
});

// Show error
function showError(input, message) {
    input.classList.add("is-invalid");

    let error = document.createElement("div");
    error.className = "invalid-feedback";
    error.innerText = message;

    input.parentElement.appendChild(error);
}

// Clear error
function clearError(input) {
    input.classList.remove("is-invalid");

    let error = input.parentElement.querySelector(".invalid-feedback");
    if (error) {
        error.remove();
    }
}

// Email regex
function validateEmail(email) {
    let pattern = /^[^ ]+@[^ ]+\.[a-z]{2,3}$/;
    return pattern.test(email);
}

// Strong password validation
function validatePassword(password) {
    let pattern = /^(?=.*[A-Z])(?=.*\d).{6,}$/;
    return pattern.test(password);
}

// Live validation
document.querySelectorAll("input").forEach(input => {
    input.addEventListener("input", () => {
        clearError(input);
    });
});

// Show/Hide password
function togglePassword() {
    let pwd = document.getElementById("password");
    pwd.type = (pwd.type === "password") ? "text" : "password";
}

// Shake animation on error
function shakeForm() {
    const card = document.querySelector(".login-card");
    card.style.animation = "shake 0.3s";
    setTimeout(() => {
        card.style.animation = "";
    }, 300);
}

</script>

<!-- Animation -->


</body>
</html>

