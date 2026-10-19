<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title><c:out value="${product.productName}"/> | CHROMA</title>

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
            --shadow: 0 18px 50px rgba(115, 65, 80, 0.08);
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
                    circle at 5% 15%,
                    rgba(239, 199, 208, 0.24),
                    transparent 28%
                ),
                radial-gradient(
                    circle at 95% 85%,
                    rgba(211, 220, 203, 0.23),
                    transparent 25%
                ),
                var(--cream);
        }

        a {
            text-decoration: none;
        }

        /* Header */

        .detail-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            padding: 20px 7%;
            background: rgba(255, 255, 255, 0.88);
            border-bottom: 1px solid var(--border);
        }

        .brand {
            color: var(--pink-dark);
            font-family: 'Playfair Display', serif;
            font-size: 29px;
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

        .header-link {
            color: var(--text);
            font-size: 12px;
            font-weight: 600;
            transition: color 0.2s ease;
        }

        .header-link:hover {
            color: var(--pink-dark);
        }

        /* Main */

        .page-wrapper {
            max-width: 1200px;
            margin: 0 auto;
            padding: 38px 25px 65px;
        }

        .breadcrumb {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 28px;
            color: var(--muted);
            font-size: 12px;
        }

        .breadcrumb a {
            color: var(--pink-dark);
        }

        .breadcrumb-separator {
            color: #c7aab3;
        }

        /* Product Layout */

        .product-detail-container {
            display: grid;
            grid-template-columns: minmax(0, 1.05fr) minmax(0, 0.95fr);
            align-items: stretch;
            gap: 55px;
        }

        /* Product Image */

        .detail-image {
            position: relative;
            display: flex;
            min-width: 0;
            min-height: 480px;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            padding: 35px;
            background:
                radial-gradient(
                    circle at center,
                    #ffffff 0%,
                    #fff9f7 48%,
                    #f8e9eb 100%
                );
            border: 1px solid var(--border);
            border-radius: 22px;
            box-shadow: var(--shadow);
        }

        .image-decoration {
            position: absolute;
            right: 22px;
            bottom: 20px;
            color: rgba(163, 78, 105, 0.16);
            font-family: 'Playfair Display', serif;
            font-size: 65px;
            pointer-events: none;
        }

        .detail-image img {
            position: relative;
            z-index: 1;
            display: block;
            width: 100%;
            max-width: 450px;
            height: 420px;
            object-fit: contain;
            object-position: center;
            border-radius: 12px;
            transition: transform 0.4s ease;
        }

        .detail-image:hover img {
            transform: scale(1.035);
        }

        /* Product Information */

        .detail-info {
            display: flex;
            min-width: 0;
            flex-direction: column;
            align-items: flex-start;
            justify-content: center;
            padding: 12px 0;
        }

        .product-eyebrow {
            margin: 0 0 16px;
            color: var(--pink-dark);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        .category {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 13px;
            border: 1px solid #efdae1;
            border-radius: 20px;
            background: var(--pink-light);
            color: var(--pink-dark);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .category-dot {
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: var(--pink);
        }

        .detail-info h1 {
            margin: 20px 0 14px;
            color: var(--text);
            font-family: 'Playfair Display', serif;
            font-size: clamp(32px, 4vw, 43px);
            font-weight: 500;
            line-height: 1.22;
            overflow-wrap: anywhere;
        }

        .product-subtitle {
            margin: 0;
            color: var(--muted);
            font-size: 13px;
            line-height: 1.8;
        }

        /* Price */

        .price-section {
            display: flex;
            align-items: baseline;
            flex-wrap: wrap;
            gap: 10px;
            margin: 25px 0 20px;
        }

        .detail-price {
            color: var(--pink-dark);
            font-family: 'Playfair Display', serif;
            font-size: 34px;
            font-weight: 700;
        }

        .price-caption {
            color: var(--muted);
            font-size: 11px;
        }

        .price-divider {
            width: 100%;
            height: 1px;
            background: var(--border);
        }

        /* Description */

        .description-heading {
            margin: 23px 0 9px;
            color: var(--text);
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .detail-description {
            margin: 0;
            color: var(--muted);
            font-size: 13px;
            line-height: 2;
            overflow-wrap: anywhere;
        }

        /* Stock */

        .stock-status {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            margin: 24px 0 0;
            padding: 10px 13px;
            border: 1px solid #e0eadb;
            border-radius: 9px;
            background: #f5f8f1;
            color: #58754f;
            font-size: 11px;
            font-weight: 600;
        }

        .stock-dot {
            width: 7px;
            height: 7px;
            flex-shrink: 0;
            border-radius: 50%;
            background: #78976b;
        }

        .out-of-stock {
            border-color: #f0d4d8;
            background: #fff3f4;
            color: #b04c5b;
        }

        .out-of-stock .stock-dot {
            background: #b04c5b;
        }

        /* Quantity */

        .quantity-label {
            display: block;
            margin-bottom: 10px;
            color: var(--text);
            font-size: 12px;
            font-weight: 700;
        }

        .quantity-control {
            display: flex;
            align-items: center;
            gap: 14px;
            margin: 25px 0 18px;
        }

        .quantity-control input {
            width: 95px;
            height: 46px;
            padding: 10px 12px;
            border: 1px solid #e4cbd3;
            border-radius: 10px;
            outline: none;
            background: white;
            color: var(--text);
            font-family: 'DM Sans', sans-serif;
            font-size: 14px;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        .quantity-control input:focus {
            border-color: var(--pink);
            box-shadow: 0 0 0 3px rgba(189, 113, 136, 0.12);
        }

        .quantity-hint {
            color: var(--muted);
            font-size: 11px;
        }

        /* Buttons */

        .detail-add-cart {
            display: flex;
            width: 100%;
            min-height: 51px;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 14px 22px;
            border: 1px solid var(--pink);
            border-radius: 28px;
            background: var(--pink);
            color: white;
            font-family: 'DM Sans', sans-serif;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 8px 18px rgba(189, 113, 136, 0.19);
            transition:
                background 0.2s ease,
                transform 0.2s ease,
                box-shadow 0.2s ease;
        }

        .detail-add-cart:hover:not(:disabled) {
            transform: translateY(-2px);
            border-color: var(--pink-dark);
            background: var(--pink-dark);
            box-shadow: 0 11px 23px rgba(189, 113, 136, 0.25);
        }

        .detail-add-cart:disabled {
            border-color: #d6c7cb;
            background: #d6c7cb;
            box-shadow: none;
            cursor: not-allowed;
        }

        .button-icon {
            font-size: 17px;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 24px;
            color: var(--pink-dark);
            font-size: 12px;
            font-weight: 600;
            transition: gap 0.2s ease;
        }

        .back-link:hover {
            gap: 12px;
        }

        /* Benefits */

        .product-benefits {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 12px;
            margin-top: 45px;
        }

        .benefit-card {
            padding: 18px 12px;
            border: 1px solid var(--border);
            border-radius: 13px;
            background: rgba(255, 255, 255, 0.75);
            text-align: center;
        }

        .benefit-icon {
            margin-bottom: 9px;
            font-size: 22px;
        }

        .benefit-card h3 {
            margin: 0 0 6px;
            color: var(--text);
            font-size: 11px;
            font-weight: 700;
        }

        .benefit-card p {
            margin: 0;
            color: var(--muted);
            font-size: 10px;
            line-height: 1.7;
        }

        /* Footer */

        .detail-footer {
            padding: 22px;
            border-top: 1px solid var(--border);
            background: rgba(255, 255, 255, 0.65);
            color: var(--muted);
            font-size: 11px;
            text-align: center;
        }

        .detail-footer span {
            color: var(--pink-dark);
        }

        /* Responsive */

        @media (max-width: 850px) {
            .product-detail-container {
                grid-template-columns: minmax(0, 1fr) minmax(0, 1fr);
                gap: 30px;
            }

            .detail-image {
                min-height: 390px;
                padding: 22px;
            }

            .detail-image img {
                height: 340px;
            }

            .detail-info h1 {
                font-size: 32px;
            }
        }

        @media (max-width: 650px) {
            .detail-header {
                padding: 17px 20px;
            }

            .brand {
                font-size: 25px;
            }

            .brand-caption {
                font-size: 8px;
                letter-spacing: 1.5px;
            }

            .page-wrapper {
                padding: 25px 16px 40px;
            }

            .product-detail-container {
                grid-template-columns: 1fr;
                gap: 28px;
            }

            .detail-image {
                min-height: 320px;
                padding: 20px;
            }

            .detail-image img {
                height: 280px;
            }

            .detail-info {
                padding: 0;
            }

            .detail-info h1 {
                font-size: 34px;
            }

            .detail-price {
                font-size: 30px;
            }

            .product-benefits {
                gap: 8px;
                margin-top: 32px;
            }

            .benefit-card {
                padding: 15px 8px;
            }

            .benefit-card h3 {
                font-size: 10px;
            }

            .benefit-card p {
                font-size: 9px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            *,
            *::before,
            *::after {
                transition: none !important;
            }
        }
    </style>
</head>

<body>

    <!-- Header -->
    <header class="detail-header">

        <div>
            <a class="brand"
               href="${pageContext.request.contextPath}/home">
                CHROMA
            </a>

            <div class="brand-caption">
                Beauty in Every Shade
            </div>
        </div>

        <a class="header-link"
           href="${pageContext.request.contextPath}/products">
            ← Back to Shop
        </a>

    </header>

    <main class="page-wrapper">

        <!-- Breadcrumb -->
        <nav class="breadcrumb" aria-label="Breadcrumb">

            <a href="${pageContext.request.contextPath}/home">
                Home
            </a>

            <span class="breadcrumb-separator">/</span>

            <a href="${pageContext.request.contextPath}/products">
                Shop
            </a>

            <span class="breadcrumb-separator">/</span>

            <span>
                <c:out value="${product.productName}"/>
            </span>

        </nav>

        <!-- Product Details -->
        <section class="product-detail-container">

            <!-- Product Image -->
            <div class="detail-image">

                <img
                    src="${pageContext.request.contextPath}/${product.imageUrl}"
                    alt="<c:out value='${product.productName}'/>">

                <span class="image-decoration" aria-hidden="true">
                    ✧
                </span>

            </div>

            <!-- Product Information -->
            <div class="detail-info">

                <p class="product-eyebrow">
                    Your Next Beauty Essential
                </p>

                <span class="category">
                    <span class="category-dot"></span>

                    <c:out value="${product.categoryName}"/>
                </span>

                <h1>
                    <c:out value="${product.productName}"/>
                </h1>

                <p class="product-subtitle">
                    A little self-care, thoughtfully chosen for you.
                </p>

                <!-- Price -->
                <div class="price-section">

                    <div class="detail-price">
                        &#8377;<c:out value="${product.price}"/>
                    </div>

                    <span class="price-caption">
                        Inclusive of applicable taxes
                    </span>

                </div>

                <div class="price-divider"></div>

                <!-- Description -->
                <h2 class="description-heading">
                    Product Description
                </h2>

                <p class="detail-description">
                    <c:out value="${product.description}"/>
                </p>

                <!-- Stock and Cart -->
                <c:choose>

                    <c:when test="${product.stockQuantity > 0}">

                        <p class="stock-status">
                            <span class="stock-dot"></span>

                            In stock:
                            <c:out value="${product.stockQuantity}"/>
                            available
                        </p>

                        <form
                            action="${pageContext.request.contextPath}/cart"
                            method="post">

                            <input
                                type="hidden"
                                name="productId"
                                value="<c:out value='${product.productId}'/>">

                            <div class="quantity-control">

                                <div>
                                    <label
                                        class="quantity-label"
                                        for="quantity">
                                        Quantity
                                    </label>

                                    <input
                                        type="number"
                                        id="quantity"
                                        name="quantity"
                                        value="1"
                                        min="1"
                                        max="${product.stockQuantity}"
                                        required>
                                </div>

                                <span class="quantity-hint">
                                    Maximum
                                    <c:out value="${product.stockQuantity}"/>
                                    items
                                </span>

                            </div>

                            <button
                                type="submit"
                                class="detail-add-cart">

                                <span class="button-icon">&#43;</span>
                                Add to Cart

                            </button>

                        </form>

                    </c:when>

                    <c:otherwise>

                        <p class="stock-status out-of-stock">
                            <span class="stock-dot"></span>
                            Currently out of stock
                        </p>

                        <button
                            type="button"
                            class="detail-add-cart"
                            disabled>

                            Currently Unavailable

                        </button>

                    </c:otherwise>

                </c:choose>

                <a class="back-link"
                   href="${pageContext.request.contextPath}/products">

                    <span>&larr;</span>
                    Back to All Products

                </a>

            </div>

        </section>

        <!-- Store Benefits -->
        <section class="product-benefits"
                 aria-label="Shopping benefits">

            <div class="benefit-card">

                <div class="benefit-icon">🌸</div>

                <h3>Beauty Essentials</h3>

                <p>Thoughtfully selected for your routine.</p>

            </div>

            <div class="benefit-card">

                <div class="benefit-icon">♡</div>

                <h3>Self-Care First</h3>

                <p>Make a little time for yourself.</p>

            </div>

            <div class="benefit-card">

                <div class="benefit-icon">✧</div>

                <h3>CHROMA Experience</h3>

                <p>Beauty in every shade.</p>

            </div>

        </section>

    </main>

    <footer class="detail-footer">
        Made with <span>&hearts;</span> for your beauty journey.
        &copy; CHROMA — Beauty in Every Shade
    </footer>

</body>
</html>