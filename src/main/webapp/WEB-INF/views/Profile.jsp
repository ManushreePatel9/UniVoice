<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="com.bean.UniBean"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Details</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #f0f2f5, #e4e7eb);
        min-height: 100vh;
        padding-top: 70px;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    /* Navbar */
    .navbar-custom {
        background: linear-gradient(90deg, #0d6efd, #084298);
        padding: 10px 20px;
    }
    .navbar-custom .navbar-brand {
        font-weight: bold;
        color: white !important;
    }
    .navbar-custom .navbar-text {
        color: white;
        margin-right: 15px;
    }
    .logout-btn {
        border: 2px solid red;
        color: white;
        background-color: red;
        font-weight: bold;
        transition: 0.3s;
    }
    .logout-btn:hover {
        background-color: white;
        color: red;
        border: 2px solid red;
        box-shadow: 0 0 10px red;
    }

    /* User Details Card */
    .card-details {
        background: white;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        width: 100%;
        max-width: 500px;
        animation: fadeInUp 0.8s ease-out;
        text-align: left;
    }
    @keyframes fadeInUp {
        0% { opacity: 0; transform: translateY(30px); }
        100% { opacity: 1; transform: translateY(0); }
    }
    .detail-item {
        font-weight: 600;
        margin-bottom: 10px;
        padding: 10px;
        border-bottom: 1px solid #ddd;
    }
    .detail-item:last-child {
        border-bottom: none;
    }

    /* Back Button */
    .back-btn {
        display: inline-block;
        margin-top: 20px;
        padding: 10px 20px;
        color: #0d6efd;
        border: 2px solid #0d6efd;
        border-radius: 8px;
        text-decoration: none;
        font-weight: 600;
        transition: 0.3s;
    }
    .back-btn:hover {
        background-color: #0d6efd;
        color: white;
    }
</style>
</head>
<body>

<%
    UniBean user = (UniBean) session.getAttribute("ubean");
    String firstname = user.getFirstname();
    String lastname = user.getLastname();
%>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom fixed-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">UniVoice</a>
        <div class="d-flex ms-auto">
            <span class="navbar-text"><%= firstname %> <%= lastname %></span>
            <a href="logout" class="btn logout-btn">Logout</a>
        </div>
    </div>
</nav>

<!-- User Details Card -->
<div class="card-details mt-4">
    <h3 class="text-center mb-4">User Details</h3>
    <div class="detail-item"><strong>First Name:</strong> ${bean.firstname}</div>
    <div class="detail-item"><strong>Last Name:</strong> ${bean.lastname}</div>
    <div class="detail-item"><strong>Email:</strong> ${bean.email}</div>
    <div class="detail-item"><strong>Password:</strong> ${bean.password}</div>
    <div class="detail-item"><strong>Role:</strong> ${bean.role}</div>
    <div class="detail-item"><strong>Created At:</strong> ${bean.created_at}</div>

    <a href="welcomestudent" class="back-btn">← Back to Dashboard</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
