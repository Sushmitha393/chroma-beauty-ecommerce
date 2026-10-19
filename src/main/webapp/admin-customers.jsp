<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Customers | CHROMA</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: #fff7f8;
        color: #49383d;
        padding: 35px;
    }

    .container {
        max-width: 1200px;
        margin: auto;
    }

    .header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 15px;
        margin-bottom: 30px;
    }

    h1 {
        color: #b75d78;
        margin-bottom: 8px;
    }

    .subtitle {
        color: #88747b;
    }

    .back-btn {
        display: inline-block;
        text-decoration: none;
        background: #b75d78;
        color: white;
        padding: 11px 18px;
        border-radius: 8px;
    }

    .back-btn:hover {
        background: #98435e;
    }

    .card {
        background: white;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0 5px 20px rgba(100, 50, 70, 0.08);
        overflow-x: auto;
    }

    .table-heading {
        margin-bottom: 20px;
        color: #6f4656;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        min-width: 700px;
    }

    th {
        background: #f8e4e9;
        color: #81465b;
        text-align: left;
        padding: 15px;
        white-space: nowrap;
    }

    td {
        padding: 15px;
        border-bottom: 1px solid #f1e5e8;
        overflow-wrap: anywhere;
    }

    tr:hover td {
        background: #fffafb;
    }

    .role {
        display: inline-block;
        padding: 6px 12px;
        border-radius: 20px;
        background: #e8f4e8;
        color: #397448;
        font-size: 12px;
        font-weight: bold;
    }

    .admin-role {
        background: #f7e2eb;
        color: #a04468;
    }

    .empty {
        text-align: center;
        padding: 35px;
        color: #88747b;
    }

    .count {
        margin-bottom: 18px;
        color: #88747b;
    }

    @media (max-width: 600px) {
        body {
            padding: 15px;
        }

        .card {
            padding: 15px;
        }
    }
</style>
</head>

<body>

<div class="container">

    <div class="header">
        <div>
            <h1>Manage Customers</h1>
            <p class="subtitle">
                View registered users in your CHROMA store.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/admin"
           class="back-btn">
            ← Back to Dashboard
        </a>
    </div>

    <div class="card">

        <h2 class="table-heading">Registered Users</h2>

        <p class="count">
            Total users: ${users.size()}
        </p>

        <c:choose>
            <c:when test="${not empty users}">

                <table>
                    <thead>
                        <tr>
                            <th>User ID</th>
                            <th>Full Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Role</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:forEach var="user" items="${users}">
                            <tr>
                                <td>${user.userId}</td>
                                <td>
                                    <c:out value="${user.fullName}" />
                                </td>
                                <td>
                                    <c:out value="${user.email}" />
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty user.phone}">
                                            <c:out value="${user.phone}" />
                                        </c:when>
                                        <c:otherwise>
                                            Not provided
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${user.role eq 'ADMIN'}">
                                            <span class="role admin-role">
                                                ADMIN
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="role">
                                                CUSTOMER
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

            </c:when>

            <c:otherwise>
                <div class="empty">
                    <h3>No registered users found.</h3>
                    <p>Registered users will appear here.</p>
                </div>
            </c:otherwise>
        </c:choose>

    </div>

</div>

</body>
</html>