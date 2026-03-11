<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction History</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, Helvetica, sans-serif;
        background-color: #BAC095;
    }

    .container {
        width: 90%;
        max-width: 1000px;
        margin: 50px auto;
        background: white;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    th {
        background-color: #BAC095;
        color: white;
        padding: 12px;
        text-align: center;
    }

    td {
        padding: 10px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    tr:hover {
        background-color: #eef1e6;
    }

    .back-link {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        background-color: #BAC095;
        color: white;
        padding: 10px 15px;
        border-radius: 6px;
        font-weight: bold;
        transition: 0.3s;
    }

    .back-link:hover {
        background-color: #9FA87B;
    }

    .no-data {
        text-align: center;
        margin-top: 20px;
        color: #777;
        font-weight: bold;
    }
</style>

</head>
<body>

<div class="container">

    <h2>Transaction History</h2>

    <c:choose>
        <c:when test="${not empty transactions}">
            <table>
                <tr>
                    <th>Transaction ID</th>
                    <th>Sender ID</th>
                    <th>Receiver ID</th>
                    <th>Amount</th>
                    <th>Date</th>
                </tr>

                <c:forEach var="tx" items="${transactions}">
                    <tr>
                        <td>${tx.id}</td>
                        <td>${tx.senderId}</td>
                        <td>${tx.receiverId}</td>
                        <td>₹ ${tx.amount}</td>
                        <td>${tx.transactionTime}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:when>

        <c:otherwise>
            <div class="no-data">
                No transactions found.
            </div>
        </c:otherwise>
    </c:choose>

    <a class="back-link" href="dash?email=${user.email}">
        Back to Dashboard
    </a>

</div>

</body>
</html>