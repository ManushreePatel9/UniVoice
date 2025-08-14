<%@ page import="com.bean.UniBean"%>
<%@ page import="java.util.List"%>
<%@ page import="com.bean.ComplaintBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Welcome Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: #f5f7fa;
        margin: 0;
        padding: 0;
    }

    /* Navbar */
    .navbar-custom {
        background: linear-gradient(90deg, #0d6efd, #6610f2);
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        padding: 0.7rem 1rem;
    }
    .navbar-custom .logout-btn {
        border: 2px solid #ff4b5c;
        color: #fff;
        background-color: #ff4b5c;
        font-weight: bold;
        transition: all 0.3s ease;
    }
    .navbar-custom .logout-btn:hover {
        background-color: #fff;
        color: #ff4b5c;
        border: 2px solid #ff4b5c;
        box-shadow: 0 0 10px #ff4b5c;
        transform: scale(1.05);
    }
    .navbar-custom .user-name {
        color: #fff;
        font-weight: 600;
        margin-right: 1rem;
        font-size: 1.1rem;
    }

    /* Sidebar */
    .sidebar {
        position: fixed;
        top: 60px;
        left: 0;
        width: 220px;
        height: 100%;
        background: #fff;
        box-shadow: 2px 0 8px rgba(0,0,0,0.1);
        padding-top: 1rem;
        display: flex;
        flex-direction: column;
        gap: 0.5rem;
        animation: slideIn 0.5s ease forwards;
    }
    .sidebar a {
        padding: 12px 20px;
        color: #0d6efd;
        text-decoration: none;
        font-weight: 500;
        border-left: 4px solid transparent;
        transition: all 0.3s ease;
        border-radius: 0 20px 20px 0;
    }
    .sidebar a:hover {
        background-color: #0d6efd;
        color: #fff;
        border-left: 4px solid #6610f2;
        transform: translateX(5px);
    }

    /* Content */
    .content {
        margin-left: 240px;
        padding: 2rem;
    }
    .welcome-text {
        font-size: 1.5rem;
        margin-bottom: 2rem;
    }

    @keyframes slideIn {
        from { opacity: 0; transform: translateX(-100%); }
        to { opacity: 1; transform: translateX(0); }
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
<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container-fluid">
        <a class="navbar-brand text-white fw-bold">UniVoice</a>
        <div class="ms-auto d-flex align-items-center">
            <span class="user-name">Hello, <%= firstname %> <%= lastname %></span>
            <a href="logout" class="btn logout-btn">Logout</a>
        </div>
    </div>
</nav>

<div class="sidebar">
    <a href="profile">📄 Profile</a>
    <a href="edit1">✏️ Edit Profile</a>
    <a href="newcomplain">📝 New Complain</a>
    <a href="viewcomplaints">📂 View Complaints</a>
</div>

<div class="content">
    <p class="welcome-text">Welcome <%= firstname %> <%= lastname %>! You are logged in as a Student.</p>
    <p>Select an option from the sidebar to continue.</p>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
