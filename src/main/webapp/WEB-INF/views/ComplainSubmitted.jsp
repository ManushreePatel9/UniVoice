<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="com.bean.UniBean"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Complaint Submitted</title>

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

    /* Confirmation Card */
    .card-confirm {
        background: white;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        width: 100%;
        max-width: 600px;
        text-align: center;
        animation: fadeInUp 0.8s ease-out;
    }
    @keyframes fadeInUp {
        0% { opacity: 0; transform: translateY(30px); }
        100% { opacity: 1; transform: translateY(0); }
    }

    .card-confirm h1 {
        font-size: 1.8rem;
        margin-bottom: 15px;
        color: #0d6efd;
    }

    .card-confirm h2 {
        font-size: 1.2rem;
        color: #555;
        margin-bottom: 25px;
    }

    /* Back Button */
    .back-btn {
        display: inline-block;
        padding: 10px 25px;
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

<!-- Confirmation Card -->
<div class="card-confirm mt-4">
    <h1>Complaint Submitted Successfully!</h1>
    <h2>We will get back to you very soon. Sorry for the inconvenience.</h2>
    <a href="welcomestudent" class="back-btn">← Back to Dashboard</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
