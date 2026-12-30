<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Update Records | MyWebsite</title>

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

/* Update Section */
.main-container {
    min-height: calc(100vh - 70px);
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 40px 20px;
}

.form-card {
    width: 100%;
    max-width: 500px;
    background: rgba(255, 255, 255, 0.9);
    padding: 40px;
    border-radius: 22px;
    box-shadow: 0 15px 45px rgba(78, 57, 140, 0.16);
    border: 1px solid rgba(255, 255, 255, 0.9);
}

.update-icon {
    font-size: 42px;
    text-align: center;
    margin-bottom: 12px;
}

.form-card h1 {
    text-align: center;
    font-size: 29px;
    color: #39266e;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #81759f;
    font-size: 14px;
    margin-bottom: 28px;
    line-height: 1.6;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    font-size: 15px;
    font-weight: 600;
    color: #44336f;
    margin-bottom: 9px;
}

.form-control {
    width: 100%;
    height: 49px;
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

select.form-control {
    cursor: pointer;
}

.update-btn {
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

.update-btn:hover {
    background: linear-gradient(135deg, #6d45c5, #40227f);
    box-shadow: 0 7px 18px rgba(84, 52, 162, 0.3);
    transform: translateY(-2px);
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
        <li><a href="Contact.jsp">Contact</a></li>
        <li><a href="Update.jsp" class="active">Update</a></li>
        <li><a href="Delete.jsp">Delete</a></li>
    </ul>

    <div class="auth-buttons">
        <a href="login.jsp" class="btn-login">Login</a>
        <a href="Registration.jsp" class="btn-register">Register</a>
    </div>

</nav>

<!-- Update Form -->
<div class="main-container">

    <div class="form-card">

        <div class="update-icon">&#9998;</div>

        <h1>Update Records</h1>

        <p class="subtitle">
            Enter your username and select what you want to update.
        </p>

        <form action="Update" method="get">

            <div class="form-group">
                <label for="Username">User Name</label>

                <input type="text"
                       id="Username"
                       class="form-control"
                       name="username"
                       placeholder="Enter your username"
                       required>
            </div>

            <div class="form-group">
                <label for="updateType">What do you want to update?</label>

                <select id="updateType"
                        name="updateType"
                        class="form-control"
                        required
                        onchange="showField()">

                    <option value="">-- Select an option --</option>
                    <option value="name">Update Name</option>
                    <option value="email">Update Email</option>
                    <option value="password">Update Password</option>

                </select>
            </div>

            <div class="form-group" id="newValueGroup" style="display:none;">

                <label id="newValueLabel" for="newValue">New Value</label>

                <input type="text"
                       id="newValue"
                       name="newValue"
                       class="form-control"
                       placeholder="Enter new value">

            </div>

            <button type="submit" class="update-btn">
                Update Record
            </button>

        </form>

    </div>

</div>

<script>
function showField() {

    var type = document.getElementById("updateType").value;

    var group = document.getElementById("newValueGroup");
    var label = document.getElementById("newValueLabel");
    var input = document.getElementById("newValue");

    if (type === "") {
        group.style.display = "none";
        input.required = false;
    }
    else {
        group.style.display = "block";
        input.required = true;

        if (type === "name") {
            label.innerHTML = "Enter New Name";
            input.placeholder = "Enter your new name";
            input.type = "text";
        }
        else if (type === "email") {
            label.innerHTML = "Enter New Email";
            input.placeholder = "Enter your new email";
            input.type = "email";
        }
        else if (type === "password") {
            label.innerHTML = "Enter New Password";
            input.placeholder = "Enter your new password";
            input.type = "password";
        }
    }
}
</script>

</body>
</html>