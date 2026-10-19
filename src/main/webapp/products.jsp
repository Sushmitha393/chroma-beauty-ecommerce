<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Shop All Products | CHROMA</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap"
      rel="stylesheet">

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/style.css">

<style>
/* =========================================
   CHROMA PRODUCT CATALOGUE
========================================= */

:root {
    --rose: #b87589;
    --rose-dark: #95566c;
    --rose-light: #f7e7ec;
    --blush: #fff5f6;
    --cream: #fffaf5;
    --text: #41313a;
    --muted: #8b7981;
    --border: #f0e2e6;
    --sage: #7e8d76;
    --shadow: 0 12px 35px rgba(107, 65, 81, 0.07);
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #fffaf9;
    color: var(--text);
    font-family: 'DM Sans', sans-serif;
}

a {
    text-decoration: none;
}

button,
input {
    font: inherit;
}

/* ANNOUNCEMENT BAR */

.announcement {
    display: flex;
    justify-content: center;
    align-items: center;
    flex-wrap: wrap;
    gap: 10px;
    padding: 10px 15px;
    background: #f4e3e7;
    color: #805968;
    text-align: center;
    font-size: 9px;
    font-weight: 700;
    letter-spacing: 1.5px;
}

.announcement span {
    color: var(--rose);
}

.announcement b {
    margin-left: 8px;
    padding-left: 14px;
    border-left: 1px solid #d9b7c2;
    font-size: 10px;
    font-weight: 600;
    letter-spacing: 0.3px;
}

/* HEADER */

.topbar {
    position: relative;
    z-index: 20;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 24px;
    padding: 18px 5%;
    background: rgba(255, 253, 251, 0.97);
    border-bottom: 1px solid #f3e9e9;
}

.brand {
    display: flex;
    align-items: center;
    gap: 10px;
    flex-shrink: 0;
    color: var(--text);
}

.brand-mark {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 42px;
    height: 42px;
    border: 1px solid #e9ccd5;
    border-radius: 50%;
    background: var(--blush);
    color: var(--rose-dark);
    font-size: 24px;
}

.brand-text {
    font-family: 'Playfair Display', serif;
    font-size: 23px;
    font-weight: 700;
    letter-spacing: 2px;
}

.brand-text small {
    display: block;
    margin-top: 3px;
    color: var(--muted);
    font-family: 'DM Sans', sans-serif;
    font-size: 8px;
    font-weight: 500;
    letter-spacing: 1px;
}

.main-nav {
    display: flex;
    align-items: center;
    gap: 23px;
}

.nav-link {
    position: relative;
    padding: 8px 0;
    color: #65535c;
    font-size: 12px;
    font-weight: 500;
    transition: color 0.2s;
}

.nav-link:hover,
.nav-link.active {
    color: var(--rose-dark);
}

.nav-link.active::after {
    position: absolute;
    right: 0;
    bottom: 0;
    left: 0;
    height: 2px;
    border-radius: 2px;
    background: var(--rose);
    content: "";
}

.search-box {
    display: flex;
    align-items: center;
    gap: 9px;
    width: 210px;
    padding: 10px 13px;
    border: 1px solid #efe1e5;
    border-radius: 25px;
    background: #fff8f9;
}

.search-box > span {
    color: var(--rose);
    font-size: 20px;
}

.search-box input {
    width: 100%;
    min-width: 0;
    padding: 0;
    border: none;
    outline: none;
    background: transparent;
    color: var(--text);
    font-size: 10px;
}

.search-box input::placeholder {
    color: #aa979f;
}

.header-actions {
    display: flex;
    align-items: center;
    gap: 15px;
}

.header-icon {
    position: relative;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 34px;
    height: 34px;
    border: 1px solid #f0e3e6;
    border-radius: 50%;
    background: white;
    color: var(--rose-dark);
    font-size: 18px;
    transition: background 0.2s, transform 0.2s;
}

.header-icon:hover {
    transform: translateY(-2px);
    background: var(--rose-light);
}

.badge {
    position: absolute;
    top: -5px;
    right: -5px;
    display: flex;
    align-items: center;
    justify-content: center;
    min-width: 17px;
    height: 17px;
    padding: 0 4px;
    border: 2px solid white;
    border-radius: 50px;
    background: var(--rose-dark);
    color: white;
    font-size: 8px;
    font-weight: 700;
}

.menu-toggle {
    display: none;
}

/* CATALOGUE PAGE */

.catalogue-page {
    min-height: 80vh;
    padding: 0 5% 85px;
    background:
        radial-gradient(ellipse at 5% 8%,
            rgba(247, 224, 231, 0.35), transparent 32%),
        radial-gradient(ellipse at 96% 35%,
            rgba(247, 237, 224, 0.38), transparent 30%),
        #fffaf9;
}

