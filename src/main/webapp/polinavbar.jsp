<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Spring Boot MVC SDP Project</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        body {
            background-color: #E3F2FD;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        h2 {
            color: #333;
            margin-top: 20px;
            font-size: 1.5em;
            text-align: center;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #335C81;
            padding: 15px 20px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
        }

        /* Logo and title styling */
        .navbar .title {
            display: flex;
            align-items: center;
        }

        .navbar .title img {
            height: 40px;
            margin-right: 10px;
        }

        .navbar .title h3 {
            color: white;
            font-size: 1.5em;
            margin: 0;
        }

        .navbar-center {
            margin-left: auto;
            display: flex;
            align-items: center;
        }

        /* Make font size consistent across navbar links and profile icon */
        .navbar-center a, .profile-icon {
            color: white;
            text-decoration: none;
            padding: 12px 20px;
            text-transform: uppercase;
            font-weight: bold;
            font-size: 16px;  /* Consistent font size */
            transition: background-color 0.3s;
        }

        .navbar-center a:hover, .profile-icon:hover {
            background-color: #5679A6;
            border-radius: 4px;
        }

        /* Profile dropdown styling */
        .dropdown {
            position: relative;
        }

        .dropdown-content {
            display: none;
            position: absolute;
            right: 0;
            background-color: #335C81;
            min-width: 160px;
            z-index: 1;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            font-size:16px;
        }

        .dropdown-content a {
            color: white;
            padding: 12px 16px;
            text-decoration: none;
            display: block;
            font-size: 19px;
            
        }

        .dropdown-content a:hover {
            background-color: #5679A6;
        }

        .dropdown:hover .dropdown-content {
            display: block;
        }

        /* Responsive behavior */
        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
            }

            .navbar-center {
                flex-direction: column;
                align-items: center;
            }

            .navbar-center a, .profile-icon {
                padding: 10px;
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
    <div class="navbar">
        <!-- Logo and Title Section -->
        <div class="title">
            <img src="https://files.oaiusercontent.com/file-SY5L532sqjGy0criE0dmz0oT?se=2024-11-14T16%3A41%3A52Z&sp=r&sv=2024-08-04&sr=b&rscc=max-age%3D604800%2C%20immutable%2C%20private&rscd=attachment%3B%20filename%3D14a02497-4f79-4e3b-bb8f-12486bb7a8db.webp&sig=PTR9Wje/zU8tGc3HV986AUZTH5N9vSL1Ien2yyIOEGU%3D" alt="Logo" />
            <h3>Connect4Change</h3>
        </div>

        <!-- Navbar Links -->
        <div class="navbar-center">
            <a href="polihome">Home</a>
            <a href="viewcitizenissuebycons">Issues</a>
            <a href="addevent">Add Events</a>
        </div>

        <!-- Profile Dropdown -->
        <div class="dropdown">
            <div class="profile-icon">
                <i class="fas fa-user"></i> <!-- Profile icon -->
            </div>
            <div class="dropdown-content">
                <a href="poliprofile">Profile</a>
                <a href="viewallfeedbacks">View Feedback</a>
                <a href="polilogout">Logout</a>
            </div>
        </div>
    </div>
</body>
</html>
