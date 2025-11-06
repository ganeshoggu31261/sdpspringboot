<%@page import="com.klef.jfsd.sdp.model.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<style>
    /* Container for the dashboard aligned to the left */
    .dashboard-container {
        margin: 20px;
        display: flex;
        flex-direction: column;
        align-items: flex-start;
        width: 40%; /* Slightly larger width */
        margin-top: 30px;
        margin-left: 30px;
    }
    
    /* Card styling */
    .card {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background-color: #fff; /* White background */
        border-radius: 20px;
        padding: 40px;
        margin-bottom: 20px;
        width: 100%;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
        position: relative;
        transition: transform 0.3s, box-shadow 0.3s;
        overflow: hidden;
    }

    /* Add hover effect for card */
    .card:hover {
        transform: translateY(-10px);
        box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
    }

    /* Card title styling */
    .card-title {
        font-size: 26px;
        font-weight: bold;
        color: #34495e; /* Deep blue-gray color */
        margin: 0;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    /* Adding icon next to title */
    .card-title i {
        font-size: 30px;
        color: #34495e; /* Icon color matching text */
    }

    /* Circle for the number count */
    .circle {
        border: 3px solid #34495e;
        border-radius: 50%;
        width: 90px;
        height: 90px;
        display: flex;
        justify-content: center;
        align-items: center;
        font-size: 28px;
        font-weight: bold;
        color: #34495e;
        background: rgba(52, 73, 94, 0.1); /* Slightly transparent background */
    }

    /* View button styling */
    .view-button {
        background-color: #34495e;
        color: #fff;
        padding: 12px 24px;
        border: none;
        border-radius: 10px;
        font-size: 16px;
        text-decoration: none;
        display: inline-block;
        margin-top: 15px;
        transition: background-color 0.3s;
    }

    /* View button hover effect */
    .view-button:hover {
        background-color: #2c3e50; /* Darker shade on hover */
        cursor: pointer;
    }

</style>
</head>

<body>
<%@include file="adminnavbar.jsp" %>

<div class="dashboard-container">
    <!-- Card for Total Politicians -->
   
    <div class="card">
        <div>
            <p class="card-title"><i class="icon">👔</i> Total Politicians</p>
            <a href="viewallpoli" class="view-button">View</a>
        </div>
        <div class="circle"><c:out value="${count2}"></c:out></div>
    </div>
    
    <!-- Card for Total Citizens -->
    <div class="card">
        <div>
            <p class="card-title"><i class="icon">👥</i> Total Citizens</p>
            <a href="viewallciti" class="view-button">View</a>
        </div>
        <div class="circle"><c:out value="${count1}"></c:out></div>
    </div>
</div>
</body>
</html>