/* HERO HEADING */

.catalogue-heading {
    position: relative;
    overflow: hidden;
    max-width: 1400px;
    margin: 0 auto;
    padding: 67px 20px 52px;
    text-align: center;
}

.catalogue-heading::before,
.catalogue-heading::after {
    position: absolute;
    z-index: 0;
    width: 175px;
    height: 175px;
    border: 1px solid rgba(197, 145, 162, 0.15);
    border-radius: 50%;
    content: "";
    pointer-events: none;
}

.catalogue-heading::before {
    top: 15px;
    left: 8%;
}

.catalogue-heading::after {
    right: 8%;
    bottom: -75px;
}

.catalogue-eyebrow {
    position: relative;
    z-index: 1;
    display: inline-flex;
    align-items: center;
    gap: 11px;
    margin: 0 0 16px;
    color: var(--rose-dark);
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 3px;
}

.catalogue-eyebrow::before,
.catalogue-eyebrow::after {
    width: 25px;
    height: 1px;
    background: #d9aab9;
    content: "";
}

.catalogue-heading h1 {
    position: relative;
    z-index: 1;
    margin: 0 0 15px;
    color: var(--text);
    font-family: 'Playfair Display', serif;
    font-size: clamp(38px, 4.5vw, 57px);
    font-weight: 500;
    letter-spacing: -1.5px;
    line-height: 1.2;
}

.catalogue-heading h1 span {
    color: var(--rose);
    font-style: italic;
}

.catalogue-heading > p:last-child {
    position: relative;
    z-index: 1;
    margin: 0;
    color: var(--muted);
    font-size: 13px;
    line-height: 1.8;
}

/* SECTION HEADING */

.catalogue-products {
    max-width: 1400px;
    margin: 0 auto;
}

.catalogue-toolbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    margin-bottom: 25px;
    padding-bottom: 17px;
    border-bottom: 1px solid var(--border);
}

.catalogue-toolbar h2 {
    margin: 0;
    color: var(--text);
    font-family: 'Playfair Display', serif;
    font-size: 25px;
    font-weight: 500;
}

.catalogue-toolbar p {
    margin: 5px 0 0;
    color: var(--muted);
    font-size: 11px;
}

.collection-label {
    padding: 9px 14px;
    border: 1px solid #ead5dd;
    border-radius: 30px;
    background: #fff5f7;
    color: var(--rose-dark);
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 0.5px;
}

/* PRODUCT GRID */

.product-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 24px;
}

/* PRODUCT CARD */

.product-card {
    position: relative;
    min-width: 0;
    overflow: hidden;
    border: 1px solid #f0e5e7;
    border-radius: 16px;
    background: #fff;
    box-shadow: 0 4px 16px rgba(95, 61, 73, 0.025);
    transition: transform 0.28s ease,
                box-shadow 0.28s ease,
                border-color 0.28s ease;
}

.product-card:hover {
    transform: translateY(-5px);
    border-color: #e7c9d3;
    box-shadow: 0 16px 35px rgba(111, 68, 84, 0.10);
}

/* PRODUCT IMAGE */

