<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Checkout | CHROMA — Beauty in Every Shade</title>

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap"
        rel="stylesheet">

    <style>
        :root {
            --pink: #b86f82;
            --pink-dark: #985367;
            --pink-light: #f8e8eb;
            --pink-pale: #fff5f5;
            --cream: #fffaf7;
            --text: #49373c;
            --muted: #8b777c;
            --border: #f0dfe2;
            --white: #ffffff;
            --green: #637e69;
            --shadow: 0 12px 40px rgba(116, 66, 79, 0.08);
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background:
                radial-gradient(
                    circle at 5% 10%,
                    rgba(248, 224, 230, 0.55),
                    transparent 27%
                ),
                radial-gradient(
                    circle at 95% 75%,
                    rgba(249, 235, 222, 0.45),
                    transparent 25%
                ),
                var(--cream);

            color: var(--text);
            font-family: 'DM Sans', sans-serif;
            font-size: 14px;
            line-height: 1.6;
        }

        a {
            color: inherit;
            text-decoration: none;
        }

        button,
        input,
        textarea {
            font: inherit;
        }

        /* Main container */

        .checkout-container {
            width: min(1160px, 92%);
            margin: 0 auto;
            padding: 38px 0 75px;
        }

        /* Breadcrumb */

        .checkout-breadcrumb {
            display: flex;
            align-items: center;
            justify-content: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 30px;
            color: var(--muted);
            font-size: 12px;
        }

        .checkout-breadcrumb a {
            transition: color 0.2s;
        }

        .checkout-breadcrumb a:hover {
            color: var(--pink-dark);
        }

        .breadcrumb-current {
            color: var(--pink-dark);
            font-weight: 700;
        }

        .breadcrumb-separator {
            color: #c8a5ad;
        }

        /* Page heading */

        .checkout-heading {
            text-align: center;
            margin-bottom: 38px;
        }

        .checkout-eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 12px;
            padding: 7px 14px;
            border: 1px solid #f0d7dd;
            border-radius: 30px;
            background: rgba(255, 255, 255, 0.75);
            color: var(--pink-dark);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        .checkout-heading h1 {
            margin: 0;
            color: #583c45;
            font-family: 'Playfair Display', serif;
            font-size: clamp(34px, 5vw, 49px);
            font-weight: 500;
            line-height: 1.2;
            letter-spacing: -1px;
        }

        .checkout-heading h1 span {
            color: var(--pink);
            font-style: italic;
        }

        .checkout-heading p {
            max-width: 470px;
            margin: 13px auto 0;
            color: var(--muted);
            font-size: 13px;
            line-height: 1.8;
        }

        /* Checkout progress */

        .checkout-progress {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 13px;
            margin: 0 auto 35px;
        }

        .progress-step {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--muted);
            font-size: 11px;
            font-weight: 600;
        }

        .progress-number {
            display: grid;
            width: 27px;
            height: 27px;
            place-items: center;
            border: 1px solid var(--border);
            border-radius: 50%;
            background: white;
            color: var(--muted);
            font-size: 11px;
        }

        .progress-step.active {
            color: var(--pink-dark);
        }

        .progress-step.active .progress-number {
            border-color: var(--pink);
            background: var(--pink);
            color: white;
            box-shadow: 0 4px 12px rgba(184, 111, 130, 0.25);
        }

        .progress-line {
            width: 35px;
            height: 1px;
            background: #ead5da;
        }

        /* Main layout */

        .checkout-layout {
            display: grid;
            grid-template-columns: minmax(0, 1.45fr) minmax(300px, 0.85fr);
            align-items: start;
            gap: 27px;
        }

        .checkout-left {
            display: flex;
            flex-direction: column;
            gap: 22px;
            min-width: 0;
        }

        /* Cards */

        .checkout-card {
            min-width: 0;
            padding: 30px;
            border: 1px solid rgba(236, 216, 221, 0.9);
            border-radius: 20px;
            background: rgba(255, 255, 255, 0.92);
            box-shadow: var(--shadow);
        }

        .card-heading {
            display: flex;
            align-items: flex-start;
            gap: 13px;
            margin-bottom: 25px;
        }

        .card-icon {
            display: grid;
            flex-shrink: 0;
            width: 43px;
            height: 43px;
            place-items: center;
            border-radius: 13px;
            background: var(--pink-pale);
            color: var(--pink-dark);
            font-size: 19px;
        }

        .card-heading h2 {
            margin: 0;
            color: #583c45;
            font-family: 'Playfair Display', serif;
            font-size: 23px;
            font-weight: 500;
            line-height: 1.4;
        }

        .card-heading p {
            margin: 4px 0 0;
            color: var(--muted);
            font-size: 12px;
        }

        /* Form */

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px;
        }

        .form-group {
            min-width: 0;
            margin-bottom: 19px;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #59434a;
            font-size: 12px;
            font-weight: 700;
        }

        .required-star {
            color: var(--pink);
        }

        .form-group input,
        .form-group textarea {
            display: block;
            width: 100%;
            min-width: 0;
            padding: 13px 15px;
            border: 1px solid #eadde0;
            border-radius: 10px;
            outline: none;
            background: #fffdfd;
            color: var(--text);
            font-family: 'DM Sans', sans-serif;
            font-size: 13px;
            transition:
                border-color 0.2s,
                box-shadow 0.2s,
                background 0.2s;
        }

        .form-group input {
            height: 47px;
        }

        .form-group textarea {
            min-height: 100px;
            resize: vertical;
        }

        .form-group input::placeholder,
        .form-group textarea::placeholder {
            color: #b5a3a8;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            border-color: var(--pink);
            background: white;
            box-shadow: 0 0 0 4px rgba(184, 111, 130, 0.10);
        }

        .form-group input:focus:invalid {
            box-shadow: 0 0 0 3px rgba(180, 35, 24, 0.06);
        }

        .field-hint {
            display: block;
            margin-top: 6px;
            color: #a08b91;
            font-size: 10px;
        }

        /* Payment */

        .payment-option {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            padding: 17px;
            border: 1px solid #e6c7d0;
            border-radius: 13px;
            background: linear-gradient(120deg, #fff5f6, #fffaf8);
            cursor: pointer;
        }

        .payment-option-left {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .payment-radio {
            width: 18px;
            height: 18px;
            accent-color: var(--pink);
            cursor: pointer;
        }

        .payment-icon {
            display: grid;
            width: 43px;
            height: 43px;
            flex-shrink: 0;
            place-items: center;
            border-radius: 12px;
            background: white;
            font-size: 21px;
        }

        .payment-title {
            display: block;
            color: #583c45;
            font-size: 13px;
            font-weight: 700;
        }

        .payment-description {
            display: block;
            margin-top: 3px;
            color: var(--muted);
            font-size: 11px;
        }

        .payment-badge {
            padding: 5px 9px;
            border-radius: 20px;
            background: #eaf3eb;
            color: #52745a;
            font-size: 9px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* Error */

        .error-message {
            margin-bottom: 24px;
            padding: 14px 17px;
            border: 1px solid #f1c6c6;
            border-radius: 11px;
            background: #fff0f0;
            color: #a52828;
            font-size: 13px;
        }

        /* Summary */

        .summary-card {
            position: sticky;
            top: 22px;
            overflow: hidden;
            padding: 0;
        }

        .summary-header {
            padding: 26px 26px 23px;
            border-bottom: 1px solid var(--border);
            background: linear-gradient(135deg, #fff1f3, #fffaf6);
        }

        .summary-header h2 {
            margin: 0;
            color: #583c45;
            font-family: 'Playfair Display', serif;
            font-size: 25px;
            font-weight: 500;
        }

        .summary-header p {
            margin: 5px 0 0;
            color: var(--muted);
            font-size: 12px;
        }

        .summary-content {
            padding: 8px 26px 25px;
        }

        .summary-items {
            max-height: 350px;
            overflow-y: auto;
            scrollbar-width: thin;
            scrollbar-color: #e6c5ce transparent;
        }

        .order-item {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 15px;
            padding: 17px 0;
            border-bottom: 1px solid #f3e8ea;
        }

        .order-item:last-child {
            border-bottom: none;
        }

        .order-item-info {
            min-width: 0;
        }

        .order-item-name {
            display: block;
            overflow-wrap: anywhere;
            color: #59434a;
            font-size: 12px;
            font-weight: 700;
            line-height: 1.6;
        }

        .order-item-quantity {
            display: inline-block;
            margin-top: 6px;
            padding: 3px 8px;
            border-radius: 5px;
            background: #fbf0f2;
            color: var(--pink-dark);
            font-size: 10px;
        }

        .order-item-price {
            flex-shrink: 0;
            padding-top: 2px;
            color: #59434a;
            font-size: 13px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* Price totals */

        .summary-divider {
            height: 1px;
            margin: 5px 0 17px;
            border-top: 1px dashed #e8d5da;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            margin: 12px 0;
            color: var(--muted);
            font-size: 12px;
        }

        .summary-row span:last-child {
            color: #59434a;
            font-weight: 600;
            white-space: nowrap;
        }

        .summary-total {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            margin-top: 20px;
            padding-top: 19px;
            border-top: 1px solid var(--border);
        }

        .summary-total-label {
            color: #583c45;
            font-size: 14px;
            font-weight: 700;
        }

        .summary-total-amount {
            color: var(--pink-dark);
            font-family: 'Playfair Display', serif;
            font-size: 29px;
            font-weight: 600;
        }

        .tax-note {
            margin: 6px 0 0;
            color: #a08b91;
            font-size: 10px;
            text-align: right;
        }

        /* Place order */

        .place-order-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            width: 100%;
            min-height: 52px;
            margin-top: 25px;
            padding: 14px 18px;
            border: none;
            border-radius: 11px;
            background: linear-gradient(135deg, #c47c8f, #a95f74);
            box-shadow: 0 7px 18px rgba(169, 95, 116, 0.20);
            color: white;
            font-family: 'DM Sans', sans-serif;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition:
                transform 0.2s,
                box-shadow 0.2s,
                background 0.2s;
        }

        .place-order-btn:hover {
            transform: translateY(-2px);
            background: linear-gradient(135deg, #b96c81, #934b62);
            box-shadow: 0 10px 22px rgba(169, 95, 116, 0.28);
        }

        .place-order-btn:active {
            transform: translateY(0);
        }

        .secure-note {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 7px;
            margin: 15px 0 0;
            color: var(--muted);
            font-size: 10px;
            text-align: center;
        }

        .secure-note span {
            color: var(--green);
        }

        /* Back to shopping */

        .continue-shopping {
            display: flex;
            justify-content: center;
            margin-top: 19px;
        }

        .continue-shopping a {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            color: var(--pink-dark);
            font-size: 12px;
            font-weight: 700;
            transition: gap 0.2s;
        }

        .continue-shopping a:hover {
            gap: 11px;
        }

        /* Reassurance strip */

        .checkout-reassurance {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 15px;
            margin-top: 32px;
            padding: 22px;
            border: 1px solid #f0e0e2;
            border-radius: 16px;
            background: rgba(255, 255, 255, 0.72);
        }

        .reassurance-item {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            color: var(--muted);
            font-size: 11px;
        }

        .reassurance-icon {
            font-size: 20px;
        }

        .reassurance-item strong {
            display: block;
            color: #59434a;
            font-size: 11px;
        }

        /* Responsive */

        @media (max-width: 850px) {
            .checkout-layout {
                grid-template-columns: minmax(0, 1fr);
            }

            .summary-card {
                position: static;
            }

            .checkout-container {
                width: min(680px, 92%);
            }

            .summary-items {
                max-height: none;
            }
        }

        @media (max-width: 520px) {
            .checkout-container {
                width: 92%;
                padding-top: 25px;
                padding-bottom: 40px;
            }

            .checkout-heading {
                margin-bottom: 28px;
            }

            .checkout-heading h1 {
                font-size: 34px;
            }

            .checkout-progress {
                gap: 7px;
            }

            .progress-step {
                gap: 5px;
                font-size: 9px;
            }

            .progress-number {
                width: 24px;
                height: 24px;
                font-size: 10px;
            }

            .progress-line {
                width: 15px;
            }

            .checkout-card {
                padding: 21px 17px;
                border-radius: 16px;
            }

            .form-grid {
                grid-template-columns: minmax(0, 1fr);
                gap: 0;
            }

            .form-group.full-width {
                grid-column: auto;
            }

            .card-heading h2 {
                font-size: 21px;
            }

            .summary-header {
                padding: 22px 20px;
            }

            .summary-content {
                padding: 8px 20px 22px;
            }

            .checkout-reassurance {
                grid-template-columns: 1fr;
                gap: 17px;
                padding: 20px;
            }

            .reassurance-item {
                justify-content: flex-start;
            }

            .payment-option {
                align-items: flex-start;
                padding: 13px 11px;
            }

            .payment-badge {
                font-size: 8px;
            }

            .summary-total-amount {
                font-size: 25px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            *,
            *::before,
            *::after {
                scroll-behavior: auto !important;
                transition: none !important;
            }
        }
    </style>
</head>

<body>

<div class="checkout-container">

    <!-- Breadcrumb -->

    <nav class="checkout-breadcrumb" aria-label="Breadcrumb">
        <a href="${pageContext.request.contextPath}/home">Home</a>

        <span class="breadcrumb-separator">/</span>

        <a href="${pageContext.request.contextPath}/products">
            Shop
        </a>

        <span class="breadcrumb-separator">/</span>

        <a href="${pageContext.request.contextPath}/cart">
            Shopping Bag
        </a>

        <span class="breadcrumb-separator">/</span>

        <span class="breadcrumb-current">Checkout</span>
    </nav>


    <!-- Heading -->

    <header class="checkout-heading">

        <div class="checkout-eyebrow">
            <span>✦</span>
            YOUR BEAUTY, YOUR WAY
        </div>

        <h1>Almost <span>yours.</span></h1>

        <p>
            A little self-care is on its way.
            Complete your details below and let CHROMA
            take care of the rest.
        </p>

    </header>


    <!-- Progress -->

    <div class="checkout-progress">

        <div class="progress-step">
            <span class="progress-number">✓</span>
            <span>Shopping Bag</span>
        </div>

        <span class="progress-line"></span>

        <div class="progress-step active">
            <span class="progress-number">2</span>
            <span>Checkout</span>
        </div>

        <span class="progress-line"></span>

        <div class="progress-step">
            <span class="progress-number">3</span>
            <span>Confirmation</span>
        </div>

    </div>


    <!-- Error message -->

    <c:if test="${not empty errorMessage}">
        <div class="error-message" role="alert">
            <strong>Something needs your attention.</strong>
            <br>
            <c:out value="${errorMessage}" />
        </div>
    </c:if>


    <!-- Checkout layout -->

    <div class="checkout-layout">

        <!-- Left side -->

        <div class="checkout-left">

            <section class="checkout-card">

                <div class="card-heading">

                    <div class="card-icon">♡</div>

                    <div>
                        <h2>Delivery Details</h2>
                        <p>Where should we send your beauty essentials?</p>
                    </div>

                </div>


                <form action="${pageContext.request.contextPath}/checkout"
                      method="post">


                    <!-- Customer details -->

                    <div class="form-grid">

                        <div class="form-group full-width">

                            <label for="fullName">
                                Full Name <span class="required-star">*</span>
                            </label>

                            <input
                                type="text"
                                id="fullName"
                                name="fullName"
                                maxlength="100"
                                placeholder="Enter your full name"
                                autocomplete="name"
                                required>

                        </div>


                        <div class="form-group">

                            <label for="email">
                                Email Address <span class="required-star">*</span>
                            </label>

                            <input
                                type="email"
                                id="email"
                                name="email"
                                maxlength="150"
                                placeholder="you@example.com"
                                autocomplete="email"
                                required>

                        </div>


                        <div class="form-group">

                            <label for="phone">
                                Phone Number <span class="required-star">*</span>
                            </label>

                            <input
                                type="tel"
                                id="phone"
                                name="phone"
                                pattern="[0-9]{10}"
                                maxlength="10"
                                inputmode="numeric"
                                title="Enter a 10-digit phone number"
                                placeholder="10-digit mobile number"
                                autocomplete="tel"
                                required>

                            <small class="field-hint">
                                Enter your 10-digit mobile number.
                            </small>

                        </div>


                        <div class="form-group full-width">

                            <label for="address">
                                Delivery Address <span class="required-star">*</span>
                            </label>

                            <textarea
                                id="address"
                                name="address"
                                maxlength="1000"
                                placeholder="House / flat number, street, area and landmark"
                                autocomplete="street-address"
                                required></textarea>

                        </div>


                        <div class="form-group">

                            <label for="city">
                                City <span class="required-star">*</span>
                            </label>

                            <input
                                type="text"
                                id="city"
                                name="city"
                                maxlength="100"
                                placeholder="Your city"
                                autocomplete="address-level2"
                                required>

                        </div>


                        <div class="form-group">

                            <label for="state">
                                State <span class="required-star">*</span>
                            </label>

                            <input
                                type="text"
                                id="state"
                                name="state"
                                maxlength="100"
                                placeholder="Your state"
                                autocomplete="address-level1"
                                required>

                        </div>


                        <div class="form-group full-width">

                            <label for="pincode">
                                PIN Code <span class="required-star">*</span>
                            </label>

                            <input
                                type="text"
                                id="pincode"
                                name="pincode"
                                pattern="[0-9]{6}"
                                maxlength="6"
                                inputmode="numeric"
                                title="Enter a 6-digit PIN code"
                                placeholder="6-digit PIN code"
                                autocomplete="postal-code"
                                required>

                        </div>

                    </div>


                    <!-- Payment -->

                    <div class="card-heading" style="margin-top: 15px;">

                        <div class="card-icon">₹</div>

                        <div>
                            <h2>Payment Method</h2>
                            <p>Choose how you would like to pay.</p>
                        </div>

                    </div>


                    <label class="payment-option">

                        <div class="payment-option-left">

                            <input
                                class="payment-radio"
                                type="radio"
                                name="paymentMethod"
                                value="COD"
                                checked
                                required>

                            <div class="payment-icon">💗</div>

                            <div>
                                <span class="payment-title">
                                    Cash on Delivery
                                </span>

                                <span class="payment-description">
                                    Pay when your order arrives.
                                </span>
                            </div>

                        </div>

                        <span class="payment-badge">
                            AVAILABLE
                        </span>

                    </label>


                    <button type="submit" class="place-order-btn">
                        Place My Order
                        <span aria-hidden="true">→</span>
                    </button>

                    <p class="secure-note">
                        <span>✓</span>
                        Please review your details before submitting your order.
                    </p>

                </form>

            </section>

        </div>


        <!-- Right side: Order summary -->

        <aside class="checkout-card summary-card">

            <div class="summary-header">

                <h2>Your Order</h2>

                <p>
                    A few lovely things picked just for you.
                </p>

            </div>


            <div class="summary-content">

                <div class="summary-items">

                    <c:forEach var="item" items="${cart}">

                        <div class="order-item">

                            <div class="order-item-info">

                                <span class="order-item-name">
                                    <c:out value="${item.productName}" />
                                </span>

                                <span class="order-item-quantity">
                                    Qty: <c:out value="${item.quantity}" />
                                </span>

                            </div>

                            <span class="order-item-price">
                                ₹<c:out value="${item.subtotal}" />
                            </span>

                        </div>

                    </c:forEach>

                </div>


                <div class="summary-divider"></div>


                <div class="summary-row">
                    <span>Subtotal</span>
                    <span>₹<c:out value="${cartTotal}" /></span>
                </div>


                <div class="summary-row">
                    <span>Delivery</span>
                    <span style="color: var(--green);">At checkout</span>
                </div>


                <div class="summary-total">

                    <span class="summary-total-label">
                        Order Total
                    </span>

                    <span class="summary-total-amount">
                        ₹<c:out value="${cartTotal}" />
                    </span>

                </div>

                <p class="tax-note">
                    Final charges are determined by your checkout details.
                </p>


                <div class="continue-shopping">

                    <a href="${pageContext.request.contextPath}/cart">
                        ← Back to shopping bag
                    </a>

                </div>

            </div>

        </aside>

    </div>


    <!-- Reassurance section -->

    <div class="checkout-reassurance">

        <div class="reassurance-item">

            <span class="reassurance-icon">♡</span>

            <div>
                <strong>Made for You</strong>
                <span>Beauty that feels personal</span>
            </div>

        </div>


        <div class="reassurance-item">

            <span class="reassurance-icon">✿</span>

            <div>
                <strong>A Little Self-Care</strong>
                <span>Everyday beauty essentials</span>
            </div>

        </div>


        <div class="reassurance-item">

            <span class="reassurance-icon">✓</span>

            <div>
                <strong>Easy Checkout</strong>
                <span>Simple and convenient ordering</span>
            </div>

        </div>

    </div>

</div>

</body>
</html>