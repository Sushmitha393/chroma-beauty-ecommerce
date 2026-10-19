<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | CHROMA</title>

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">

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
            --shadow: 0 12px 35px rgba(115, 65, 80, 0.07);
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
                    circle at 5% 10%,
                    rgba(239, 199, 208, 0.28),
                    transparent 28%
                ),
                radial-gradient(
                    circle at 95% 85%,
                    rgba(211, 220, 203, 0.25),
                    transparent 25%
                ),
                var(--cream);
        }

        a {
            text-decoration: none;
        }

        /* Header */

        .admin-header {
            position: sticky;
            top: 0;
            z-index: 10;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            padding: 19px 7%;
            background: rgba(255, 255, 255, 0.94);
            border-bottom: 1px solid var(--border);
            backdrop-filter: blur(12px);
        }

        .brand {
            color: var(--pink-dark);
            font-family: 'Playfair Display', serif;
            font-size: 30px;
            font-weight: 700;
            letter-spacing: 4px;
        }

        .brand-caption {
            margin-top: 3px;
            color: var(--muted);
            font-size: 9px;
            letter-spacing: 2.5px;
            text-transform: uppercase;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .admin-label {
            padding: 8px 13px;
            color: var(--pink-dark);
            background: var(--pink-light);
            border: 1px solid #f1dce2;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }

        .header-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 10px 17px;
            border: 1px solid #ead2d9;
            border-radius: 24px;
            color: var(--text);
            background: white;
            font-size: 12px;
            font-weight: 600;
            transition: 0.2s ease;
        }

        .header-btn:hover {
            color: var(--pink-dark);
            background: var(--pink-light);
            transform: translateY(-1px);
        }

        /* Main Container */

        .admin-container {
            width: 100%;
            max-width: 1240px;
            margin: 0 auto;
            padding: 45px 28px 65px;
        }

        .breadcrumb {
            display: flex;
            align-items: center;
            gap: 9px;
            margin-bottom: 28px;
            color: var(--muted);
            font-size: 12px;
        }

        .breadcrumb a {
            color: var(--pink-dark);
        }

        /* Page Heading */

        .page-heading {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            gap: 20px;
            margin-bottom: 30px;
        }

        .eyebrow {
            margin: 0 0 10px;
            color: var(--pink-dark);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        .page-heading h1 {
            margin: 0;
            color: var(--text);
            font-family: 'Playfair Display', serif;
            font-size: clamp(32px, 4vw, 44px);
            font-weight: 500;
        }

        .page-heading p {
            margin: 12px 0 0;
            color: var(--muted);
            font-size: 14px;
            line-height: 1.8;
        }

        .date-label {
            padding: 11px 15px;
            border: 1px solid var(--border);
            border-radius: 12px;
            background: white;
            color: var(--muted);
            font-size: 11px;
            white-space: nowrap;
        }

        /* Welcome Panel */

        .welcome-panel {
            position: relative;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 25px;
            overflow: hidden;
            margin-bottom: 35px;
            padding: 30px 32px;
            border: 1px solid #f0dce3;
            border-radius: 20px;
            background: linear-gradient(
                120deg,
                #fae7ed 0%,
                #fff5f5 58%,
                #f4f5ed 100%
            );
        }

        .welcome-panel::after {
            position: absolute;
            right: 40px;
            bottom: -75px;
            width: 200px;
            height: 200px;
            border: 1px solid rgba(189, 113, 136, 0.13);
            border-radius: 50%;
            content: "";
        }

        .welcome-content {
            position: relative;
            z-index: 1;
        }

        .welcome-content h2 {
            margin: 0 0 10px;
            color: var(--text);
            font-family: 'Playfair Display', serif;
            font-size: 27px;
            font-weight: 500;
        }

        .welcome-content h2 span {
            color: var(--pink-dark);
        }

        .welcome-content p {
            max-width: 570px;
            margin: 0;
            color: #806b74;
            font-size: 13px;
            line-height: 1.8;
        }

        .welcome-icon {
            position: relative;
            z-index: 1;
            display: flex;
            width: 72px;
            height: 72px;
            flex-shrink: 0;
            align-items: center;
            justify-content: center;
            border: 1px solid rgba(189, 113, 136, 0.15);
            border-radius: 22px;
            background: rgba(255, 255, 255, 0.72);
            font-size: 34px;
        }

        /* Section Heading */

        .section-header {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            gap: 15px;
            margin-bottom: 20px;
        }

        .section-header h2 {
            margin: 0;
            color: var(--text);
            font-family: 'Playfair Display', serif;
            font-size: 25px;
            font-weight: 500;
        }

        .section-header p {
            margin: 7px 0 0;
            color: var(--muted);
            font-size: 12px;
        }

        .section-count {
            color: var(--muted);
            font-size: 11px;
        }

        /* Dashboard Cards */

        .admin-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 22px;
        }

        .admin-card {
            position: relative;
            display: flex;
            min-width: 0;
            flex-direction: column;
            align-items: flex-start;
            padding: 27px;
            overflow: hidden;
            background: var(--white);
            border: 1px solid var(--border);
            border-radius: 18px;
            box-shadow: var(--shadow);
            transition:
                transform 0.25s ease,
                box-shadow 0.25s ease,
                border-color 0.25s ease;
        }

        .admin-card:hover {
            transform: translateY(-5px);
            border-color: #e5bdca;
            box-shadow: 0 18px 40px rgba(115, 65, 80, 0.12);
        }

        .card-top {
            display: flex;
            width: 100%;
            align-items: flex-start;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 23px;
        }

        .admin-icon {
            display: flex;
            width: 60px;
            height: 60px;
            align-items: center;
            justify-content: center;
            border-radius: 17px;
            font-size: 29px;
        }

        .icon-pink {
            background: #fff0f3;
        }

        .icon-sage {
            background: #f0f4eb;
        }

        .icon-cream {
            background: #fff4e9;
        }

        .icon-lilac {
            background: #f3effb;
        }

        .card-number {
            color: #d9c2c9;
            font-family: 'Playfair Display', serif;
            font-size: 27px;
        }

        .admin-card h3 {
            margin: 0 0 11px;
            color: var(--text);
            font-family: 'Playfair Display', serif;
            font-size: 23px;
            font-weight: 600;
        }

        .admin-card p {
            flex-grow: 1;
            margin: 0 0 24px;
            color: var(--muted);
            font-size: 13px;
            line-height: 1.9;
        }

        .card-link {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 11px 17px;
            border-radius: 25px;
            background: var(--pink);
            color: white;
            font-size: 12px;
            font-weight: 700;
            transition: background 0.2s ease;
        }

        .card-link:hover {
            background: var(--pink-dark);
        }

        .arrow {
            font-size: 16px;
            transition: transform 0.2s ease;
        }

        .card-link:hover .arrow {
            transform: translateX(3px);
        }

        /* Information Panel */

        .admin-note {
            display: flex;
            align-items: flex-start;
            gap: 14px;
            margin-top: 30px;
            padding: 20px 22px;
            border: 1px solid #e6e9df;
            border-radius: 14px;
            background: #f8faf5;
        }

        .note-icon {
            font-size: 22px;
        }

        .note-content h3 {
            margin: 0 0 6px;
            color: #52664a;
            font-size: 13px;
        }

        .note-content p {
            margin: 0;
            color: #75816e;
            font-size: 12px;
            line-height: 1.8;
        }

        /* Footer */

        .admin-footer {
            margin-top: 40px;
            padding-top: 20px;
            border-top: 1px solid var(--border);
            color: var(--muted);
            font-size: 11px;
            text-align: center;
            line-height: 1.8;
        }

        .admin-footer span {
            color: var(--pink-dark);
        }

        /* Responsive */

        @media (max-width: 900px) {
            .admin-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .admin-header {
                padding: 18px 25px;
            }
        }

        @media (max-width: 600px) {
            .admin-header {
                align-items: flex-start;
                padding: 16px;
            }

            .brand {
                font-size: 25px;
            }

            .brand-caption {
                font-size: 8px;
                letter-spacing: 1.5px;
            }

            .header-right {
                gap: 7px;
            }

            .admin-label {
                display: none;
            }

            .header-btn {
                padding: 9px 11px;
                font-size: 11px;
            }

            .admin-container {
                padding: 28px 16px 40px;
            }

            .page-heading {
                align-items: flex-start;
                flex-direction: column;
            }

            .page-heading h1 {
                font-size: 34px;
            }

            .welcome-panel {
                padding: 23px 20px;
            }

            .welcome-content h2 {
                font-size: 23px;
            }

            .welcome-icon {
                width: 53px;
                height: 53px;
                border-radius: 15px;
                font-size: 26px;
            }

            .admin-grid {
                grid-template-columns: 1fr;
                gap: 16px;
            }

            .admin-card {
                padding: 23px;
            }

            .section-header h2 {
                font-size: 23px;
            }

            .card-top {
                margin-bottom: 17px;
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

    <!-- Header -->
    <header class="admin-header">

        <div>
            <a class="brand"
                href="${pageContext.request.contextPath}/home">
                CHROMA
            </a>

            <div class="brand-caption">
                Beauty in Every Shade
            </div>
        </div>

        <div class="header-right">

            <span class="admin-label">
                ✦ Administrator
            </span>

            <a class="header-btn"
                href="${pageContext.request.contextPath}/home">
                View Store ↗
            </a>

            <a class="header-btn"
                href="${pageContext.request.contextPath}/logout">
                Logout
            </a>

        </div>
    </header>

    <main class="admin-container">

        <!-- Breadcrumb -->
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/home">Home</a>
            <span>/</span>
            <span>Admin Dashboard</span>
        </div>

        <!-- Page Heading -->
        <section class="page-heading">

            <div>
                <p class="eyebrow">Store Management</p>

                <h1>Admin Dashboard</h1>

                <p>
                    Manage your beauty and self-care store, all in one place.
                </p>
            </div>

            <div class="date-label">
                ✧ Your CHROMA workspace
            </div>

        </section>

        <!-- Welcome Panel -->
        <section class="welcome-panel">

            <div class="welcome-content">

                <p class="eyebrow">Welcome Back</p>

                <h2>
                    Hello,
                    <span>
                        <c:out value="${sessionScope.loggedInUser.fullName}" />
                    </span>!
                </h2>

                <p>
                    You're in your administration workspace.
                    Keep your products organized, maintain your categories,
                    manage customer information, and review incoming orders.
                </p>

            </div>

            <div class="welcome-icon">
                🌷
            </div>

        </section>

        <!-- Management Section -->
        <section>

            <div class="section-header">

                <div>
                    <h2>Manage Your Store</h2>

                    <p>
                        Choose a section to manage your store information.
                    </p>
                </div>

                <span class="section-count">
                    04 Sections
                </span>

            </div>

            <div class="admin-grid">

                <!-- Products -->
                <article class="admin-card">

                    <div class="card-top">
                        <div class="admin-icon icon-pink">🛍️</div>
                        <span class="card-number">01</span>
                    </div>

                    <h3>Manage Products</h3>

                    <p>
                        Add new beauty essentials, update product details
                        and prices, manage available stock, or remove
                        products from your catalogue.
                    </p>

                    <a class="card-link"
                        href="${pageContext.request.contextPath}/admin/products">
                        Manage Products
                        <span class="arrow">→</span>
                    </a>

                </article>

                <!-- Categories -->
                <article class="admin-card">

                    <div class="card-top">
                        <div class="admin-icon icon-sage">🌸</div>
                        <span class="card-number">02</span>
                    </div>

                    <h3>Manage Categories</h3>

                    <p>
                        Organize your skincare, makeup, haircare, fragrance,
                        beauty tools, and other product categories.
                    </p>

                    <a class="card-link"
                        href="${pageContext.request.contextPath}/admin/categories">
                        Manage Categories
                        <span class="arrow">→</span>
                    </a>

                </article>

                <!-- Customers -->
                <article class="admin-card">

                    <div class="card-top">
                        <div class="admin-icon icon-cream">👥</div>
                        <span class="card-number">03</span>
                    </div>

                    <h3>View Customers</h3>

                    <p>
                        View registered customer information and keep track
                        of the people who have joined your CHROMA store.
                    </p>

                    <a class="card-link"
                        href="${pageContext.request.contextPath}/admin/customers">
                        View Customers
                        <span class="arrow">→</span>
                    </a>

                </article>

                <!-- Orders -->
                <article class="admin-card">

                    <div class="card-top">
                        <div class="admin-icon icon-lilac">📦</div>
                        <span class="card-number">04</span>
                    </div>

                    <h3>Manage Orders</h3>

                    <p>
                        View customer orders, see which products they
                        purchased, check delivery information, and update
                        order statuses.
                    </p>

                    <a class="card-link"
                        href="${pageContext.request.contextPath}/admin/orders">
                        View Orders
                        <span class="arrow">→</span>
                    </a>

                </article>

            </div>

        </section>

        <!-- Admin Note -->
        <section class="admin-note">

            <div class="note-icon">🌿</div>

            <div class="note-content">

                <h3>A little reminder</h3>

                <p>
                    Keep your product prices, stock quantities, and category
                    information up to date so customers can browse your
                    catalogue smoothly. Review orders regularly to keep
                    customers informed about their purchases.
                </p>

            </div>

        </section>

        <!-- Footer -->
        <footer class="admin-footer">

            Made with <span>♥</span> for your beauty business.

            <br>

            &copy; CHROMA — Beauty in Every Shade

        </footer>

    </main>

</body>
</html>