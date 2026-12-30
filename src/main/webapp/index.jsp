<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home | MyWebsite</title>
    <style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        background-color: #f5f3ff;
        color: #1e1b4b;
        display: flex;
        flex-direction: column;
        min-height: 100vh;
    }

    /* Navbar */
    .navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: linear-gradient(110deg, #17153b, #302b63, #44318d);
        padding: 16px 48px;
        box-shadow: 0 5px 25px rgba(49, 46, 129, 0.25);
        position: sticky;
        top: 0;
        z-index: 1000;
    }

    .navbar .logo {
        color: #ffffff;
        font-size: 24px;
        font-weight: 800;
        text-decoration: none;
        letter-spacing: -0.5px;
    }

    .navbar .logo span {
        color: #a5f3fc;
    }

    .nav-links {
        list-style: none;
        display: flex;
        gap: 10px;
    }

    .nav-links li a {
        color: #ddd6fe;
        text-decoration: none;
        font-size: 15px;
        font-weight: 500;
        padding: 9px 16px;
        border-radius: 8px;
        transition: all 0.3s ease;
    }

    .nav-links li a:hover,
    .nav-links li a.active {
        background: linear-gradient(135deg, #6366f1, #818cf8);
        color: #ffffff;
        box-shadow: 0 5px 15px rgba(99, 102, 241, 0.4);
    }

    .nav-links li a.nav-update:hover {
        background: #e9a23b;
        color: #ffffff;
        box-shadow: 0 4px 14px rgba(233, 162, 59, 0.35);
    }

    .nav-links li a.nav-delete:hover {
        background: #e76f91;
        color: #ffffff;
        box-shadow: 0 4px 14px rgba(231, 111, 145, 0.35);
    }

    .auth-buttons {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .auth-buttons a {
        text-decoration: none;
        font-size: 14px;
        font-weight: 600;
        padding: 9px 20px;
        border-radius: 8px;
        transition: all 0.3s ease;
    }

    .btn-login {
        color: #a5f3fc;
        border: 1.5px solid #67e8f9;
        background: transparent;
    }

    .btn-login:hover {
        background: #67e8f9;
        color: #172554;
        box-shadow: 0 5px 15px rgba(103, 232, 249, 0.3);
    }

    .btn-register {
        background: linear-gradient(135deg, #10b981, #059669);
        color: #ffffff;
        border: 1.5px solid #10b981;
    }

    .btn-register:hover {
        background: linear-gradient(135deg, #059669, #047857);
        box-shadow: 0 5px 15px rgba(16, 185, 129, 0.35);
    }

    /* Hero Section */
    .main-section {
        flex: 1;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        padding: 55px 24px;
        background:
            radial-gradient(circle at 10% 15%, #e0e7ff 0%, transparent 35%),
            radial-gradient(circle at 90% 85%, #fce7f3 0%, transparent 35%),
            linear-gradient(135deg, #f5f3ff, #eff6ff, #faf5ff);
    }

    .hero-header {
        text-align: center;
        max-width: 680px;
        margin-bottom: 48px;
    }

    .hero-header h1 {
        font-size: 42px;
        font-weight: 800;
        color: #211d4e;
        margin-bottom: 14px;
    }

    .hero-header h1 span {
        background: linear-gradient(90deg, #4f46e5, #7c3aed, #2563eb);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .hero-header p {
        font-size: 17px;
        color: #64748b;
        line-height: 1.6;
    }

    /* Feature Boxes Grid */
    .features-grid {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 28px;
        max-width: 1120px;
        width: 100%;
    }

    .feature-box {
        background: rgba(255, 255, 255, 0.92);
        border-radius: 18px;
        padding: 40px 28px;
        text-align: center;
        box-shadow: 0 10px 30px rgba(49, 46, 129, 0.09);
        border: 1px solid rgba(255, 255, 255, 0.9);
        border-top: 4px solid #6366f1;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: space-between;
    }

    .feature-box:hover {
        transform: translateY(-8px);
        box-shadow: 0 20px 40px rgba(49, 46, 129, 0.16);
    }

    .card-create {
        border-top-color: #10b981;
    }

    .card-update {
        border-top-color: #e9a23b;
    }

    .card-delete {
        border-top-color: #e76f91;
    }

    .icon-circle {
        width: 58px;
        height: 58px;
        border-radius: 16px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 26px;
        margin-bottom: 20px;
    }

    .card-create .icon-circle {
        background: linear-gradient(135deg, #d1fae5, #a7f3d0);
        color: #047857;
    }

    .card-update .icon-circle {
        background: linear-gradient(135deg, #fef3c7, #fde68a);
        color: #b45309;
    }

    .card-delete .icon-circle {
        background: linear-gradient(135deg, #fce7f3, #fbcfe8);
        color: #be185d;
    }

    .feature-box h3 {
        font-size: 22px;
        font-weight: 700;
        color: #27235a;
        margin-bottom: 12px;
    }

    .feature-box p {
        font-size: 15px;
        color: #64748b;
        line-height: 1.6;
        margin-bottom: 28px;
        max-width: 280px;
    }

    /* Action Buttons */
    .feature-btn {
        display: inline-block;
        padding: 10px 24px;
        font-size: 14px;
        font-weight: 600;
        text-decoration: none;
        border-radius: 9px;
        transition: all 0.3s ease;
    }

    .btn-create {
        color: #047857;
        border: 1.5px solid #10b981;
        background: #ecfdf5;
    }

    .btn-create:hover {
        background: linear-gradient(135deg, #10b981, #059669);
        color: #ffffff;
        box-shadow: 0 6px 16px rgba(16, 185, 129, 0.3);
    }

    .btn-update {
        color: #b45309;
        border: 1.5px solid #e9a23b;
        background: #fffbeb;
    }

    .btn-update:hover {
        background: linear-gradient(135deg, #fbbf24, #d97706);
        color: #ffffff;
        box-shadow: 0 6px 16px rgba(233, 162, 59, 0.3);
    }

    .btn-delete {
        color: #be185d;
        border: 1.5px solid #e76f91;
        background: #fff1f5;
    }

    .btn-delete:hover {
        background: linear-gradient(135deg, #ec4899, #db2777);
        color: #ffffff;
        box-shadow: 0 6px 16px rgba(231, 111, 145, 0.3);
    }

    /* Footer */
    footer {
        text-align: center;
        padding: 18px;
        background: linear-gradient(110deg, #17153b, #302b63, #44318d);
        color: #c4b5fd;
        font-size: 14px;
    }

    /* Mobile & Tablet Responsive */
    @media (max-width: 920px) {
        .navbar {
            flex-direction: column;
            gap: 14px;
            padding: 16px 20px;
        }

        .nav-links {
            flex-wrap: wrap;
            justify-content: center;
        }

        .features-grid {
            grid-template-columns: 1fr;
            max-width: 440px;
        }

        .hero-header h1 {
            font-size: 32px;
        }
    }
</style>
</head>
<body>

    <nav class="navbar">
        <a href="index.jsp" class="logo">My<span>Website</span></a>

        <ul class="nav-links">
            <li><a href="index.jsp" class="active">Home</a></li>
            <li><a href="About.jsp">About</a></li>
            <li><a href="Contact.jsp">Contact</a></li>
            <li><a href="Update.jsp" class="nav-update">Update</a></li>
            <li><a href="Delete.jsp" class="nav-delete">Delete</a></li>
        </ul>

        <div class="auth-buttons">
            <a href="login.jsp" class="btn-login">Login</a>
            <a href="Registration.jsp" class="btn-register">Register</a>
        </div>
    </nav>

    <section class="main-section">
        <div class="hero-header">
            <h1>Welcome to <span>MyWebsite</span></h1>
            <p>Manage your user accounts and records effortlessly with a clean, fast, and modern interface.</p>
        </div>

        <div class="features-grid">
            <div class="feature-box card-create">
                <div class="icon-circle">&#128100;</div>
                <h3>Create Account</h3>
                <p>New to MyWebsite? Register now to set up your profile and start managing entries.</p>
                <a href="register.html" class="feature-btn btn-create">Go to Register</a>
            </div>

            <div class="feature-box card-update">
                <div class="icon-circle">&#9998;</div>
                <h3>Update Records</h3>
                <p>Need to edit existing information? Keep your profile and entries up to date.</p>
                <a href="Update.jsp" class="feature-btn btn-update">Go to Update</a>
            </div>

            <div class="feature-box card-delete">
                <div class="icon-circle">&#128465;</div>
                <h3>Delete Records</h3>
                <p>Remove outdated or unwanted entries from your records safely and cleanly.</p>
                <a href="Delete.jsp" class="feature-btn btn-delete">Go to Delete</a>
            </div>
        </div>
    </section>

    <footer>
