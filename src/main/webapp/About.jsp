<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>About Us | MyWebsite</title>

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
    display: flex;
    flex-direction: column;
}

/* Navbar (Same Lavender/Indigo Theme) */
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

.btn-register:hover {
    opacity: 0.92;
}

/* About Page Main Content */
.about-container {
    flex: 1;
    max-width: 1100px;
    width: 100%;
    margin: 0 auto;
    padding: 50px 24px;
}

/* Top Hero Card */
.about-hero {
    background: rgba(255, 255, 255, 0.9);
    border-radius: 22px;
    padding: 45px 40px;
    text-align: center;
    box-shadow: 0 15px 45px rgba(78, 57, 140, 0.14);
    border: 1px solid rgba(255, 255, 255, 0.95);
    margin-bottom: 36px;
}

.badge {
    display: inline-block;
    background: #ede9fe;
    color: #6d28d9;
    font-size: 13px;
    font-weight: 700;
    padding: 6px 16px;
    border-radius: 999px;
    margin-bottom: 14px;
}

.about-hero h1 {
    font-size: 36px;
    color: #39266e;
    margin-bottom: 16px;
}

.about-hero h1 span {
    color: #7c3aed;
}

.about-hero p {
    font-size: 16px;
    color: #5b4d82;
    line-height: 1.75;
    max-width: 780px;
    margin: 0 auto;
}

/* 3 Info Cards Grid */
.info-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 24px;
    margin-bottom: 36px;
}

.info-card {
    background: rgba(255, 255, 255, 0.92);
    border-radius: 18px;
    padding: 32px 26px;
    box-shadow: 0 12px 32px rgba(78, 57, 140, 0.1);
    border: 1px solid #ede9fe;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.info-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 18px 40px rgba(78, 57, 140, 0.18);
}

.info-icon {
    width: 50px;
    height: 50px;
    border-radius: 12px;
    background: #ede9fe;
    color: #6d28d9;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    margin-bottom: 18px;
}

.info-card h3 {
    font-size: 20px;
    color: #39266e;
    margin-bottom: 10px;
}

.info-card p {
    font-size: 14.5px;
    color: #6b5e91;
    line-height: 1.65;
}

/* Tech Stack / Project Highlights Box */
.highlights-box {
    background: rgba(255, 255, 255, 0.92);
    border-radius: 20px;
    padding: 35px 40px;
    box-shadow: 0 12px 32px rgba(78, 57, 140, 0.1);
    border: 1px solid #ede9fe;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 20px;
}

.highlights-text h2 {
    font-size: 24px;
    color: #39266e;
    margin-bottom: 8px;
}

.highlights-text p {
    font-size: 15px;
    color: #6b5e91;
    max-width: 600px;
    line-height: 1.6;
}

.cta-btn {
    display: inline-block;
    padding: 13px 26px;
    border-radius: 10px;
    background: linear-gradient(135deg, #8055d9, #5434a2);
    color: white;
    text-decoration: none;
    font-size: 15px;
    font-weight: 700;
    transition: 0.3s;
}

.cta-btn:hover {
    background: linear-gradient(135deg, #6d45c5, #40227f);
    box-shadow: 0 7px 18px rgba(84, 52, 162, 0.3);
    transform: translateY(-2px);
}

/* Footer */
footer {
    text-align: center;
    padding: 18px;
    background: #17153b;
    color: #c4b5fd;
    font-size: 14px;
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

    .info-grid {
        grid-template-columns: 1fr;
    }

    .highlights-box {
        flex-direction: column;
        text-align: center;
    }
}
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar">
    <a href="index.jsp" class="logo">My<span>Website</span></a>

    <ul class="nav-links">
        <li><a href="index.jsp">Home</a></li>
        <li><a href="About.jsp" class="active">About</a></li>
        <li><a href="Contact.jsp">Contact</a></li>
        <li><a href="Update.jsp">Update</a></li>
        <li><a href="Delete.jsp">Delete</a></li>
    </ul>

    <div class="auth-buttons">
        <a href="login.jsp" class="btn-login">Login</a>
        <a href="Registration.jsp" class="btn-register">Register</a>
    </div>
</nav>

<!-- Main About Section -->
<div class="about-container">

    <!-- Overview Card -->
    <div class="about-hero">
        <span class="badge">About Our Platform</span>
        <h1>Welcome to <span>MyWebsite</span></h1>
        <p>
            MyWebsite is a clean, fast, and user-friendly web application built to simplify user account and record management. 
            Powered by Java Servlets, JSP, and MySQL, it lets users register new profiles, update existing details, and safely remove outdated records in just a few clicks.
        </p>
    </div>

    <!-- Key Features Grid -->
    <div class="info-grid">
        <div class="info-card">
            <div class="info-icon">&#128274;</div>
            <h3>Secure Registration</h3>
            <p>
                Create your account quickly with validated forms and secure database storage using JDBC PreparedStatements.
            </p>
        </div>

        <div class="info-card">
            <div class="info-icon">&#9889;</div>
            <h3>Instant Record Updates</h3>
            <p>
                Easily modify your full name, email address, or password anytime using your registered username without hassle.
            </p>
        </div>

        <div class="info-card">
            <div class="info-icon">&#128737;</div>
            <h3>Clean Data Control</h3>
            <p>
                Keep your database organized by safely deleting unwanted or obsolete entries with clear status feedback.
            </p>
        </div>
    </div>

    <!-- Bottom Call-to-Action Card -->
    <div class="highlights-box">
        <div class="highlights-text">
            <h2>Ready to Manage Your Records?</h2>
            <p>
                Get started by creating a new account or head back to the dashboard to update and manage your existing profile details.
            </p>
        </div>
        <a href="Registration.jsp" class="cta-btn">Create Account &rarr;</a>
    </div>

</div>

<!-- Footer -->
<footer>
    &copy; 2026 MyWebsite. All rights reserved.
</footer>

</body>
</html>
