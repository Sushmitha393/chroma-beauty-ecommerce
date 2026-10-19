<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>CHROMA | Manage Products</title>

<link rel="stylesheet"
    href="${pageContext.request.contextPath}/style.css">

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
    rel="stylesheet">

<style>
.admin-products-container {
    max-width: 1250px;
    margin: 40px auto;
    padding: 24px;
}

.action-buttons {
    display: flex;
    align-items: center;
    gap: 8px;
}

.action-buttons form {
    margin: 0;
}

.delete-btn {
    padding: 8px 16px;
    background: #b94a58;
    color: white;
    border: none;
    border-radius: 7px;
    font-family: inherit;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
}

.delete-btn:hover {
    background: #963746;
}

.admin-products-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 16px;
    flex-wrap: wrap;
    margin-bottom: 30px;
}

.admin-products-header h1 {
    font-family: 'Playfair Display', serif;
    font-size: 36px;
    color: #603d4b;
}

.admin-products-header p {
    margin-top: 8px;
    color: #806b74;
}

.admin-button {
    display: inline-block;
    padding: 11px 20px;
    background: #c77d96;
    color: white;
    text-decoration: none;
    border: none;
    border-radius: 24px;
    font-weight: 600;
    cursor: pointer;
}

.admin-button:hover {
    background: #a85d77;
}

.admin-back-button {
    display: inline-block;
    padding: 10px 18px;
    border: 1px solid #e5c3cf;
    border-radius: 24px;
    color: #603d4b;
    text-decoration: none;
    margin-bottom: 20px;
}

.admin-table-wrapper {
    overflow-x: auto;
    background: white;
    border: 1px solid #f0dce3;
    border-radius: 16px;
}

.admin-table {
    width: 100%;
    border-collapse: collapse;
    min-width: 850px;
}

.admin-table th,
.admin-table td {
    padding: 15px;
    text-align: left;
    border-bottom: 1px solid #f5e7ec;
}

.admin-table th {
    background: #fae7ed;
    color: #603d4b;
    font-size: 14px;
}

.admin-table td {
    color: #6e5861;
    font-size: 14px;
}

.admin-table tr:last-child td {
    border-bottom: none;
}

.product-thumbnail {
    width: 60px;
    height: 60px;
    object-fit: cover;
    border-radius: 10px;
}

.empty-message {
    padding: 30px;
    text-align: center;
    color: #806b74;
}

.edit-btn {
    display: inline-block;
    padding: 8px 16px;
    background: #ad7181;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    font-size: 13px;
    font-weight: 600;
    transition: background 0.2s ease;
}

.edit-btn:hover {
    background: #925b6b;
}

.status-badge {
    display: inline-block;
    padding: 5px 10px;
    border-radius: 15px;
    background: #e8f4e8;
    color: #356b3b;
    font-size: 12px;
}

@media (max-width: 600px) {
    .admin-products-container {
        padding: 14px;
    }

    .admin-products-header h1 {
        font-size: 29px;
    }
}
</style>
</head>

<body>

<div class="admin-products-container">

    <a class="admin-back-button"
       href="${pageContext.request.contextPath}/admin">
        ← Back to Dashboard
    </a>

    <div class="admin-products-header">
        <div>
            <h1>Manage Products</h1>
            <p>View and manage products in your CHROMA store.</p>
        </div>

        <a class="admin-button"
           href="${pageContext.request.contextPath}/admin/products/add">
            + Add Product
        </a>
    </div>

    <div class="admin-table-wrapper">

        <table class="admin-table">

           <thead>
			    <tr>
			        <th>ID</th>
			        <th>Image</th>
			        <th>Product Name</th>
			        <th>Category</th>
			        <th>Price</th>
			        <th>Stock</th>
			        <th>Featured</th>
			        <th>Actions</th>
			    </tr>
			</thead>

            <tbody>

                <c:choose>

                    <c:when test="${empty products}">
                        <tr>
                            <td colspan="7" class="empty-message">
                                No products found.
                            </td>
                        </tr>
                    </c:when>

                    <c:otherwise>

                        <c:forEach var="product" items="${products}">
                            <tr>

                                <td>
                                    <img class="product-thumbnail"
                                         src="${pageContext.request.contextPath}/${product.imageUrl}"
                                         alt="${product.productName}">
                                </td>

                                <td>
                                    <c:out value="${product.productId}"/>
                                </td>

                                <td>
                                    <c:out value="${product.productName}"/>
                                </td>

                                <td>
                                    <c:out value="${product.categoryName}"/>
                                </td>

                                <td>
                                    ₹<c:out value="${product.price}"/>
                                </td>

                                <td>
                                    <c:out value="${product.stockQuantity}"/>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${product.featured}">
                                            <span class="status-badge">Yes</span>
                                        </c:when>
                                        <c:otherwise>
                                            No
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="action-buttons">

								    <a class="edit-btn"
								       href="${pageContext.request.contextPath}/admin/products/edit?id=${product.productId}">
								        Edit
								    </a>
								
								    <form action="${pageContext.request.contextPath}/admin/products/delete"
								          method="post"
								          onsubmit="return confirm('Are you sure you want to delete this product?');">
								
								        <input type="hidden"
								               name="productId"
								               value="${product.productId}">
								
								        <button type="submit" class="delete-btn">
								            Delete
								        </button>
								
								    </form>
								
								</td>

                            </tr>
                        </c:forEach>

                    </c:otherwise>

                </c:choose>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>