.product-photo {
    position: relative;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    height: 245px;
    overflow: hidden;
    padding: 12px;
    background: linear-gradient(145deg, #fff7f7, #f9eded);
}

.product-photo::after {
    position: absolute;
    right: 0;
    bottom: 0;
    left: 0;
    height: 1px;
    background: rgba(225, 201, 207, 0.45);
    content: "";
}

.product-photo img {
    display: block;
    width: 100%;
    height: 100%;
    max-width: 100%;
    object-fit: contain;
    object-position: center;
    transition: transform 0.45s ease;
}

.product-card:hover .product-photo img {
    transform: scale(1.045);
}

/* PRODUCT INFORMATION */

.product-info {
    padding: 18px 17px 19px;
}

.product-category {
    display: block;
    overflow: hidden;
    margin-bottom: 9px;
    color: var(--rose-dark);
    font-size: 9px;
    font-weight: 700;
    letter-spacing: 1.5px;
    text-overflow: ellipsis;
    text-transform: uppercase;
    white-space: nowrap;
}

.product-info h3 {
    min-height: 48px;
    margin: 0 0 10px;
    color: var(--text);
    font-family: 'Playfair Display', serif;
    font-size: 18px;
    font-weight: 500;
    line-height: 1.4;
    overflow-wrap: anywhere;
}

.product-price {
    display: flex;
    align-items: baseline;
    gap: 7px;
    margin-bottom: 17px;
}

.product-price .currency {
    color: var(--rose-dark);
    font-size: 12px;
    font-weight: 600;
}

.product-price .amount {
    color: var(--text);
    font-size: 20px;
    font-weight: 700;
    letter-spacing: -0.4px;
}

/* ADD TO CART */

.product-actions {
    display: grid;
    grid-template-columns: minmax(0, 1fr);
    gap: 9px;
}

.add-cart {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    width: 100%;
    min-height: 43px;
    padding: 11px 12px;
    border: 1px solid var(--rose);
    border-radius: 8px;
    background: linear-gradient(135deg, #c78a9d, #b6758b);
    color: white;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.4px;
    cursor: pointer;
    transition: background 0.2s, box-shadow 0.2s, transform 0.2s;
}

.add-cart:hover {
    transform: translateY(-1px);
    background: linear-gradient(135deg, #b8798e, #98566d);
    box-shadow: 0 6px 14px rgba(173, 108, 131, 0.18);
}

.cart-plus {
    font-size: 17px;
    font-weight: 400;
}

/* WISHLIST */

.add-wishlist {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 7px;
    width: 100%;
    min-height: 39px;
    padding: 9px 10px;
    border: 1px solid #efdee4;
    border-radius: 8px;
    background: #fffafb;
    color: #a56a7d;
    font-size: 11px;
    font-weight: 600;
    cursor: pointer;
    transition: border-color 0.2s,
                background 0.2s,
                color 0.2s;
}

.add-wishlist:hover {
    border-color: #d9a9b9;
    background: #f9e9ee;
    color: #8d4c62;
}

.heart-icon {
    font-size: 16px;
}

/* EMPTY RESULTS */

.no-products {
    grid-column: 1 / -1;
    padding: 65px 20px;
    border: 1px solid var(--border);
    border-radius: 18px;
    background: #fff;
    text-align: center;
}

.no-products-icon {
    margin-bottom: 15px;
    color: var(--rose);
    font-size: 35px;
}

.no-products h3 {
    margin: 0 0 10px;
    font-family: 'Playfair Display', serif;
    font-size: 27px;
    font-weight: 500;
}

.no-products p {
    margin: 0;
    color: var(--muted);
    font-size: 13px;
}

/* BOTTOM NOTE */

.catalogue-note {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    margin-top: 45px;
    padding: 18px;
    border-top: 1px solid var(--border);
    color: var(--muted);
    text-align: center;
    font-size: 11px;
    line-height: 1.7;
}

.catalogue-note span {
    color: var(--rose);
    font-size: 18px;
}

/* RESPONSIVE */

@media (max-width: 1200px) {
    .topbar {
        gap: 16px;
        padding-right: 3%;
        padding-left: 3%;
    }

    .main-nav {
        gap: 15px;
    }

    .search-box {
        width: 175px;
    }

    .product-grid {
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 20px;
    }

    .product-photo {
        height: 230px;
    }
}

@media (max-width: 950px) {
    .topbar {
        flex-wrap: wrap;
    }

    .main-nav {
        order: 5;
        width: 100%;
        justify-content: center;
        padding-top: 12px;
        border-top: 1px solid #f4e9ec;
    }

    .search-box {
        flex: 1;
        max-width: 260px;
    }

    .product-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .product-photo {
        height: 260px;
    }
}

@media (max-width: 600px) {
    .announcement {
        gap: 6px;
        padding: 10px 8px;
        font-size: 8px;
        letter-spacing: 0.8px;
    }

    .announcement b {
        margin-left: 4px;
        padding-left: 8px;
        font-size: 9px;
    }

    .topbar {
        gap: 12px;
        padding: 14px 16px;
    }

    .brand-mark {
        width: 36px;
        height: 36px;
        font-size: 21px;
    }

    .brand-text {
        font-size: 19px;
    }

    .brand-text small {
        font-size: 7px;
    }

    .menu-toggle {
        display: flex;
        flex-direction: column;
        justify-content: center;
        gap: 5px;
        width: 34px;
        height: 34px;
        padding: 7px;
        border: 1px solid #ead9df;
        border-radius: 8px;
        background: white;
        cursor: pointer;
    }

    .menu-toggle span {
        display: block;
        width: 100%;
        height: 2px;
        border-radius: 2px;
        background: var(--rose-dark);
    }

    .main-nav {
        display: none;
        flex-direction: column;
        align-items: stretch;
        gap: 0;
        order: 6;
        width: 100%;
        padding: 8px 0;
        border-top: 1px solid var(--border);
    }

    .main-nav.open {
        display: flex;
    }

    .nav-link {
        padding: 13px 8px;
        border-bottom: 1px solid #f7eeee;
        font-size: 13px;
    }

    .nav-link.active::after {
        display: none;
    }

    .search-box {
        order: 7;
        flex: 1 1 100%;
        width: 100%;
        max-width: none;
    }

    .header-actions {
        margin-left: auto;
        gap: 8px;
    }

    .header-icon {
        width: 31px;
        height: 31px;
        font-size: 16px;
    }

    .catalogue-page {
        padding-right: 15px;
        padding-left: 15px;
    }

    .catalogue-heading {
        padding: 52px 5px 37px;
    }

    .catalogue-heading::before {
        left: -80px;
    }

    .catalogue-heading::after {
        right: -80px;
    }

    .catalogue-eyebrow {
        font-size: 8px;
        letter-spacing: 2px;
    }

    .catalogue-heading h1 {
        font-size: 38px;
        letter-spacing: -0.7px;
    }

    .catalogue-heading > p:last-child {
        font-size: 12px;
    }

    .catalogue-toolbar {
        align-items: flex-start;
        margin-bottom: 18px;
    }

    .catalogue-toolbar h2 {
        font-size: 22px;
    }

    .catalogue-toolbar p {
        font-size: 10px;
    }

    .collection-label {
        padding: 8px 10px;
        font-size: 9px;
    }

    .product-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 12px;
    }

    .product-card {
        border-radius: 12px;
    }

    .product-photo {
        height: clamp(135px, 42vw, 205px);
        padding: 7px;
    }

    .product-info {
        padding: 12px 10px 13px;
    }

    .product-category {
        margin-bottom: 7px;
        font-size: 8px;
        letter-spacing: 1px;
    }

    .product-info h3 {
        min-height: 42px;
        margin-bottom: 8px;
        font-size: 15px;
        line-height: 1.4;
    }

    .product-price {
        gap: 4px;
        margin-bottom: 12px;
    }

    .product-price .amount {
        font-size: 17px;
    }

    .add-cart {
        min-height: 39px;
        padding: 9px 5px;
        font-size: 10px;
    }

    .add-wishlist {
        min-height: 36px;
        padding: 7px 3px;
        font-size: 9px;
    }

    .catalogue-note {
        margin-top: 28px;
        padding: 16px 4px;
        font-size: 10px;
    }
}

@media (max-width: 350px) {
    .header-actions {
        gap: 5px;
    }

    .brand {
        gap: 6px;
    }

    .brand-text {
        font-size: 17px;
    }

    .product-grid {
        gap: 9px;
    }

    .product-info {
        padding-right: 8px;
        padding-left: 8px;
    }

    .product-info h3 {
        font-size: 14px;
    }

    .collection-label {
        font-size: 8px;
    }
}
</style>
</head>

<body>

<!-- ANNOUNCEMENT BAR -->

<div class="announcement">
    <span>✦</span>
    <span>A LITTLE SELF-CARE GOES A LONG WAY</span>
    <span>✦</span>
    <b>Free delivery on orders over ₹999</b>
</div>


<!-- HEADER -->

<header class="topbar">

    <a class="brand"
       href="${pageContext.request.contextPath}/home"
       aria-label="CHROMA home">

        <span class="brand-mark">❋</span>

        <span class="brand-text">
            CHROMA
            <small>Beauty in Every Shade</small>
        </span>

    </a>


    <button class="menu-toggle"
            id="menuToggle"
            type="button"
            aria-label="Open navigation"
            aria-expanded="false"
            aria-controls="mainNav">

        <span></span>
        <span></span>
        <span></span>

    </button>


    <!-- NAVIGATION -->

    <nav class="main-nav" id="mainNav">

        <a class="nav-link"
           href="${pageContext.request.contextPath}/home">
            Home
        </a>

        <a class="nav-link active"
           href="${pageContext.request.contextPath}/products">
            Shop
        </a>

        <a class="nav-link"
           href="${pageContext.request.contextPath}/home#categories">
            Categories
        </a>

        <a class="nav-link"
           href="${pageContext.request.contextPath}/home#about">
            About
        </a>

        <a class="nav-link"
           href="${pageContext.request.contextPath}/home#contact">
            Contact
        </a>

    </nav>


    <!-- SEARCH -->

    <form class="search-box"
          action="${pageContext.request.contextPath}/products"
          method="get">

        <span aria-hidden="true">⌕</span>

        <input type="search"
               name="q"
               value="<c:out value='${param.q}'/>"
               placeholder="Search beauty products..."
               aria-label="Search beauty products">

    </form>


    <!-- HEADER ACTIONS -->

    <div class="header-actions">

        <a class="header-icon"
           href="${pageContext.request.contextPath}/wishlist"
           aria-label="Wishlist">

            ♡

            <span class="badge" id="wishlistCount">0</span>

        </a>

        <a class="header-icon profile-icon"
           href="${pageContext.request.contextPath}/login"
           aria-label="Profile">

            ♙

        </a>

        <a class="header-icon"
           href="${pageContext.request.contextPath}/cart"
           aria-label="Shopping cart">

            🛒

            <span class="badge" id="cartCount">0</span>

        </a>

    </div>

</header>


<!-- PRODUCT CATALOGUE -->

<main class="catalogue-page">

    <!-- HEADING -->

    <section class="catalogue-heading">

        <p class="catalogue-eyebrow">
            THE CHROMA COLLECTION
        </p>

        <h1>Shop All <span>Products</span></h1>

        <p>
            Thoughtfully chosen beauty essentials, made for your everyday rituals.
        </p>

    </section>


    <!-- PRODUCTS -->

    <section class="catalogue-products">

        <div class="catalogue-toolbar">

            <div>
                <h2>Find Your Favourites</h2>
                <p>Little luxuries for your beauty routine.</p>
            </div>

            <span class="collection-label">
                ✦ THE COLLECTION
            </span>

        </div>


        <div class="product-grid">

            <!-- DATABASE PRODUCTS -->

            <c:forEach var="product" items="${products}">

                <article class="product-card">

                    <!-- PRODUCT IMAGE -->

                    <a class="product-photo"
                       href="${pageContext.request.contextPath}/product-details?id=${product.productId}"
                       aria-label="View <c:out value='${product.productName}'/>">

                        <img
                            src="${pageContext.request.contextPath}/${product.imageUrl}"
                            alt="<c:out value='${product.productName}'/>"
                            loading="lazy">

                    </a>


                    <!-- PRODUCT INFORMATION -->

                    <div class="product-info">

                        <span class="product-category">
                            <c:out value="${product.categoryName}"/>
                        </span>

                        <h3>
                            <c:out value="${product.productName}"/>
                        </h3>

                        <div class="product-price">

                            <span class="currency">₹</span>

                            <span class="amount">
                                <c:out value="${product.price}"/>
                            </span>

                        </div>


                        <!-- PRODUCT ACTIONS -->

                        <div class="product-actions">

                            <!-- ADD TO CART -->

                            <form action="${pageContext.request.contextPath}/cart"
                                  method="post">

                                <input type="hidden"
                                       name="productId"
                                       value="${product.productId}">

                                <input type="hidden"
                                       name="quantity"
                                       value="1">

                                <button class="add-cart" type="submit">

                                    <span class="cart-plus">+</span>
                                    Add to Bag

                                </button>

                            </form>


                            <!-- ADD TO WISHLIST -->

                            <form action="${pageContext.request.contextPath}/wishlist"
                                  method="post">

                                <input type="hidden"
                                       name="action"
                                       value="add">

                                <input type="hidden"
                                       name="productId"
                                       value="${product.productId}">

                                <button type="submit" class="add-wishlist">

                                    <span class="heart-icon">♡</span>
                                    Add to Wishlist

                                </button>

                            </form>

                        </div>

                    </div>

                </article>

            </c:forEach>


            <!-- EMPTY PRODUCT LIST -->

            <c:if test="${empty products}">

                <div class="no-products">

                    <div class="no-products-icon">♡</div>

                    <h3>
                        A little quiet in our collection
                    </h3>

                    <p>
                        We couldn't find any products to display right now.
                        Please try again later.
                    </p>

                </div>

            </c:if>

        </div>


        <!-- BOTTOM NOTE -->

        <div class="catalogue-note">

            <span>✧</span>

            <div>
                Find your shade. Embrace your ritual.
                <br>
                <strong>Beauty in Every Shade — CHROMA.</strong>
            </div>

            <span>✧</span>

        </div>

    </section>

</main>


<!-- MOBILE NAVIGATION -->

<script>
(function () {
    const menuToggle = document.getElementById("menuToggle");
    const mainNav = document.getElementById("mainNav");

    if (menuToggle && mainNav) {
        menuToggle.addEventListener("click", function () {
            const isOpen = mainNav.classList.toggle("open");

            menuToggle.setAttribute("aria-expanded", String(isOpen));

            menuToggle.setAttribute(
                "aria-label",
                isOpen ? "Close navigation" : "Open navigation"
            );
        });
    }
})();
</script>

<script src="${pageContext.request.contextPath}/js/script.js"></script>

</body>
</html>