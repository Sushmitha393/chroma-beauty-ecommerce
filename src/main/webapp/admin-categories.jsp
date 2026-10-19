<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Categories | CHROMA</title>

<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: Arial, sans-serif;
    background: #fff7f8;
    color: #493b3e;
}

header {
    background: #f3dce2;
    padding: 22px 6%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

header h1 {
    color: #8b5265;
    font-family: Georgia, serif;
}

header a {
    color: #8b5265;
    text-decoration: none;
    font-weight: bold;
}

.container {
    width: 90%;
    max-width: 1100px;
    margin: 40px auto;
}

.page-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 25px;
}

.page-heading h2 {
    color: #8b5265;
}

.btn {
    display: inline-block;
    border: none;
    border-radius: 7px;
    padding: 11px 18px;
    text-decoration: none;
    font-size: 14px;
    cursor: pointer;
}

.add-btn {
    background: #9b6276;
    color: white;
}

.back-btn {
    background: #ead7dd;
    color: #684653;
}

.table-wrapper {
    overflow-x: auto;
    background: white;
    border-radius: 12px;
    box-shadow: 0 4px 18px rgba(100, 50, 65, 0.08);
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 650px;
}

th, td {
    padding: 17px 20px;
    text-align: left;
    border-bottom: 1px solid #f1e4e8;
}

th {
    background: #f3dce2;
    color: #704758;
}

tr:hover {
    background: #fffafb;
}

.empty-message {
    padding: 30px;
    text-align: center;
    color: #8b5265;
}

footer {
    text-align: center;
    padding: 25px;
    color: #927d83;
}

.delete-btn {
    background: #f8e1e3;
    color: #a8324a;
    border: 1px solid #efc2ca;
}

.delete-btn:hover {
    background: #f1cbd1;
}
</style>
</head>

<body>

<header>
    <h1>CHROMA</h1>

    <a href="${pageContext.request.contextPath}/admin">
        ← Back to Admin Dashboard
    </a>
</header>

<main class="container">
		<c:if test="${param.deleted == 'true'}">
		    <div style="background:#e8f5e9;color:#276738;padding:12px;
		                border-radius:7px;margin-bottom:20px;">
		        Category deleted successfully.
		    </div>
		</c:if>
		
		<c:if test="${param.deleteError == 'true'}">
		    <div style="background:#fff0f0;color:#b42318;padding:12px;
		                border-radius:7px;margin-bottom:20px;">
		        Could not delete this category. It may still contain products.
		        Check the database constraints or server console.
		    </div>
		</c:if>

    <div class="page-heading">
        <h2>Manage Categories</h2>

        <a class="btn add-btn"
           href="${pageContext.request.contextPath}/admin/categories/add">
            + Add Category
        </a>
    </div>

    <div class="table-wrapper">

        <table>
            <thead>
                <tr>
                    <th>Category ID</th>
                    <th>Category Name</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>

                <c:forEach var="category" items="${categories}">
                    <tr>
                        <td>${category.categoryId}</td>
                        <td>${category.categoryName}</td>
                        <td>
                            <c:choose>
                                <c:when test="${not empty category.description}">
                                    <c:out value="${category.description}"/>
                                </c:when>
                                <c:otherwise>
                                    No description
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
						    <a class="btn back-btn"
						       href="${pageContext.request.contextPath}/admin/categories/edit?id=${category.categoryId}">
						        Edit
						    </a>
						
						    <form action="${pageContext.request.contextPath}/admin/categories/delete"
						          method="post"
						          style="display:inline;"
						          onsubmit="return confirm('Are you sure you want to delete this category?');">
						
						        <input type="hidden"
						               name="categoryId"
						               value="${category.categoryId}">
						
						        <button type="submit"
						                class="btn delete-btn">
						            Delete
						        </button>
						
						    </form>
						</td>
                    </tr>
                </c:forEach>

                <c:if test="${empty categories}">
                    <tr>
                        <td colspan="4" class="empty-message">
                            No categories found.
                        </td>
                    </tr>
                </c:if>

            </tbody>
        </table>

    </div>

</main>

<footer>
    CHROMA — Beauty in Every Shade
</footer>

</body>
</html>