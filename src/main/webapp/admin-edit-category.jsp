
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Edit Category | CHROMA</title>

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
    max-width: 650px;
    margin: 45px auto;
}

.card {
    background: white;
    padding: 35px;
    border-radius: 14px;
    box-shadow: 0 5px 22px rgba(100, 50, 65, 0.09);
}

h2 {
    color: #8b5265;
    margin-bottom: 12px;
}

.subtitle {
    color: #927d83;
    margin-bottom: 28px;
    line-height: 1.6;
}

.form-group {
    margin-bottom: 22px;
}

label {
    display: block;
    font-weight: bold;
    margin-bottom: 9px;
    color: #684653;
}

input, textarea {
    width: 100%;
    padding: 13px;
    border: 1px solid #e5cbd4;
    border-radius: 7px;
    font-size: 15px;
    font-family: inherit;
    outline: none;
}

input:focus, textarea:focus {
    border-color: #a96d83;
    box-shadow: 0 0 0 3px rgba(169, 109, 131, 0.12);
}

textarea {
    min-height: 120px;
    resize: vertical;
}

.error {
    background: #fff0f0;
    color: #b42318;
    padding: 12px;
    border-radius: 7px;
    margin-bottom: 20px;
}

.actions {
    display: flex;
    gap: 12px;
    flex-wrap: wrap;
    margin-top: 28px;
}

.btn {
    display: inline-block;
    border: none;
    border-radius: 7px;
    padding: 13px 20px;
    text-decoration: none;
    font-size: 14px;
    cursor: pointer;
}

.save-btn {
    background: #9b6276;
    color: white;
}

.cancel-btn {
    background: #ead7dd;
    color: #684653;
}

.save-btn:hover {
    background: #825064;
}

footer {
    text-align: center;
    padding: 25px;
    color: #927d83;
}
</style>
</head>

<body>

<header>
    <h1>CHROMA</h1>

    <a href="${pageContext.request.contextPath}/admin/categories">
        ← Back to Categories
    </a>
</header>

<main class="container">
    <div class="card">

        <h2>Edit Category</h2>

        <p class="subtitle">
            Update the category details for your beauty and self-care store.
        </p>

        <c:if test="${not empty error}">
            <div class="error">
                <c:out value="${error}"/>
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty category}">

                <form action="${pageContext.request.contextPath}/admin/categories/edit"
                      method="post">

                    <input type="hidden"
                           name="categoryId"
                           value="${category.categoryId}">

                    <div class="form-group">
                        <label for="categoryName">Category Name *</label>

                        <input type="text"
                               id="categoryName"
                               name="categoryName"
                               value="<c:out value='${category.categoryName}'/>"
                               maxlength="100"
                               required>
                    </div>

                    <div class="form-group">
                        <label for="description">Description</label>

                        <textarea id="description"
                                  name="description"><c:out value="${category.description}"/></textarea>
                    </div>

                    <div class="actions">
                        <button type="submit" class="btn save-btn">
                            Update Category
                        </button>

                        <a href="${pageContext.request.contextPath}/admin/categories"
                           class="btn cancel-btn">
                            Cancel
                        </a>
                    </div>

                </form>

            </c:when>

            <c:otherwise>
                <p>Category details could not be loaded.</p>

                <a href="${pageContext.request.contextPath}/admin/categories">
                    Return to Categories
                </a>
            </c:otherwise>
        </c:choose>

    </div>
</main>

<footer>
    CHROMA — Beauty in Every Shade
</footer>

</body>
</html>