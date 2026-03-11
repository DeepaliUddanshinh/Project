<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<title>Transfer Money</title>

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

    .transfer-container {
        background: white;
        padding: 40px;
        width: 370px;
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

    input[type="text"],
    input[type="number"] {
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

    .message {
        color: green;
        margin-top: 15px;
    }

    .error {
        color: red;
        margin-top: 15px;
    }

    .back-link {
        display: block;
        margin-top: 20px;
        text-decoration: none;
        color: #BAC095;
        font-weight: bold;
    }

    .back-link:hover {
        text-decoration: underline;
    }
</style>

</head>
<body>

<div class="transfer-container">

    <h2>Transfer Money</h2>

    <form action="transfer" method="post">

        <input type="hidden" name="email" value="${user.email}" />

        <label>Receiver</label>
        <input type="text" name="toAccount" required />

        <label>Amount</label>
        <input type="number" name="amount" required />

        <input type="submit" value="Transfer" />
    </form>

    <p class="error">${error}</p>
    <p class="message">${message}</p>

    <a class="back-link" href="dash?email=${user.email}">
        Back to Dashboard
    </a>

</div>

</body>
</html>