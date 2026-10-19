<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Details | CHROMA</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link
	href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
	rel="stylesheet">
<style>
:root {
	--pink: #c66f86;
	--dark: #a94f69;
	--light: #f9e8ed;
	--ink: #35282d;
	--muted: #81747a;
	--line: #f0e3e6
}

* {
	box-sizing: border-box
}

body {
	margin: 0;
	background: #fff8f8;
	color: var(--ink);
	font-family: 'DM Sans', sans-serif
}

.topbar {
	background: #fff;
	border-bottom: 1px solid var(--line);
	padding: 18px 5%;
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 16px
}

.brand {
	color: var(--dark);
	text-decoration: none;
	font-family: 'Playfair Display', serif;
	font-size: 28px;
	letter-spacing: 3px;
	font-weight: 700
}

.top-link {
	color: var(--dark);
	text-decoration: none;
	font-weight: 700;
	font-size: 14px
}

.page {
	max-width: 1120px;
	margin: 42px auto;
	padding: 0 22px 50px
}

.eyebrow {
	color: var(--dark);
	font-size: 12px;
	letter-spacing: 2px;
	text-transform: uppercase;
	font-weight: 700;
	margin-bottom: 8px
}

h1 {
	font-family: 'Playfair Display', serif;
	font-size: clamp(32px, 5vw, 44px);
	font-weight: 600;
	margin: 0 0 8px
}

.intro {
	color: var(--muted);
	margin: 0 0 28px;
	line-height: 1.6
}

.notice {
	padding: 13px 16px;
	border-radius: 12px;
	margin: 0 0 20px;
	background: #edf6ef;
	color: #315d40;
	border: 1px solid #d6e8da
}

.card {
	background: #fff;
	border: 1px solid var(--line);
	border-radius: 18px;
	padding: 24px;
	margin-bottom: 22px;
	box-shadow: 0 8px 28px rgba(105, 61, 75, .045)
}

.section-title {
	font-family: 'Playfair Display', serif;
	font-size: 23px;
	margin: 0 0 18px
}

.details-grid {
	display: grid;
	grid-template-columns: repeat(2, minmax(0, 1fr));
	gap: 18px 28px
}

.detail-label {
	color: var(--muted);
	text-transform: uppercase;
	letter-spacing: 1px;
	font-size: 11px;
	font-weight: 700;
	margin-bottom: 6px
}

.detail-value {
	overflow-wrap: anywhere;
	line-height: 1.5
}

.status {
	display: inline-block;
	background: var(--light);
	color: var(--dark);
	border-radius: 30px;
	padding: 6px 12px;
	font-size: 12px;
	font-weight: 700
}

.table-wrap {
	overflow-x: auto
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 570px
}

th {
	text-align: left;
	background: #fff6f8;
	color: #7c5663;
	padding: 13px 12px;
	font-size: 11px;
	letter-spacing: 1px;
	text-transform: uppercase
}

td {
	padding: 16px 12px;
	border-bottom: 1px solid var(--line);
	font-size: 14px
}

.number {
	text-align: right;
	white-space: nowrap
}

.total-row td {
	border-bottom: 0;
	font-weight: 700;
	font-size: 16px
}

.total-label {
	text-align: right
}

.actions {
	display: flex;
	flex-wrap: wrap;
	gap: 12px;
	margin-top: 22px
}

.btn {
	display: inline-block;
	border: 0;
	border-radius: 30px;
	padding: 12px 19px;
	font: inherit;
	font-size: 13px;
	font-weight: 700;
	text-decoration: none;
	cursor: pointer
}

.btn-primary {
	background: var(--pink);
	color: #fff
}

.btn-primary:hover {
	background: var(--dark)
}

.btn-secondary {
	background: #fff;
	color: var(--dark);
	border: 1px solid #e8c8d1
}

select {
	border: 1px solid #e4ccd3;
	border-radius: 10px;
	padding: 11px 12px;
	background: #fff;
	font: inherit;
	color: var(--ink);
	min-width: 170px
}

.status-form {
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	gap: 12px
}

.empty {
	color: var(--muted);
	padding: 20px 0
}

footer {
	text-align: center;
	padding: 22px;
	color: var(--muted);
	font-size: 12px
}

