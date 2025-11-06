	<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&display=swap');

        body {
            font-family: 'Montserrat', sans-serif;
            background: linear-gradient(to bottom right, #e2e2e2, #ffffff);
            margin: 0;
            padding: 0;
        }

        .form-container {
            display: flex;
            max-width: 1200px;
            margin: 50px auto;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
            overflow: hidden;
        }

        .form-content {
            flex: 1;
            padding: 20px;
        }

        h3 {
            text-align: center;
            color: #333;
            font-weight: 600;
            font-size: 2em;
            margin-bottom: 20px;
        }

        .image-container {
            flex-basis: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .image-container img {
            max-width: 90%;
            height: auto;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
            width: 100%;
            height: 60%;
        }

        .separator {
            width: 2px;
            background-color: #335C81;
            height: auto;
            margin: 0 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        td {
            padding: 15px;
        }

        label {
            font-weight: 600;
            color: #555;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="number"],
        input[type="file"] {
            width: 100%;
            padding: 12px;
            border: 2px solid #ccc;
            border-radius: 8px;
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="password"]:focus,
        input[type="number"]:focus {
            border-color: #007bff;
            box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
            outline: none;
        }

        input[type="radio"] {
            margin-right: 5px;
        }

        .button-container {
            margin-top: 30px;
            text-align: center;
        }

        input[type="submit"],
        input[type="reset"] {
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
            font-weight: bold;
            font-size: 1em;
        }

        input[type="submit"] {
            background-color: #335C81;
            color: white;
        }

        input[type="reset"] {
            background-color: #335C81;
            color: white;
        }

        input[type="submit"]:hover,
        input[type="reset"]:hover {
            background-color: #2A4B68;
            transform: scale(1.05);
        }

        @media (max-width: 600px) {
            .form-container {
                flex-direction: column;
                padding: 20px;
            }

            .image-container {
                display: none;
            }

            h3 {
                font-size: 1.5em;
            }

            input[type="submit"],
            input[type="reset"] {
                width: 100%;
                margin-top: 10px;
            }
        }
    </style>
</head>
<body>
<%@ include file="mainnavbar.jsp" %>

<div class="form-container">
    <div class="image-container">
        <img src="https://static.vecteezy.com/system/resources/thumbnails/003/689/224/small/online-registration-or-sign-up-login-for-account-on-smartphone-app-user-interface-with-secure-password-mobile-application-for-ui-web-banner-access-cartoon-people-illustration-vector.jpg" alt="Registration Image" />
    </div>
    
    <div class="separator"></div>

    <div class="form-content">
        <h3><u>User Registration</u></h3>
        <c:out value="${message}"></c:out>
        <form method="post" action="registerUser" enctype="multipart/form-data">
            <table>
                <tr>
                    <td><label for="name">Enter Name</label></td>
                    <td><input type="text" id="name" name="name" required/></td>
                </tr>
                <tr>
                    <td><label>Select Gender</label></td>
                    <td>
                        <input type="radio" id="male" name="gender" value="MALE" required/>
                        <label for="male">Male</label>
                        <input type="radio" id="female" name="gender" value="FEMALE" required/>
                        <label for="female">Female</label>
                        <input type="radio" id="others" name="gender" value="OTHERS" required/>
                        <label for="others">Others</label>
                    </td>
                </tr>
                <tr>
                    <td><label for="address">Enter Address</label></td>
                    <td><input type="text" id="address" name="address" required/></td>
                </tr>
                <tr>
                    <td><label for="email">Enter Email ID</label></td>
                    <td><input type="email" id="email" name="email" required/></td>
                </tr>
                <tr>
                    <td><label for="password">Enter Password</label></td>
                    <td><input type="password" id="password" name="password" required/></td>
                </tr>
                <tr>
                    <td><label for="phone">Enter Phone No</label></td>
                    <td><input type="number" id="phone" name="phone" required/></td>
                </tr>
               <!--  <tr>
                    <td><label for="userImage">Upload Image</label></td>
                    <td><input type="file" id="userImage" name="userImage" required/></td>
                </tr> -->
                <tr>
                    <td colspan="2" class="button-container">
                        <input type="submit" value="Register" />
                        <input type="reset" value="Clear" />
                    </td>
                </tr>
            </table>
        </form>
    </div>
</div>
</body>
</html>
giev for this controller code model code and repository code and serive  interface and service impl 