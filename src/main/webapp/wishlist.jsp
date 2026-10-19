<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Wishlist | CHROMA</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #fff8fa;
    color: #493b40;
}

header {
    background: #f8e1e8;
    padding: 22px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.logo {
    font-size: 28px;
    font-weight: bold;
    letter-spacing: 4px;
    color: #a64d70;
}

nav a {
    text-decoration: none;
    color: #493b40;
    margin-left: 20px;
    font-size: 14px;
}

nav a:hover {
    color: #c45f86;
}

.container {
    max-width: 1150px;
    margin: 45px auto;
    padding: 0 20px;
}

h1 {
    text-align: center;
    color: #a64d70;
    margin-bottom: 12px;
}

.subtitle {
    text-align: center;
    margin-bottom: 30px;
    color: #806c74;
}

.message {
    text-align: center;
    background: #f8e1e8;
    color: #8f3d60;
    padding: 12px;
    border-radius: 8px;
    margin-bottom: 22px;
}

.wishlist-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
    gap: 25px;
}

.product-card {
    background: white;
    border-radius: 14px;
    overflow: hidden;
    box-shadow: 0 5px 18px rgba(120, 70, 90, 0.10);
    transition: transform 0.2s;
}

.product-card:hover {
    transform: translateY(-4px);
}

.product-card img {
    width: 100%;
    height: 230px;
    object-fit: cover;
    background: #f8eaf0;
}

.product-info {
    padding: 18px;
}

.product-info h3 {
    color: #704452;
    margin-bottom: 10px;
}

.description {
    font-size: 13px;
    color: #806c74;
    line-height: 1.5;
    margin-bottom: 12px;
}

.price {
    font-size: 19px;
    font-weight: bold;
    color: #a64d70;
    margin-bottom: 15px;
}

button {
    width: 100%;
    border: none;
    border-radius: 7px;
    padding: 11px;
    cursor: pointer;
    font-size: 14px;
}

.remove-btn {
    background: #a64d70;
    color: white;
}

.remove-btn:hover {
    background: #873a59;
}

.empty-state {
    text-align: center;
    background: white;
    padding: 45px 20px;
    border-radius: 14px;
    box-shadow: 0 5px 18px rgba(120, 70, 90, 0.08);
}

.empty-state p {
    margin: 15px 0 25px;
    color: #806c74;
}

.shop-btn {
    display: inline-block;
    padding: 12px 25px;
    background: #a64d70;
    color: white;
    text-decoration: none;
    border-radius: 7px;
}

footer {
    text-align: center;
    padding: 25px;
    margin-top: 60px;
    background: #f8e1e8;
    color: #806c74;
}

@media (max-width: 600px) {
    header {
        flex-direction: column;
    }

    nav a {
        margin: 5px;
        display: inline-block;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">CHROMA</div>

    <nav>
        <a href="${pageContext.request.contextPath}/home">Home</a>
        <a href="${pageContext.request.contextPath}/products">Shop</a>
        <a href="${pageContext.request.contextPath}/account">My Account</a>
        <a href="${pageContext.request.contextPath}/cart">Cart</a>
    </nav>
</header>

<main class="container">

    <h1>♡ My Wishlist</h1>

    <p class="subtitle">
        Your favourite beauty essentials, all in one place.
    </p>

    <c:if test="${not empty sessionScope.wishlistMessage}">
        <div class="message">
            <c:out value="${sessionScope.wishlistMessage}" />
        </div>

        <c:remove var="wishlistMessage" scope="session" />
    </c:if>

    <c:choose>

        <c:when test="${empty wishlist}">

            <div class="empty-state">
                <h2>Your wishlist is waiting for you!</h2>

                <p>
                    You haven't saved any beauty products yet.
                    Explore CHROMA and find your favourites.
                </p>

                <a class="shop-btn"
                   href="${pageContext.request.contextPath}/products">
                    Explore Products
                </a>
            </div>

        </c:when>

        <c:otherwise>

            <div class="wishlist-grid">

                <c:forEach var="item" items="${wishlist}">

                    <div class="product-card">

                        <a href="${pageContext.request.contextPath}/product-details?id=${item.productId}">
                            <img
                                src="${pageContext.request.contextPath}/${item.imageUrl}"
                                alt="<c:out value='${item.productName}'/>">
                        </a>

                        <div class="product-info">

                            <h3>
                                <c:out value="${item.productName}" />
                            </h3>

                            <p class="description">
                                <c:out value="${item.description}" />
                            </p>

                            <p class="price">
                                ₹<c:out value="${item.price}" />
                            </p>

                            <form
                                action="${pageContext.request.contextPath}/wishlist"
                                method="post">

                                <input type="hidden"
                                       name="action"
                                       value="remove">

                                <input type="hidden"
                                       name="productId"
                                       value="${item.productId}">

                                <button type="submit" class="remove-btn">
                                    Remove from Wishlist
                                </button>

                            </form>

                        </div>
                    </div>

                </c:forEach>

            </div>

        </c:otherwise>

    </c:choose>

</main>

<footer>
    <p>CHROMA — Beauty in Every Shade</p>
</footer>

</body>
</html>