<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Signup - UniCare</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #0d6efd, #084298);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .form-card {
        background: white;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        width: 100%;
        max-width: 420px;
        animation: fadeInUp 0.8s ease-out;
    }
    @keyframes fadeInUp {
        0% { opacity: 0; transform: translateY(30px); }
        100% { opacity: 1; transform: translateY(0); }
    }
    .form-control:focus {
        box-shadow: 0 0 10px rgba(13,110,253,0.5);
        border-color: #0d6efd;
    }
    .btn-primary {
        background: linear-gradient(90deg, #0d6efd, #084298);
        border: none;
        transition: 0.3s;
    }
    .btn-primary:hover {
        transform: scale(1.05);
    }
    .form-text a {
        color: #0d6efd;
        text-decoration: none;
    }
    .form-text a:hover {
        text-decoration: underline;
    }
    .error-msg {
        color: red;
        font-size: 0.85rem;
        margin-left: 5px;
    }
    .form-label {
        display: flex;
        align-items: center;
        justify-content: space-between;
    }
</style>
</head>
<body>

<div class="form-card">
    <h3 class="text-center mb-4">Create Your Account</h3>
    <form action="signup" method="post">
        
        <div class="mb-3">
            <label class="form-label">
                <span>Enrollment No</span>
                <span class="error-msg">${result.getFieldError("enrollment").getDefaultMessage()}</span>
            </label>
            <input type="text" class="form-control" name="enrollment" value="${bean.enrollment }">
        </div>
        
        <div class="mb-3">
            <label class="form-label">
                <span>First Name</span>
                <span class="error-msg">${result.getFieldError("firstname").getDefaultMessage()}</span>
            </label>
            <input type="text" class="form-control" name="firstname" value="${bean.firstname }">
        </div>
        
        <div class="mb-3">
            <label class="form-label">
                <span>Last Name</span>
                <span class="error-msg">${result.getFieldError("lastname").getDefaultMessage()}</span>
            </label>
            <input type="text" class="form-control" name="lastname" value="${bean.lastname }">
        </div>
        
        <div class="mb-3">
            <label class="form-label">
                <span>Email</span>
                <span class="error-msg">${result.getFieldError("email").getDefaultMessage()}</span>
            </label>
            <input type="text" class="form-control" name="email" value="${bean.email}">
        </div>
        
        <div class="mb-3">
            <label class="form-label">
                <span>Password</span>
                <span class="error-msg">${result.getFieldError("password").getDefaultMessage()}</span>
            </label>
            <input type="password" class="form-control" name="password" value="${bean.password }">
        </div>
        
        <button type="submit" class="btn btn-primary w-100">Sign Up</button>
        
        <p class="form-text text-center mt-3">
            Already have an account? <a href="login">Login here</a>
        </p>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
