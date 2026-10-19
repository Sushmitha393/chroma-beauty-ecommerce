<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Shopping Bag | CHROMA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --cart-rose: #b9788b;
            --cart-rose-dark: #96586c;
            --cart-blush: #f8e9ec;
            --cart-cream: #fffaf7;
            --cart-ink: #382b30;
            --cart-muted: #817078;
            --cart-line: #eee0e3;
            --cart-sage: #687d6a;
            --cart-shadow: 0 18px 55px rgba(93, 54, 68, .08);
        }

        * { box-sizing: border-box; }

        body {
            margin: 0;
            color: var(--cart-ink);
            background:
                radial-gradient(ellipse at 8% 8%, rgba(248, 220, 228, .55), transparent 32%),
                linear-gradient(180deg, #fffaf8 0%, #fff 54%, #fbf5f3 100%);
            font-family: 'DM Sans', sans-serif;
        }

        .cart-container {
            width: min(1160px, calc(100% - 40px));
            margin: 0 auto;
            padding: 54px 0 80px;
        }

        .cart-breadcrumb {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            margin-bottom: 22px;
            color: var(--cart-muted);
            font-size: 12px;
            letter-spacing: .11em;
            text-transform: uppercase;
        }

        .cart-breadcrumb a {
            color: var(--cart-rose-dark);
            text-decoration: none;
        }

        .cart-heading {
            text-align: center;
            margin-bottom: 38px;
        }

        .cart-eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 12px;
            color: var(--cart-rose-dark);
            font-size: 11px;
            font-weight: 700;
            letter-spacing: .2em;
            text-transform: uppercase;
        }

        .cart-eyebrow::before,
        .cart-eyebrow::after {
            content: "";
            width: 25px;
            height: 1px;
            background: #d7a6b3;
        }

        .cart-heading h1 {
            margin: 0;
            font-family: 'Playfair Display', serif;
            font-size: clamp(36px, 5vw, 52px);
            font-weight: 500;
            letter-spacing: -.035em;
        }

        .cart-heading p {
            margin: 12px 0 0;
            color: var(--cart-muted);
            font-size: 15px;
            line-height: 1.7;
        }

        .cart-layout {
            display: grid;
            grid-template-columns: minmax(0, 1.75fr) minmax(285px, .85fr);
            align-items: start;
            gap: 26px;
        }

        .cart-items,
        .cart-summary {
            border: 1px solid rgba(230, 208, 215, .85);
            border-radius: 20px;
            background: rgba(255, 255, 255, .88);
            box-shadow: var(--cart-shadow);
        }

        .cart-items {
            padding: 8px 26px;
        }

        .cart-items-title {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            padding: 18px 0 15px;
            border-bottom: 1px solid var(--cart-line);
        }

        .cart-items-title h2 {
            margin: 0;
            font-family: 'Playfair Display', serif;
            font-size: 23px;
            font-weight: 600;
        }

        .cart-items-title span {
            padding: 6px 11px;
            border-radius: 30px;
            color: var(--cart-rose-dark);
            background: #fbf0f2;
            font-size: 12px;
            font-weight: 700;
        }

        .cart-item {
            display: grid;
            grid-template-columns: 124px minmax(0, 1fr) auto;
            align-items: center;
            gap: 20px;
            padding: 22px 0;
            border-bottom: 1px solid var(--cart-line);
        }

        .cart-item:last-child { border-bottom: 0; }

        .cart-item-image {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 124px;
            height: 132px;
            overflow: hidden;
            border-radius: 14px;
            background: linear-gradient(145deg, #fbf0f1, #f5e4e6);
        }

        .cart-item-image img {
            display: block;
            width: 100%;
            height: 100%;
            padding: 9px;
            object-fit: contain;
        }

        .cart-item-details { min-width: 0; }

        .cart-item h3 {
            margin: 0 0 8px;
            font-family: 'Playfair Display', serif;
            font-size: 20px;
            font-weight: 600;
            line-height: 1.35;
        }

        .cart-item-price {
            margin: 0 0 15px;
            color: var(--cart-muted);
            font-size: 13px;
        }

        .cart-item-price strong {
            color: var(--cart-ink);
            font-weight: 700;
        }

        .cart-item-actions {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 9px;
        }

        .quantity-form {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin: 0;
        }

        .quantity-form label {
            color: var(--cart-muted);
            font-size: 12px;
            font-weight: 600;
        }

        .quantity-form input {
            width: 62px;
            height: 36px;
            padding: 0 8px;
            border: 1px solid #e5cfd6;
            border-radius: 8px;
            outline: none;
            color: var(--cart-ink);
            background: #fffdfc;
            font: inherit;
        }

        .quantity-form input:focus {
            border-color: var(--cart-rose);
            box-shadow: 0 0 0 3px rgba(185, 120, 139, .12);
        }

        .update-button,
        .remove-button {
            min-height: 36px;
            padding: 8px 12px;
            border-radius: 8px;
            font: inherit;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: background .2s ease, color .2s ease, border-color .2s ease;
        }

        .update-button {
            border: 1px solid var(--cart-rose);
            color: #fff;
            background: var(--cart-rose);
        }

        .update-button:hover { background: var(--cart-rose-dark); }

        .remove-form { margin: 0; }

        .remove-button {
            border: 1px solid #ead4db;
            color: var(--cart-rose-dark);
            background: #fff;
        }

        .remove-button:hover {
            border-color: #d5a7b4;
            background: #fff3f5;
        }

        .item-subtotal {
            align-self: start;
            padding-top: 4px;
            color: var(--cart-ink);
            font-size: 15px;
            font-weight: 700;
            white-space: nowrap;
        }

        .cart-summary {
            position: sticky;
            top: 24px;
            padding: 27px;
        }

        .summary-kicker {
            margin: 0 0 7px;
            color: var(--cart-rose-dark);
            font-size: 10px;
            font-weight: 700;
            letter-spacing: .18em;
            text-transform: uppercase;
        }

        .cart-summary h2 {
            margin: 0 0 23px;
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            font-weight: 600;
        }

        .summary-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            margin: 16px 0;
            color: var(--cart-muted);
            font-size: 14px;
        }

        .summary-row strong {
            color: var(--cart-ink);
            font-weight: 700;
        }

        .summary-divider {
            height: 1px;
            margin: 21px 0;
            background: var(--cart-line);
        }

        .summary-total {
            margin: 0 0 21px;
            color: var(--cart-ink);
            font-size: 15px;
            font-weight: 700;
        }

        .summary-total strong {
            color: var(--cart-rose-dark);
            font-size: 25px;
        }

        .checkout-btn,
        .cart-button {
            display: flex;
            width: 100%;
            min-height: 49px;
            align-items: center;
            justify-content: center;
            gap: 9px;
            padding: 13px 16px;
            border: 1px solid transparent;
            border-radius: 10px;
            text-align: center;
            text-decoration: none;
            font-family: 'DM Sans', sans-serif;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: transform .2s ease, background .2s ease, box-shadow .2s ease;
        }

        .checkout-btn {
            color: #fff;
            background: linear-gradient(135deg, #c88e9e, #ad6e83);
            box-shadow: 0 9px 20px rgba(173, 110, 131, .2);
        }

        .checkout-btn:hover {
            transform: translateY(-2px);
            background: linear-gradient(135deg, #b8798d, #98596e);
            box-shadow: 0 12px 24px rgba(173, 110, 131, .26);
        }

        .continue-shopping {
            margin-top: 11px;
            border-color: #ead5dc;
            color: var(--cart-rose-dark);
            background: #fff8f8;
        }

        .continue-shopping:hover { background: #f9e9ed; }

        .secure-note {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 7px;
            margin: 17px 0 0;
            color: var(--cart-muted);
            font-size: 11px;
            text-align: center;
        }

        .secure-note span { color: var(--cart-sage); }

        .empty-cart {
            max-width: 690px;
            margin: 0 auto;
            padding: 58px 30px;
            border: 1px solid rgba(230, 208, 215, .85);
            border-radius: 22px;
            background: rgba(255, 255, 255, .9);
            box-shadow: var(--cart-shadow);
            text-align: center;
        }

        .empty-cart-icon {
            display: grid;
            width: 86px;
            height: 86px;
            place-items: center;
            margin: 0 auto 22px;
            border-radius: 50%;
            color: var(--cart-rose-dark);
            background: var(--cart-blush);
            font-size: 35px;
        }

        .empty-cart h2 {
            margin: 0;
            font-family: 'Playfair Display', serif;
            font-size: clamp(25px, 4vw, 33px);
            font-weight: 600;
        }

        .empty-cart p {
            max-width: 390px;
            margin: 13px auto 25px;
            color: var(--cart-muted);
            font-size: 14px;
            line-height: 1.8;
        }

        .empty-cart .cart-button {
            display: inline-flex;
            width: auto;
            min-width: 190px;
        }

        @media (max-width: 900px) {
            .cart-layout { grid-template-columns: minmax(0, 1fr); }
            .cart-summary { position: static; }
        }

        @media (max-width: 600px) {
            .cart-container {
                width: min(100% - 26px, 520px);
                padding: 35px 0 55px;
            }

            .cart-heading { margin-bottom: 26px; }
            .cart-items { padding: 5px 15px; }
            .cart-items-title h2 { font-size: 20px; }

            .cart-item {
                grid-template-columns: 82px minmax(0, 1fr);
                gap: 13px;
                padding: 18px 0;
            }

            .cart-item-image {
                width: 82px;
                height: 95px;
                grid-row: span 2;
            }

            .cart-item h3 { font-size: 17px; }
            .cart-item-price { margin-bottom: 11px; }
            .cart-item-actions { gap: 7px; }
            .quantity-form { flex-wrap: wrap; gap: 6px; }
            .quantity-form label { width: 100%; }
            .quantity-form input { width: 54px; }
            .update-button, .remove-button { padding: 8px 9px; }
            .item-subtotal {
                grid-column: 2;
                padding-top: 0;
                font-size: 14px;
            }

            .cart-summary { padding: 22px; }
            .empty-cart { padding: 42px 20px; }
        }

        @media (prefers-reduced-motion: reduce) {
            *, *::before, *::after {
                scroll-behavior: auto !important;
                transition-duration: .01ms !important;
            }
        }
    </style>
</head>
<body>
<main class="cart-container">
    <nav class="cart-breadcrumb" aria-label="Breadcrumb">
        <a href="${pageContext.request.contextPath}/home">Home</a>
        <span aria-hidden="true">/</span>
        <span>Shopping Bag</span>
    </nav>

    <header class="cart-heading">
        <div class="cart-eyebrow">A little self-care</div>
        <h1>My Shopping Bag</h1>
        <p>Your beauty favourites, all in one place.</p>
    </header>

    <c:choose>
        <c:when test="${empty cart}">
            <section class="empty-cart">
                <div class="empty-cart-icon" aria-hidden="true">♡</div>
                <h2>Your bag is waiting for a little beauty.</h2>
                <p>You haven't added any products to your cart yet. Find something lovely for your next self-care moment.</p>
                <a class="cart-button checkout-btn"
                   href="${pageContext.request.contextPath}/products">Explore Products <span aria-hidden="true">→</span></a>
            </section>
        </c:when>

        <c:otherwise>
            <div class="cart-layout">
                <section class="cart-items" aria-label="Items in your shopping bag">
                    <div class="cart-items-title">
                        <h2>Your selections</h2>
                        <span><c:out value="${cart.size()}"/> item(s)</span>
                    </div>

                    <c:forEach var="item" items="${cart}">
                        <article class="cart-item">
                            <div class="cart-item-image">
                                <img
                                    src="${pageContext.request.contextPath}/${item.imageUrl}"
                                    alt="<c:out value='${item.productName}'/>">
                            </div>

                            <div class="cart-item-details">
                                <h3><c:out value="${item.productName}"/></h3>
                                <p class="cart-item-price">Price: <strong>₹<c:out value="${item.price}"/></strong></p>

                                <div class="cart-item-actions">
                                    <form class="quantity-form" action="${pageContext.request.contextPath}/cart" method="post">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="productId" value="${item.productId}">
                                        <label for="quantity-${item.productId}">Quantity</label>
                                        <input
                                            type="number"
                                            id="quantity-${item.productId}"
                                            name="quantity"
                                            value="${item.quantity}"
                                            min="1"
                                            required>
                                        <button class="update-button" type="submit">Update</button>
                                    </form>

                                    <form class="remove-form" action="${pageContext.request.contextPath}/cart" method="post">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="productId" value="${item.productId}">
                                        <button class="remove-button" type="submit">Remove</button>
                                    </form>
                                </div>
                            </div>

                            <div class="item-subtotal">₹<c:out value="${item.subtotal}"/></div>
                        </article>
                    </c:forEach>
                </section>

                <aside class="cart-summary" aria-label="Order summary">
                    <p class="summary-kicker">Almost yours</p>
                    <h2>Order Summary</h2>

                    <div class="summary-row">
                        <span>Items in your bag</span>
                        <strong><c:out value="${cart.size()}"/></strong>
                    </div>

                    <div class="summary-row">
                        <span>Delivery</span>
                        <strong>Calculated at checkout</strong>
                    </div>

                    <div class="summary-divider"></div>

                    <div class="summary-row summary-total">
                        <span>Subtotal</span>
                        <strong>₹<c:out value="${cartTotal}"/></strong>
                    </div>

                    <a class="checkout-btn" href="${pageContext.request.contextPath}/checkout">
                        Proceed to Checkout <span aria-hidden="true">→</span>
                    </a>

                    <a class="cart-button continue-shopping"
                       href="${pageContext.request.contextPath}/products">
                        Continue Shopping
                    </a>

                    <p class="secure-note"><span aria-hidden="true">✓</span> Your beauty picks are waiting for you.</p>
                </aside>
            </div>
        </c:otherwise>
    </c:choose>
</main>
</body>
</html>
