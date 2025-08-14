<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@page import="com.bean.UniBean"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>New Complaint</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: #f5f5f5;
        padding-top: 70px;
    }
    .navbar-brand {
        font-weight: bold;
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
    .form-container {
        max-width: 600px;
        margin: auto;
        background: white;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
    }
    .form-label {
        font-weight: 600;
    }
    input.form-control, select.form-control, textarea.form-control {
        border-radius: 8px;
        padding: 10px;
        margin-top: 5px;
        margin-bottom: 15px;
        border: 1px solid #ced4da;
        transition: 0.3s;
    }
    input.form-control:focus, select.form-control:focus, textarea.form-control:focus {
        border-color: #0d6efd;
        box-shadow: 0 0 5px rgba(13,110,253,0.5);
        outline: none;
    }
    .back-link {
        display: inline-block;
        margin-top: 15px;
        text-decoration: none;
        color: #0d6efd;
        transition: 0.3s;
    }
    .back-link:hover {
        color: #0a58ca;
        text-decoration: underline;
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
<nav class="navbar navbar-expand-lg navbar-dark bg-primary fixed-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">UniVoice</a>
        <div class="d-flex">
            <span class="navbar-text me-3"><%= firstname %> <%= lastname %></span>
            <a href="logout" class="btn logout-btn">Logout</a>
        </div>
    </div>
</nav>

<!-- Complaint Form -->
<div class="form-container mt-4">
    <h2 class="mb-4">Submit New Complaint</h2>
    <form action="submitcomplaint" method="post">
        <label for="title" class="form-label">Complaint Title:</label>
        <span class="text-danger">${result.getFieldError("title").getDefaultMessage() }</span>
        <input type="text" id="title" name="title" class="form-control" value="${bean.title }">

        <label for="category" class="form-label">Category:</label>
        <span class="text-danger">${result.getFieldError("category").getDefaultMessage() }</span>
        <select id="category" name="category" class="form-control">
          <option value="" >Select Category</option>
          <option value="academic" ${category.value=="academic"?"selected":""}>Academic</option>
          <option value="library" ${category.value=="library"?"selected":""}>Library</option>
          <option value="hostel" ${category.value=="hostel"?"selected":""} >Hostel</option>
          <option value="staff"  ${category.value=="staff"?"selected":""}>Staff</option>
          <option value="lab"  ${category.value=="lab"?"selected":""}>Lab</option>
          <option value="canteen"  ${category.value=="canteen"?"selected":""}>Canteen</option>
          <option value="other"  ${category.value=="other"?"selected":""}>Other</option>
        </select>

        <label for="complaint" class="form-label">Complaint Details:</label>
        <span class="text-danger">${result.getFieldError("complaint").getDefaultMessage()}</span>
        <textarea id="complaint" name="complaint" rows="5" class="form-control">${bean.complaint}</textarea>

        <button type="submit" class="btn btn-primary w-100">Submit Complaint</button>
    </form>

    <a href="welcomestudent" class="back-link">← Back to Dashboard</a>
</div>

</body>
</html>
