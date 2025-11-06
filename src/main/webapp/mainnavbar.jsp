<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SDP Project</title>
<style>
body {
    background-color: #E3F2FD;
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

h3 {
    color: #ffffff; /* Change heading color */
    margin-top: 10px;
    font-size: 1.5em;
}

.navbar1 {
    display: flex;
    align-items: center; /* Align items vertically */
    justify-content: space-between; /* Space out title and buttons */
    background-color: #335C81;
    padding: 12px 20px; /* Added padding for better spacing */
    box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
}

.navbar1 .title {
    display: flex;
    align-items: center; /* Center icon with title */
}

.navbar1 .title img {
    height: 40px; /* Adjust icon size */
    margin-right: 10px; /* Space between icon and title */
}

.navbar1 a {
    color: #ffffff; /* Change link color */
    text-decoration: none;
    padding: 12px 20px;
    text-transform: uppercase;
    font-weight: bold;
    transition: background-color 0.3s;
    margin-right: 30px;
}

.navbar1 a:hover {
    background-color: #5679A6; /* Hover color */
    border-radius: 4px;
}

.dropdown {
    position: relative;
    display: inline-block;
}

.dropbtn {
    background-color: #335C81;
    color: #ffffff; /* Change button text color */
    padding: 12px 20px;
    border: none;
    cursor: pointer;
    font-weight: bold;
    text-transform: uppercase;
    font-size: 17px;
    transition: background-color 0.3s; /* Smooth transition */
}

.dropdown-content {
    display: none;
    position: absolute;
    background-color: #5679A6;
    min-width: 160px;
    box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.2);
    z-index: 1;
}

.dropdown-content a {
    color: #ffffff; /* Change dropdown link color */
    padding: 12px 16px;
    text-decoration: none;
    display: block;
    font-weight: normal;
}

.dropdown-content a:hover {
    background-color: #A0C1D1; /* Dropdown hover color */
}

.dropdown:hover .dropdown-content {
    display: block; /* Show the dropdown content on hover */
}

.dropdown.active .dropdown-content {
    display: block; /* Show dropdown when active */
}

/* Responsive behavior */
@media (max-width: 768px) {
    .navbar1 {
        flex-direction: column;
        align-items: center;
    }

    .navbar1 a, .dropdown .dropbtn {
        padding: 10px;
        margin: 5px;
        font-size: 14px; /* Font size adjustment */
    }
}
</style>
</head>
<body>
    
    <div class="navbar1">
        <div class="title">
            <img src="https://files.oaiusercontent.com/file-SY5L532sqjGy0criE0dmz0oT?se=2024-11-14T16%3A41%3A52Z&sp=r&sv=2024-08-04&sr=b&rscc=max-age%3D604800%2C%20immutable%2C%20private&rscd=attachment%3B%20filename%3D14a02497-4f79-4e3b-bb8f-12486bb7a8db.webp&sig=PTR9Wje/zU8tGc3HV986AUZTH5N9vSL1Ien2yyIOEGU%3D" alt="Logo" />
            <h3>Connect4Change</h3>
        </div>
        <div style="margin-left: auto;"> <!-- This will push the buttons to the right -->
            <a href="/">Home</a>
            <a href="citireg">User SignUp</a>
            <div class="dropdown">
                <button class="dropbtn">Login</button>
                <div class="dropdown-content">
                    <a href="adminlogin">Admin Login</a>
                  <!--   <a href="polilogin">Politician Login</a> -->
                    <a href="citilogin">User Login</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
