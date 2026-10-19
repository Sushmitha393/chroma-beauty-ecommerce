<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Customer Orders | CHROMA</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #fff8f7;
            color: #382b30;
            font-family: 'DM Sans', sans-serif;
        }

        .page {
            max-width: 1200px;
            margin: auto;
            padding: 40px 20px 70px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 30px;
        }

        .brand {
            color: #96586c;
            font: 600 27px 'Playfair Display', serif;
            letter-spacing: 4px;
            text-decoration: none;
        }

        .back {
            color: #96586c;
            text-decoration: none;
            font-weight: 700;
            font-size: 13px;
        }

        .eyebrow {
            color: #96586c;
            font-size: 11px;
            letter-spacing: 3px;
            text-transform: uppercase;
            font-weight: 700;
        }

        h1 {
            font: 500 44px 'Playfair Display', serif;
            margin: 10px 0;
        }

        .subtitle {
            color: #817078;
            margin-bottom: 25px;
        }

        .panel {
            overflow-x: auto;
            background: white;
            border: 1px solid #eee0e3;
            border-radius: 16px;
            box-shadow: 0 15px 45px rgba(93, 54, 68, .07);
        }

        table {
            width: 100%;
            min-width: 900px;
            border-collapse: collapse;
        }

        th, td {
            padding: 16px;
            text-align: left;
            border-bottom: 1px solid #f1e6e9;
        }

        th {
            background: #fff0f3;
            color: #805665;
            font-size: 11px;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        td {
            font-size: 13px;
        }

        tr:last-child td {
            border-bottom: none;
        }

        .order-id {
            color: #96586c;
            font-weight: 700;
        }

        .customer {
            font-weight: 700;
        }

        .email {
            display: block;
            color: #817078;
            margin-top: 5px;
            font-size: 12px;
        }

        .status {
            display: inline-block;
            padding: 6px 10px;
            border-radius: 30px;
            background: #f8e9ed;
            color: #96586c;
            font-size: 11px;
            font-weight: 700;
        }

        .view-button {
            display: inline-block;
            padding: 9px 13px;
            border-radius: 7px;
            background: #bd8798;
            color: white;
            text-decoration: none;
            font-size: 12px;
            font-weight: 700;
        }

        .view-button:hover {
            background: #96586c;
        }

        .empty {
            padding: 50px 20px;
            text-align: center;
            color: #817078;
        }

        .empty h2 {
            color: #382b30;
            font: 600 27px 'Playfair Display', serif;
        }

        @media (max-width: 600px) {
            h1 {
                font-size: 34px;
            }

            .page {
                padding: 25px 12px;
            }
        }
    </style>
</head>

<body>

<main class="page">

    <header class="header">
        <a class="brand"
           href="${pageContext.request.contextPath}/home">
            CHROMA
        </a>

        <a class="back"
           href="${pageContext.request.contextPath}/admin">
            ← Admin Dashboard
        </a>
    </header>

    <div class="eyebrow">Store management</div>

    <h1>Customer Orders</h1>

    <p class="subtitle">
        View customer purchases, payment information,
        and order details.
    </p>

    <section class="panel">

        <c:choose>

            <c:when test="${empty orders}">

                <div class="empty">
                    <h2>No orders yet</h2>
                    Customer orders will appear here after checkout.
                </div>

            </c:when>

            <c:otherwise>

                <table>

                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Customer</th>
                            <th>Phone</th>
                            <th>Date</th>
                            <th>Total</th>
                            <th>Payment</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>

                        <c:forEach var="order"
                                   items="${orders}">

                            <tr>

                                <td class="order-id">
                                    #<c:out value="${order.orderId}"/>
                                </td>

                                <td>
                                    <span class="customer">
                                        <c:out value="${order.fullName}"/>
                                    </span>

                                    <span class="email">
                                        <c:out value="${order.email}"/>
                                    </span>
                                </td>

                                <td>
                                    <c:out value="${order.phone}"/>
                                </td>

                                <td>
                                    <c:out value="${order.orderDate}"/>
                                </td>

                                <td>
                                    ₹<c:out value="${order.totalAmount}"/>
                                </td>

                                <td>
                                    <c:out value="${order.paymentMethod}"/>
                                </td>

                                <td>
                                    <span class="status">
                                        <c:out value="${order.orderStatus}"/>
                                    </span>
                                </td>

                                <td>
                                    <a class="view-button"
                                       href="${pageContext.request.contextPath}/admin/order-details?id=${order.orderId}">
                                        View Order
                                    </a>
                                </td>

                            </tr>

                        </c:forEach>

                    </tbody>

                </table>

            </c:otherwise>

        </c:choose>

    </section>

</main>

</body>
</html>