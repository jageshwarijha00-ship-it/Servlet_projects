<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Contact Us | MyWebsite</title>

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

/* Contact Section */
.contact-wrapper {
    flex: 1;
    max-width: 1080px;
    width: 100%;
    margin: 0 auto;
    padding: 50px 24px;
    display: flex;
    align-items: center;
}

.contact-grid {
    display: grid;
    grid-template-columns: 1fr 1.3fr;
    gap: 32px;
    width: 100%;
}

/* Left Side Info Card */
.contact-info-card {
    background: linear-gradient(145deg, #302b63, #44318d);
    color: white;
    border-radius: 22px;
    padding: 40px 32px;
    box-shadow: 0 15px 40px rgba(49, 46, 129, 0.22);
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}

.contact-info-card h2 {
    font-size: 28px;
    margin-bottom: 12px;
}

.contact-info-card .desc {
    font-size: 14.5px;
    color: #ddd6fe;
    line-height: 1.65;
    margin-bottom: 30px;
}

.info-list {
    display: flex;
    flex-direction: column;
    gap: 20px;
}

.info-item {
    display: flex;
    align-items: center;
    gap: 15px;
}

.info-badge {
    width: 44px;
    height: 44px;
    border-radius: 12px;
    background: rgba(255, 255, 255, 0.14);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
    flex-shrink: 0;
}

.info-item h4 {
    font-size: 15px;
    color: #a5f3fc;
    margin-bottom: 2px;
}

.info-item p {
    font-size: 14px;
    color: #ede9fe;
}

/* Right Side Form Card */
.form-card {
    background: rgba(255, 255, 255, 0.92);
    padding: 40px;
    border-radius: 22px;
    box-shadow: 0 15px 45px rgba(78, 57, 140, 0.16);
    border: 1px solid rgba(255, 255, 255, 0.95);
}

.form-card h1 {
    font-size: 28px;
    color: #39266e;
    margin-bottom: 8px;
}

.subtitle {
    color: #81759f;
    font-size: 14px;
    margin-bottom: 24px;
}

.form-group {
    margin-bottom: 18px;
}

.form-group label {
    display: block;
    font-size: 14.5px;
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
    font-size: 14.5px;
    transition: 0.3s;
}

textarea.form-control {
    height: 115px;
    resize: vertical;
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
    margin-top: 6px;
    transition: 0.3s;
}

.submit-btn:hover {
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

    .contact-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 500px) {
    .form-card, .contact-info-card {
        padding: 28px 22px;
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
        <li><a href="About.jsp">About</a></li>
        <li><a href="Contact.jsp" class="active">Contact</a></li>
        <li><a href="Update.jsp">Update</a></li>
        <li><a href="Delete.jsp">Delete</a></li>
    </ul>

    <div class="auth-buttons">
        <a href="login.jsp" class="btn-login">Login</a>
        <a href="Registration.jsp" class="btn-register">Register</a>
    </div>
</nav>

<!-- Main Contact Section -->
<div class="contact-wrapper">
    <div class="contact-grid">

        <!-- Left Info Box -->
        <div class="contact-info-card">
            <div>
                <h2>Get in Touch</h2>
                <p class="desc">
                    Have questions about your account, record updates, or need technical support? Reach out to us anytime and we'll get back to you shortly.
                </p>

                <div class="info-list">
                    <div class="info-item">
                        <div class="info-badge">&#9993;</div>
                        <div>
                            <h4>Email Us</h4>
                            <p>support@mywebsite.com</p>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-badge">&#9742;</div>
                        <div>
                            <h4>Call Us</h4>
                            <p>+91 98765 43210</p>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-badge">&#128205;</div>
                        <div>
                            <h4>Location</h4>
                            <p>India</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Form Box -->
        <div class="form-card">
            <h1>Send a Message</h1>
            <p class="subtitle">Fill out the form below and our team will respond soon.</p>

            <form action="ContactServlet" method="post">
                <div class="form-group">
                    <label for="fullName">Your Name</label>
                    <input type="text" id="fullName" name="fullName" class="form-control" placeholder="Enter your full name" required>
                </div>

                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" class="form-control" placeholder="Enter your email address" required>
                </div>

                <div class="form-group">
                    <label for="subject">Subject</label>
                    <input type="text" id="subject" name="subject" class="form-control" placeholder="How can we help you?" required>
                </div>

                <div class="form-group">
                    <label for="message">Message</label>
                    <textarea id="message" name="message" class="form-control" placeholder="Write your message here..." required></textarea>
                </div>

                <button type="submit" class="submit-btn">Send Message</button>
            </form>
        </div>

    </div>
</div>

<!-- Footer -->
<footer>
    &copy; 2026 MyWebsite. All rights reserved.
</footer>

</body>
</html>
