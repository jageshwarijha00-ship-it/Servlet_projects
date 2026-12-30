<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Registration | MyWebsite</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
    min-height: 100vh;
    background: linear-gradient(135deg, #e9e3ff, #f5eaff, #e3eaff);
    color: #292052;
}

/* Navbar */
.navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: linear-gradient(110deg, #17153b, #302b63, #44318d);
    padding: 16px 48px;
    box-shadow: 0 5px 20px rgba(49, 46, 129, 0.2);
}

.logo {
    color: white;
    font-size: 24px;
    font-weight: 800;
    text-decoration: none;
}

.logo span {
    color: #a5f3fc;
}

.nav-links {
    list-style: none;
    display: flex;
    gap: 8px;
}

.nav-links a {
    color: #ddd6fe;
    text-decoration: none;
    font-size: 14px;
    padding: 9px 13px;
    border-radius: 8px;
    transition: 0.3s;
}

.nav-links a:hover,
.nav-links a.active {
    background: #7061d9;
    color: white;
}

.auth-buttons {
    display: flex;
    gap: 10px;
}

.auth-buttons a {
    text-decoration: none;
    padding: 9px 17px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    transition: 0.3s;
}

.btn-login {
    color: #c4b5fd;
    border: 1px solid #a78bfa;
}

.btn-login:hover {
    background: #a78bfa;
    color: white;
}

.btn-register {
    background: linear-gradient(135deg, #8b5cf6, #6d45c5);
    color: white;
}

/* Registration Section */
.main-container {
    min-height: calc(100vh - 70px);
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 40px 20px;
}

.form-card {
    width: 100%;
    max-width: 540px;
    background: rgba(255, 255, 255, 0.88);
    padding: 38px 42px;
    border-radius: 22px;
    box-shadow: 0 15px 45px rgba(78, 57, 140, 0.16);
    border: 1px solid rgba(255, 255, 255, 0.9);
}

.form-card h1 {
    text-align: center;
    font-size: 30px;
    color: #39266e;
    margin-bottom: 8px;
}

.form-card .subtitle {
    text-align: center;
    color: #81759f;
    font-size: 14px;
    margin-bottom: 28px;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    font-size: 15px;
    font-weight: 600;
    color: #44336f;
    margin-bottom: 8px;
}

.form-control {
    width: 100%;
    height: 48px;
    padding: 12px 15px;
    border: 1px solid #d8cef2;
    border-radius: 10px;
    outline: none;
    background: #faf8ff;
    color: #30234e;
    font-size: 15px;
    transition: 0.3s;
}

.form-control:focus {
    border-color: #8561d8;
    background: white;
    box-shadow: 0 0 0 4px rgba(133, 97, 216, 0.13);
}

.form-control::placeholder {
    color: #aaa0bd;
}

.submit-btn {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 10px;
    background: linear-gradient(135deg, #8055d9, #5434a2);
    color: white;
    font-size: 16px;
    font-weight: 700;
    cursor: pointer;
    margin-top: 5px;
    transition: 0.3s;
}

.submit-btn:hover {
    background: linear-gradient(135deg, #6d45c5, #40227f);
    box-shadow: 0 7px 18px rgba(84, 52, 162, 0.3);
    transform: translateY(-2px);
}

.bottom-text {
    text-align: center;
    margin-top: 22px;
    font-size: 14px;
    color: #76698f;
}

.bottom-text a {
    color: #6843bd;
    font-weight: 700;
    text-decoration: none;
}

.bottom-text a:hover {
    text-decoration: underline;
}

/* Responsive */
@media (max-width: 920px) {
    .navbar {
        flex-direction: column;
        gap: 16px;
        padding: 18px;
    }

    .nav-links {
        flex-wrap: wrap;
        justify-content: center;
    }
}

@media (max-width: 500px) {
    .form-card {
        padding: 28px 22px;
    }

    .form-card h1 {
        font-size: 25px;
    }
}
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar">

    <a href="index.jsp" class="logo">My<span>Website</span></a>

    <ul class="nav-links">
        <li><a href="index.html">Home</a></li>
        <li><a href="about.html">About</a></li>
        <li><a href="contact.html">Contact</a></li>
        <li><a href="update.html">Update</a></li>
        <li><a href="delete.html">Delete</a></li>
    </ul>

    <div class="auth-buttons">
        <a href="login.jsp" class="btn-login">Login</a>
        <a href="Registration.jsp" class="btn-register">Register</a>
    </div>

</nav>

<!-- Registration Form -->
<div class="main-container">

    <div class="form-card">

        <h1>Create Account</h1>
        <p class="subtitle">Register yourself and get started with MyWebsite</p>

        <form action="Register" method="get">

            <div class="form-group">
                <label for="Fullname">Full Name</label>
                <input type="text" id="Fullname" class="form-control"
                       name="fullname" placeholder="John wick">
            </div>

            <div class="form-group">
                <label for="Username">User Name</label>
                <input type="text" id="Username" class="form-control"
                       name="username" placeholder="John@123">
            </div>

            <div class="form-group">
                <label for="Email1">Email address</label>
                <input type="email" id="Email1" class="form-control"
                       name="Email" placeholder="Test@gmail.com"
                       aria-describedby="emailHelp" required>
            </div>

            <div class="form-group">
                <label for="Password">Password</label>
                <input type="password" id="Password" class="form-control"
                       name="password" placeholder="123456" required>
            </div>

            <button type="submit" class="submit-btn">Submit</button>

        </form>

        <p class="bottom-text">
            Already have an account?
            <a href="login.jsp">Login here</a>
        </p>

    </div>

</div>

</body>
</html>