<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, Helvetica, sans-serif;
        background-color: #BAC095;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .login-container {
        background: white;
        padding: 40px;
        width: 350px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        text-align: center;
    }

    h2 {
        margin-bottom: 25px;
        color: #333;
    }

    label {
        display: block;
        text-align: left;
        margin-top: 15px;
        font-weight: bold;
        color: #444;
    }

    input[type="email"],
    input[type="password"] {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border-radius: 6px;
        border: 1px solid #ccc;
        outline: none;
    }

    input:focus {
        border-color: #BAC095;
        box-shadow: 0 0 5px rgba(186,192,149,0.6);
    }

    input[type="submit"] {
        width: 100%;
        margin-top: 20px;
        padding: 12px;
        border: none;
        border-radius: 8px;
        background-color: #BAC095;
        color: white;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background-color: #9FA87B;
        transform: scale(1.03);
    }

    .forgot-link {
        display: block;
        margin-top: 15px;
        text-decoration: none;
        color: #BAC095;
        font-weight: bold;
    }

    .forgot-link:hover {
        text-decoration: underline;
    }

    .message {
        margin-top: 15px;
        color: red;
    }
</style>

</head>
<body>

<div class="login-container">
    <h2>Login</h2>

    <!-- Changed method to POST (recommended) -->
    <form action="login" method="get">

        <label>Email</label>
        <input type="email" name="email" required />

        <label>Password</label>
        <input type="password" name="password" required />

        <input type="submit" value="Login" />

    </form>

    <a class="forgot-link" href="forgot">Forgot Password?</a>

    <p class="message">${message}</p>
</div>

</body>
</html>