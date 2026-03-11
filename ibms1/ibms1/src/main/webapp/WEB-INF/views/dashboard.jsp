<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.jsp.ibms1.entity.Users" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, Helvetica, sans-serif;
        background-color: #BAC095;
    }

    .header {
        background-color: #9FA87B;
        padding: 15px;
        color: white;
        text-align: center;
        font-size: 22px;
        font-weight: bold;
        letter-spacing: 1px;
    }

    .dashboard-wrapper {
        display: flex;
        justify-content: center;
        align-items: center;
        height: 90vh;
    }

    .dashboard-container {
        background: white;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        text-align: center;
        width: 380px;
    }

    .welcome-text {
        font-size: 18px;
        margin-bottom: 10px;
        color: #444;
    }

    .balance {
        font-size: 24px;
        font-weight: bold;
        margin-bottom: 30px;
        color: #BAC095;
    }

    .btn {
        display: block;
        text-decoration: none;
        background-color: #BAC095;
        color: white;
        padding: 12px;
        margin: 12px 0;
        border-radius: 8px;
        transition: 0.3s;
        font-weight: bold;
    }

    .btn:hover {
        background-color: #9FA87B;
        transform: scale(1.05);
    }

    .logout {
        background-color: #c94c4c;
    }

    .logout:hover {
        background-color: #a63a3a;
    }
</style>

</head>

<body>

    <div class="header">
        Internet Banking System
    </div>

    <div class="dashboard-wrapper">
        <div class="dashboard-container">

            <div class="welcome-text">
                Welcome, ${user.name}
            </div>

            <div class="balance">
                Total Balance: ₹ ${user.balance}
            </div>

            <a class="btn" href="transfer?email=${user.email}">
                Transfer Money
            </a>

            <a class="btn" href="transaction?email=${user.email}">
                Transaction History
            </a>

            <a class="btn logout" href="logout">
                Logout
            </a>

        </div>
    </div>

</body>
</html>