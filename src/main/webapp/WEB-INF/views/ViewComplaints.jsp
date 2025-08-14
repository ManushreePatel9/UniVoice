<%@page import="java.util.List"%>
<%@page import="com.bean.ComplaintBean"%>
<%@page import="com.bean.UniBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>View Complaints</title>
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

    /* Main Content */
    .content {
        padding: 2rem;
        max-width: 1200px;
        margin: auto;
    }

    .table-custom {
        background: white;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
    }
    .table-custom th, .table-custom td {
        padding: 12px 15px;
        text-align: left;
    }
    .table-custom th {
        background-color: #0d6efd;
        color: white;
    }
    .table-custom tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    /* Update/Delete Buttons */
    .btn-action {
        margin-right: 5px;
        font-weight: bold;
        transition: transform 0.2s, box-shadow 0.2s;
    }
    .btn-update {
        background-color: #198754;
        color: white;
        border: 2px solid #198754;
    }
    .btn-update:hover {
        background-color: #fff;
        color: #198754;
        box-shadow: 0 0 8px #198754;
        transform: scale(1.05);
    }
    .btn-delete {
        background-color: #dc3545;
        color: white;
        border: 2px solid #dc3545;
    }
    .btn-delete:hover {
        background-color: #fff;
        color: #dc3545;
        box-shadow: 0 0 8px #dc3545;
        transform: scale(1.05);
    }
</style>
</head>
<body>

<%
    UniBean user = (UniBean) session.getAttribute("ubean");
    String firstname = user.getFirstname();
    String lastname = user.getLastname();
    List<ComplaintBean> list = (List<ComplaintBean>) request.getAttribute("bean");
%>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container-fluid">
        <a class="navbar-brand text-white fw-bold">Student Portal</a>
        <div class="ms-auto d-flex align-items-center">
            <span class="user-name">Hello, <%= firstname %> <%= lastname %></span>
            <a href="logout" class="btn logout-btn">Logout</a>
        </div>
    </div>
</nav>

<!-- Main Content -->
<div class="content">
    <h2 class="mb-4">My Complaints</h2>
    <table class="table table-custom" width="100%">
        <thead>
            <tr>
                <th>Title</th>
                <th>Category</th>
                <th>Complaint</th>
                <th>Created At</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            if(list != null) {
                for(ComplaintBean c : list) {
        %>
            <tr>
                <td><%= c.getTitle() %></td>
                <td><%= c.getCategory() %></td>
                <td><%= c.getComplaint() %></td>
                <td><%= c.getCreated_at() %></td>
                <td><%= c.getStatus() %></td>
                <td>
                    <a href="updatecomplaint?complaint_id" class="btn btn-action btn-update btn-sm">Update</a>
                    <a href="deletecomplaint?complaint_id" class="btn btn-action btn-delete btn-sm" onclick="return confirm('Are you sure you want to delete this complaint?');">Delete</a>
                </td>
            </tr>
        <%
                }
            }
        %>
        </tbody>
    </table>
    <a href="welcomestudent" class="btn btn-primary mt-3">Back to Dashboard</a>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
