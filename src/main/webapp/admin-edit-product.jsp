<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>CHROMA | Edit Product</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
      rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'DM Sans', sans-serif;
    background: #fff8f7;
    color: #493b3b;
    min-height: 100vh;
}

.header {
    background: #f6dfe3;
    padding: 22px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 1px solid #efd0d6;
}

.logo {
    font-family: 'Playfair Display', serif;
    font-size: 29px;
    letter-spacing: 4px;
    color: #704c55;
}

.header a {
    text-decoration: none;
    color: #704c55;
    font-weight: 600;
}

.container {
    max-width: 850px;
    margin: 45px auto;
    padding: 0 20px;
}

.heading {
    text-align: center;
    margin-bottom: 30px;
}

.heading h1 {
    font-family: 'Playfair Display', serif;
    font-size: 36px;
    color: #704c55;
    margin-bottom: 10px;
}

.heading p {
    color: #927c80;
}

.form-card {
    background: white;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 8px 30px rgba(112, 76, 85, 0.08);
    border: 1px solid #f2e2e4;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 22px;
}

.form-group {
    display: flex;
    flex-direction: column;
    gap: 8px;
}

.full-width {
    grid-column: 1 / -1;
}

label {
    font-size: 14px;
    font-weight: 600;
    color: #654b51;
}

input,
textarea,
select {
    width: 100%;
    padding: 12px 14px;
    border: 1px solid #e7d4d8;
    border-radius: 9px;
    font-family: inherit;
    font-size: 14px;
    color: #493b3b;
    background: #fffdfd;
    outline: none;
}

input:focus,
textarea:focus,
select:focus {
    border-color: #bd8795;
    box-shadow: 0 0 0 3px rgba(189, 135, 149, 0.12);
}

textarea {
    min-height: 110px;
    resize: vertical;
}

.checkbox-row {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-top: 5px;
}

.checkbox-row input {
    width: auto;
    accent-color: #ad7181;
}

.checkbox-row label {
    font-weight: 500;
}

.error {
    background: #fff0f0;
    color: #b42332;
    padding: 12px 15px;
    border-radius: 8px;
    margin-bottom: 22px;
    font-size: 14px;
}

.button-row {
    display: flex;
    gap: 15px;
    margin-top: 28px;
}

.btn {
    display: inline-block;
    padding: 13px 22px;
    border-radius: 9px;
    text-decoration: none;
    font-family: inherit;
    font-size: 14px;
    font-weight: 600;
    text-align: center;
    cursor: pointer;
    border: none;
}

.btn-primary {
    background: #ad7181;
    color: white;
    flex: 1;
}

.btn-primary:hover {
    background: #925b6b;
}

.btn-secondary {
    background: #f8edef;
    color: #704c55;
}

.btn-secondary:hover {
    background: #f1dfe3;
}

.current-image {
    width: 100px;
    height: 100px;
    object-fit: cover;
    border-radius: 10px;
    border: 1px solid #f2e2e4;
    margin-top: 8px;
}

.note {
    font-size: 12px;
    color: #927c80;
    margin-top: 5px;
}

@media (max-width: 600px) {
    .form-grid {
        grid-template-columns: 1fr;
    }

    .full-width {
        grid-column: auto;
    }

    .form-card {
        padding: 22px;
    }

    .heading h1 {
        font-size: 29px;
    }
}
</style>
</head>

<body>

<header class="header">
    <div class="logo">CHROMA</div>

    <a href="${pageContext.request.contextPath}/admin/products">
        ← Back to Products
    </a>
</header>

<main class="container">

    <div class="heading">
        <h1>Edit Product</h1>
        <p>Update your beauty product details.</p>
    </div>

    <section class="form-card">

        <c:if test="${not empty error}">
            <div class="error">
                <c:out value="${error}" />
            </div>
        </c:if>

        <c:if test="${not empty product}">

            <form action="${pageContext.request.contextPath}/admin/products/edit"
                  method="post">

                <input type="hidden"
                       name="productId"
                       value="${product.productId}">

                <div class="form-grid">

                    <div class="form-group full-width">
                        <label for="productName">Product Name *</label>

                        <input type="text"
                               id="productName"
                               name="productName"
                               value="<c:out value='${product.productName}'/>"
                               required>
                    </div>

                    <div class="form-group full-width">
                        <label for="description">Description</label>

                        <textarea id="description"
                                  name="description"><c:out value="${product.description}"/></textarea>
                    </div>

                    <div class="form-group">
                        <label for="price">Price (₹) *</label>

                        <input type="number"
                               id="price"
                               name="price"
                               min="0.01"
                               step="0.01"
                               value="${product.price}"
                               required>
                    </div>

                    <div class="form-group">
                        <label for="stockQuantity">Stock Quantity *</label>

                        <input type="number"
                               id="stockQuantity"
                               name="stockQuantity"
                               min="0"
                               step="1"
                               value="${product.stockQuantity}"
                               required>
                    </div>

                    <div class="form-group">
                        <label for="categoryId">Category *</label>

                        <select id="categoryId"
                                name="categoryId"
                                required>

                            <option value="1"
                                ${product.categoryId == 1 ? 'selected' : ''}>
                                Skincare
                            </option>

                            <option value="2"
                                ${product.categoryId == 2 ? 'selected' : ''}>
                                Makeup
                            </option>

                            <option value="3"
                                ${product.categoryId == 3 ? 'selected' : ''}>
                                Haircare
                            </option>

                            <option value="4"
                                ${product.categoryId == 4 ? 'selected' : ''}>
                                Fragrance
                            </option>

                            <option value="5"
                                ${product.categoryId == 5 ? 'selected' : ''}>
                                Beauty Tools
                            </option>

                        </select>
                    </div>

                    <div class="form-group">
                        <label for="imageUrl">Product Image Path *</label>

                        <input type="text"
                               id="imageUrl"
                               name="imageUrl"
                               value="<c:out value='${product.imageUrl}'/>"
                               required>

                        <p class="note">
                            Enter the exact image path from your images folder.
                        </p>

                        <c:if test="${not empty product.imageUrl}">
                            <img class="current-image"
                                 src="${pageContext.request.contextPath}/${product.imageUrl}"
                                 alt="Current product image">
                        </c:if>
                    </div>

                    <div class="form-group full-width">
                        <div class="checkbox-row">

                            <input type="checkbox"
                                   id="featured"
                                   name="featured"
                                   value="true"
                                   ${product.featured ? 'checked' : ''}>

                            <label for="featured">
                                Display this product as a featured product
                            </label>

                        </div>
                    </div>

                </div>

                <div class="button-row">

                    <button type="submit" class="btn btn-primary">
                        Save Changes
                    </button>

                    <a href="${pageContext.request.contextPath}/admin/products"
                       class="btn btn-secondary">
                        Cancel
                    </a>

                </div>

            </form>

        </c:if>

    </section>

</main>

</body>
</html>