<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Confirmed | CHROMA</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <style>
        :root {
            --pink: #bd7188;
            --pink-dark: #a34e69;
            --pink-light: #fff0f3;
            --cream: #fffaf7;
            --sage: #a9b5a0;
            --text: #49363d;
            --muted: #89767d;
            --border: #f0e2e4;
            --white: #ffffff;
            --shadow: 0 20px 60px rgba(115, 65, 80, 0.09);
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: 'DM Sans', sans-serif;
            color: var(--text);
            background:
                radial-gradient(
                    circle at 10% 10%,
                    rgba(239, 199, 208, 0.30),
                    transparent 30%
                ),
                radial-gradient(
                    circle at 90% 85%,
                    rgba(211, 220, 203, 0.27),
                    transparent 28%
                ),
                var(--cream);
        }

        a {
            text-decoration: none;
        }

        /* Navigation */

        .topbar {
            width: 100%;
            padding: 22px 7%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: rgba(255, 255, 255, 0.78);
            border-bottom: 1px solid rgba(240, 226, 228, 0.8);
        }

        .brand {
            font-family: 'Playfair Display', serif;
            font-size: 29px;
            font-weight: 700;
            letter-spacing: 4px;
            color: var(--pink-dark);
        }

        .brand-caption {
            margin-top: 3px;
            font-size: 9px;
            letter-spacing: 3px;
            color: var(--muted);
            text-transform: uppercase;
        }

        .nav-link {
            color: var(--text);
            font-size: 13px;
            font-weight: 600;
            transition: color 0.2s ease;
        }

        .nav-link:hover {
            color: var(--pink-dark);
        }

        /* Main Layout */

        .page-wrapper {
            width: 100%;
            max-width: 1050px;
            padding: 45px 22px 65px;
            margin: 0 auto;
        }

        .breadcrumb {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-bottom: 28px;
            color: var(--muted);
            font-size: 12px;
        }

        .breadcrumb a {
            color: var(--pink-dark);
        }

        .breadcrumb span {
            color: #c7aab3;
        }

        /* Confirmation Card */

        .confirmation-card {
            max-width: 790px;
            margin: 0 auto;
            overflow: hidden;
            background: var(--white);
            border: 1px solid var(--border);
            border-radius: 24px;
            box-shadow: var(--shadow);
        }

        .success-banner {
            position: relative;
            padding: 42px 25px 35px;
            text-align: center;
            background:
                radial-gradient(
                    circle at 15% 20%,
                    rgba(255, 255, 255, 0.8),
                    transparent 25%
                ),
                linear-gradient(135deg, #fff0f3, #fff8f5 60%, #f4f5ed);
            border-bottom: 1px solid var(--border);
        }

        .success-icon {
            display: flex;
            width: 76px;
            height: 76px;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            border-radius: 50%;
            background: #e6f1e5;
            border: 5px solid rgba(255, 255, 255, 0.9);
            color: #648663;
            font-size: 34px;
            box-shadow: 0 8px 25px rgba(100, 134, 99, 0.12);
        }

        .eyebrow {
            margin: 0 0 10px;
            color: var(--pink-dark);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        .success-banner h1 {
            margin: 0 0 12px;
            color: var(--text);
            font-family: 'Playfair Display', serif;
            font-size: clamp(30px, 5vw, 43px);
            font-weight: 500;
            line-height: 1.2;
        }

        .success-banner h1 span {
            color: var(--pink-dark);
        }

        .success-message {
            max-width: 430px;
            margin: 0 auto;
            color: var(--muted);
            font-size: 14px;
            line-height: 1.8;
        }

        /* Order Number */

        .order-reference {
            display: inline-flex;
            flex-direction: column;
            align-items: center;
            gap: 7px;
            min-width: 220px;
            margin-top: 25px;
            padding: 15px 28px;
            background: rgba(255, 255, 255, 0.8);
            border: 1px dashed #d9a9b7;
            border-radius: 12px;
        }

        .reference-label {
            color: var(--muted);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        .reference-number {
            color: var(--pink-dark);
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            font-weight: 700;
        }

        /* Order Information */

        .order-content {
            padding: 35px 40px 38px;
        }

        .section-heading {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 0 0 23px;
            font-family: 'Playfair Display', serif;
            font-size: 23px;
            font-weight: 600;
        }

        .heading-line {
            height: 1px;
            flex: 1;
            background: var(--border);
        }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 14px;
        }

        .detail-box {
            min-width: 0;
            padding: 17px 18px;
            background: #fffbfa;
            border: 1px solid var(--border);
            border-radius: 13px;
        }

        .detail-box.full-width {
            grid-column: 1 / -1;
        }

        .detail-label {
            display: block;
            margin-bottom: 8px;
            color: var(--muted);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .detail-value {
            color: var(--text);
            font-size: 13px;
            font-weight: 600;
            line-height: 1.8;
            overflow-wrap: anywhere;
        }

        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 6px 11px;
            border-radius: 20px;
            background: #edf5e9;
            color: #56764f;
            font-size: 11px;
            font-weight: 700;
        }

        .status-dot {
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: #72966a;
        }

        /* Total */

        .total-panel {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            margin-top: 24px;
            padding: 22px 24px;
            background: linear-gradient(110deg, #fff0f3, #fff8f6);
            border: 1px solid #f2dce2;
            border-radius: 14px;
        }

        .total-label {
            color: var(--text);
            font-size: 13px;
            font-weight: 600;
        }

        .total-note {
            margin-top: 5px;
            color: var(--muted);
            font-size: 11px;
        }

        .total-amount {
            color: var(--pink-dark);
            font-family: 'Playfair Display', serif;
            font-size: 29px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* Next Steps */

        .next-step {
            margin-top: 23px;
            padding: 16px 18px;
            border-left: 3px solid var(--sage);
            border-radius: 0 10px 10px 0;
            background: #f8faf5;
            color: #64725c;
            font-size: 12px;
            line-height: 1.8;
        }

        .next-step strong {
            color: #52664a;
        }

        /* Buttons */

        .action-buttons {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 30px;
        }

        .btn {
            display: inline-flex;
            min-height: 48px;
            align-items: center;
            justify-content: center;
            gap: 9px;
            padding: 13px 23px;
            border: 1px solid transparent;
            border-radius: 30px;
            font-family: 'DM Sans', sans-serif;
            font-size: 12px;
            font-weight: 700;
            transition:
                transform 0.2s ease,
                box-shadow 0.2s ease,
                background 0.2s ease;
        }

        .btn:hover {
            transform: translateY(-2px);
        }

        .primary-btn {
            background: var(--pink);
            color: white;
            box-shadow: 0 7px 18px rgba(189, 113, 136, 0.2);
        }

        .primary-btn:hover {
            background: var(--pink-dark);
            box-shadow: 0 10px 22px rgba(189, 113, 136, 0.27);
        }

        .secondary-btn {
            background: white;
            border-color: #e7c6cf;
            color: var(--pink-dark);
        }

        .secondary-btn:hover {
            background: var(--pink-light);
        }

        /* Footer */

        .page-footer {
            margin-top: 27px;
            color: var(--muted);
            font-size: 11px;
            text-align: center;
            line-height: 1.8;
        }

        .page-footer span {
            color: var(--pink-dark);
        }

        /* Responsive */

        @media (max-width: 600px) {
            .topbar {
                padding: 18px 20px;
            }

            .brand {
                font-size: 24px;
            }

            .brand-caption {
                font-size: 8px;
                letter-spacing: 2px;
            }

            .page-wrapper {
                padding: 28px 14px 40px;
            }

            .success-banner {
                padding: 34px 20px 30px;
            }

            .success-banner h1 {
                font-size: 31px;
            }

            .order-content {
                padding: 27px 19px 28px;
            }

            .section-heading {
                font-size: 21px;
            }

            .details-grid {
                grid-template-columns: 1fr;
                gap: 11px;
            }

            .detail-box.full-width {
                grid-column: auto;
            }

            .total-panel {
                align-items: flex-start;
                padding: 18px;
            }

            .total-amount {
                font-size: 24px;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

    <!-- Header -->
    <header class="topbar">
        <div>
            <a class="brand"
               href="${pageContext.request.contextPath}/home">
                CHROMA
            </a>

            <div class="brand-caption">
                Beauty in Every Shade
            </div>
        </div>

        <a class="nav-link"
           href="${pageContext.request.contextPath}/products">
            Continue Exploring &rarr;
        </a>
    </header>

    <main class="page-wrapper">

        <!-- Breadcrumb -->
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/home">Home</a>
            <span>/</span>
            <a href="${pageContext.request.contextPath}/products">Shop</a>
            <span>/</span>
            <span>Order Confirmation</span>
        </div>

        <section class="confirmation-card">

            <!-- Success Banner -->
            <div class="success-banner">

                <div class="success-icon">
                    &#10003;
                </div>

                <p class="eyebrow">A Little Something Special</p>

                <h1>
                    Thank You for <span>Your Order!</span>
                </h1>

                <p class="success-message">
                    Your beauty essentials are one step closer to you.
                    Thank you for choosing CHROMA to be part of your
                    self-care journey.
                </p>

                <div class="order-reference">
                    <span class="reference-label">Your Order Number</span>

                    <span class="reference-number">
                        #<c:out value="${order.orderId}"/>
                    </span>
                </div>

            </div>

            <!-- Order Details -->
            <div class="order-content">

                <h2 class="section-heading">
                    Order Details
                    <span class="heading-line"></span>
                </h2>

                <div class="details-grid">

                    <!-- Customer Name -->
                    <div class="detail-box">
                        <span class="detail-label">Customer Name</span>

                        <div class="detail-value">
                            <c:out value="${order.fullName}"/>
                        </div>
                    </div>

                    <!-- Email -->
                    <div class="detail-box">
                        <span class="detail-label">Email Address</span>

                        <div class="detail-value">
                            <c:out value="${order.email}"/>
                        </div>
                    </div>

                    <!-- Delivery Address -->
                    <div class="detail-box full-width">
                        <span class="detail-label">Delivery Address</span>

                        <div class="detail-value">
                            <c:out value="${order.address}"/><br>

                            <c:out value="${order.city}"/>,
                            <c:out value="${order.state}"/> -
                            <c:out value="${order.pincode}"/>
                        </div>
                    </div>

                    <!-- Payment Method -->
                    <div class="detail-box">
                        <span class="detail-label">Payment Method</span>

                        <div class="detail-value">
                            <c:out value="${order.paymentMethod}"/>
                        </div>
                    </div>

                    <!-- Order Status -->
                    <div class="detail-box">
                        <span class="detail-label">Order Status</span>

                        <div class="detail-value">
                            <span class="status-badge">
                                <span class="status-dot"></span>

                                <c:out value="${order.orderStatus}"/>
                            </span>
                        </div>
                    </div>

                </div>

                <!-- Order Total -->
                <div class="total-panel">

                    <div>
                        <div class="total-label">Your Order Total</div>

                        <div class="total-note">
                            Thank you for shopping with CHROMA.
                        </div>
                    </div>

                    <div class="total-amount">
                        &#8377;<c:out value="${order.totalAmount}"/>
                    </div>

                </div>

                <!-- Order Information -->
                <div class="next-step">
                    <strong>What's next?</strong><br>

                    Your order has been placed successfully.
                    Keep your order number handy for reference.
                    You can visit your account to review your order
                    information.
                </div>

                <!-- Actions -->
                <div class="action-buttons">

                    <a class="btn primary-btn"
                       href="${pageContext.request.contextPath}/products">
                        <span>&#10022;</span>
                        Continue Shopping
                    </a>

                    <a class="btn secondary-btn"
                       href="${pageContext.request.contextPath}/account">
                        My Account
                        <span>&rarr;</span>
                    </a>

                </div>

            </div>
        </section>

        <!-- Footer -->
        <footer class="page-footer">
            Made with <span>&hearts;</span> for your beauty journey.
            <br>
            &copy; CHROMA — Beauty in Every Shade
        </footer>

    </main>

</body>
</html>