@media ( max-width :650px) {
	.topbar {
		padding: 15px 20px
	}
	.brand {
		font-size: 23px
	}
	.page {
		margin-top: 28px;
		padding: 0 14px 35px
	}
	.card {
		padding: 18px
	}
	.details-grid {
		grid-template-columns: 1fr;
		gap: 15px
	}
}
</style>
</head>
<body>
	<header class="topbar">
		<a class="brand" href="${pageContext.request.contextPath}/">CHROMA</a>
		<a class="top-link"
			href="${pageContext.request.contextPath}/admin/orders">← Back to
			All Orders</a>
	</header>
	<main class="page">
		<div class="eyebrow">Admin dashboard / Order management</div>
		<h1>Order Details</h1>
		<p class="intro">Review the customer's information, purchased
			products, and delivery status.</p>
		<c:if test="${param.updated == '1'}">
			<div class="notice">Order status updated successfully.</div>
		</c:if>
		<c:if test="${empty order}">
			<section class="card">
				<h2 class="section-title">Order not available</h2>
				<p class="empty">No order details were provided to this page.
					Return to the orders list and select an order again.</p>
				<a class="btn btn-primary"
					href="${pageContext.request.contextPath}/admin/orders">Back to
					Orders</a>
			</section>
		</c:if>
		<c:if test="${not empty order}">
			<section class="card">
				<h2 class="section-title">Order #${order.orderId}</h2>
				<div class="details-grid">
					<div>
						<div class="detail-label">Customer</div>
						<div class="detail-value">
							<c:out value="${order.fullName}" />
						</div>
					</div>
					<div>
						<div class="detail-label">Email</div>
						<div class="detail-value">
							<c:out value="${order.email}" />
						</div>
					</div>
					<div>
						<div class="detail-label">Phone</div>
						<div class="detail-value">
							<c:out value="${order.phone}" />
						</div>
					</div>
					<div>
						<div class="detail-label">Order date</div>
						<div class="detail-value">
							<c:out value="${order.orderDate}" />
						</div>
					</div>
					<div>
						<div class="detail-label">Delivery address</div>
						<div class="detail-value">
							<c:out value="${order.address}" />
							<br>
							<c:out value="${order.city}" />
							,
							<c:out value="${order.state}" />
							<c:out value="${order.pincode}" />
						</div>
					</div>
					<div>
						<div class="detail-label">Payment method</div>
						<div class="detail-value">
							<c:out value="${order.paymentMethod}" />
						</div>
					</div>
					<div>
						<div class="detail-label">Current status</div>
						<div class="detail-value">
							<span class="status"><c:out value="${order.orderStatus}" /></span>
						</div>
					</div>
				</div>
			</section>
			<section class="card">
				<h2 class="section-title">Products purchased</h2>
				<c:choose>
					<c:when test="${not empty order.orderItems}">
						<div class="table-wrap">
							<table>
								<thead>
									<tr>
										<th>Product</th>
										<th class="number">Unit price</th>
										<th class="number">Quantity</th>
										<th class="number">Subtotal</th>
									</tr>
								</thead>
								<tbody>
									<c:forEach var="item" items="${order.orderItems}">
										<tr>
											<td><c:out value="${item.productName}" /></td>
											<td class="number">₹<c:out value="${item.price}" /></td>
											<td class="number"><c:out value="${item.quantity}" /></td>
											<td class="number">₹<c:out value="${item.subtotal}" /></td>
										</tr>
									</c:forEach>
									<tr class="total-row">
										<td colspan="3" class="total-label">Order total</td>
										<td class="number">₹<c:out value="${order.totalAmount}" /></td>
									</tr>
								</tbody>
							</table>
						</div>
					</c:when>
					<c:otherwise>
						<p class="empty">No product items were found for this order.</p>
					</c:otherwise>
				</c:choose>
			</section>
			<section class="card">
				<h2 class="section-title">Update order status</h2>
				<form class="status-form" method="post"
					action="${pageContext.request.contextPath}/admin/update-order-status">
					<input type="hidden" name="orderId" value="${order.orderId}">
					<label for="status">New status</label> <select name="status"
						id="status" required>
						<option value="PLACED"
							${order.orderStatus == 'PLACED' ? 'selected' : ''}>Placed</option>
						<option value="CONFIRMED"
							${order.orderStatus == 'CONFIRMED' ? 'selected' : ''}>Confirmed</option>
						<option value="SHIPPED"
							${order.orderStatus == 'SHIPPED' ? 'selected' : ''}>Shipped</option>
						<option value="DELIVERED"
							${order.orderStatus == 'DELIVERED' ? 'selected' : ''}>Delivered</option>
						<option value="CANCELLED"
							${order.orderStatus == 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
					</select>
					<button class="btn btn-primary" type="submit">Save Status</button>
				</form>
				<div class="actions">
					<a class="btn btn-secondary"
						href="${pageContext.request.contextPath}/admin/orders">Back to
						Orders</a>
				</div>
			</section>
		</c:if>
	</main>
	<footer>CHROMA · Beauty in Every Shade</footer>
</body>
</html>
