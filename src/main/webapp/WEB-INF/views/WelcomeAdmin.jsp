<%@ page import="com.bean.UniBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome Admin</title>
</head>
<body>

<%
    UniBean admin = (UniBean) session.getAttribute("abean");

        String firstname = admin.getFirstname();
        String lastname = admin.getLastname();
 
%>

<h1>Welcome Admin <%= firstname %> <%= lastname %></h1>
</body>
</html>
