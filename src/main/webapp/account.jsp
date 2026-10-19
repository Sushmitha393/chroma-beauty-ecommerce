<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<c:if test="${empty sessionScope.loggedInUser}">
	<c:redirect url="/login" />
</c:if>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Account | CHROMA</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/style.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
	rel="stylesheet">
<style>
:root {
	--rose: #bd7188;
	--rose-dark: #98536a;
	--rose-soft: #f8e8ed;
	--cream: #fffaf8;
	--ink: #49383c;
	--muted: #8d777d;
	--line: #f0dfe4;
	--sage: #8a9b83;
	--white: #fff;
	--shadow: 0 18px 50px rgba(105, 61, 74, .08);
}

* {
	box-sizing: border-box
}

body {
	margin: 0;
	font-family: 'DM Sans', Arial, sans-serif;
	background: var(--cream);
	color: var(--ink)
}

a {
	color: inherit
}

.account-page {
	min-height: 100vh
}

.topline {
	padding: 9px 5%;
	text-align: center;
	background: #f4e2e7;
	color: #76515c;
	font-size: 11px;
	letter-spacing: 1.5px;
	text-transform: uppercase
}

.account-header {
	position: sticky;
	top: 0;
	z-index: 20;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 24px;
	padding: 20px 7%;
	background: rgba(255, 255, 255, .96);
	border-bottom: 1px solid var(--line);
	backdrop-filter: blur(12px)
}

.brand {
	font-size: 27px;
	font-weight: 700;
	letter-spacing: 5px;
	color: var(--rose-dark);
	text-decoration: none
}

.header-note {
	margin: 0;
	color: var(--muted);
	font-size: 13px;
	text-align: center
}

.header-actions {
	display: flex;
	align-items: center;
	gap: 12px
}

.pill {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	min-height: 42px;
	padding: 10px 17px;
	border: 1px solid var(--line);
	border-radius: 30px;
	color: var(--ink);
	text-decoration: none;
	font-size: 13px;
	font-weight: 600;
	transition: .2s
}

.pill:hover {
	border-color: var(--rose);
	color: var(--rose-dark);
	transform: translateY(-1px)
}

.pill.primary {
	background: var(--rose);
	border-color: var(--rose);
	color: white
}

.pill.primary:hover {
	background: var(--rose-dark)
}

.account-main {
	padding: 34px 7% 70px
}

.welcome-panel {
	position: relative;
	overflow: hidden;
	display: grid;
	grid-template-columns: minmax(0, 1.35fr) minmax(220px, .65fr);
	align-items: center;
	gap: 25px;
	min-height: 270px;
	padding: 42px 48px;
	border: 1px solid #f0d7df;
	border-radius: 24px;
	background: radial-gradient(circle at 85% 25%, rgba(255, 255, 255, .8),
		transparent 27%),
		linear-gradient(120deg, #f7e1e7 0%, #fff5f3 58%, #edf0e8 100%);
	box-shadow: var(--shadow)
}

.welcome-copy {
	position: relative;
	z-index: 1
}

.eyebrow {
	display: inline-flex;
	align-items: center;
	gap: 9px;
	margin: 0 0 15px;
	color: var(--rose-dark);
	font-size: 11px;
	font-weight: 700;
	letter-spacing: 2px;
	text-transform: uppercase
}

.eyebrow:before {
	content: "";
	width: 24px;
	height: 1px;
	background: currentColor
}

.welcome-panel h1 {
	margin: 0;
	max-width: 650px;
	font-family: 'Playfair Display', Georgia, serif;
	font-size: clamp(32px, 4vw, 48px);
	font-weight: 500;
	line-height: 1.15;
	color: #684750
}

.welcome-panel h1 span {
	color: var(--rose-dark)
}

.welcome-description {
	max-width: 520px;
	margin: 16px 0 24px;
	color: #806b72;
	font-size: 14px;
	line-height: 1.8
}

.welcome-buttons {
	display: flex;
	flex-wrap: wrap;
	gap: 11px
}

.welcome-art {
	position: relative;
	display: flex;
	align-items: center;
	justify-content: center;
	min-height: 175px
}

.art-circle {
	display: flex;
	align-items: center;
	justify-content: center;
	width: 175px;
	height: 175px;
	border: 1px solid rgba(189, 113, 136, .25);
	border-radius: 50%;
	background: rgba(255, 255, 255, .48);
	box-shadow: 0 15px 40px rgba(135, 78, 94, .08)
}

.art-inner {
	display: flex;
	align-items: center;
	justify-content: center;
	width: 130px;
	height: 130px;
	border-radius: 50%;
	background: linear-gradient(145deg, #f3d2dc, #fff9f6 65%, #dce4d5);
	font-size: 54px
}

.art-caption {
	position: absolute;
	right: 0;
	bottom: 5px;
	padding: 10px 14px;
	border: 1px solid rgba(240, 223, 228, .9);
	border-radius: 14px;
	background: rgba(255, 255, 255, .9);
	color: #76515c;
	font-family: 'Playfair Display', Georgia, serif;
	font-size: 14px;
	box-shadow: 0 8px 24px rgba(105, 61, 74, .08)
}

.section-heading {
	display: flex;
	justify-content: space-between;
	align-items: end;
	gap: 16px;
	margin: 42px 0 21px
}

.section-heading h2 {
	margin: 0;
	font-family: 'Playfair Display', Georgia, serif;
	font-size: 29px;
	font-weight: 500;
	color: #684750
}

.section-heading p {
	margin: 7px 0 0;
	color: var(--muted);
	font-size: 13px;
	line-height: 1.6
}

.section-kicker {
	color: var(--rose-dark);
	font-size: 10px;
	font-weight: 700;
	letter-spacing: 1.8px;
	text-transform: uppercase;
	white-space: nowrap
}

.account-grid {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 18px
}

.account-card {
	position: relative;
	display: flex;
	flex-direction: column;
	align-items: flex-start;
	min-height: 220px;
	padding: 25px;
	overflow: hidden;
	border: 1px solid var(--line);
	border-radius: 18px;
	background: var(--white);
	box-shadow: 0 7px 25px rgba(100, 50, 60, .035);
	transition: transform .22s, box-shadow .22s, border-color .22s
}

.account-card:hover {
	transform: translateY(-4px);
	border-color: #e5bdca;
	box-shadow: var(--shadow)
}

.card-top {
	display: flex;
	align-items: center;
	justify-content: space-between;
	width: 100%;
	margin-bottom: 21px
}

.card-icon {
	display: flex;
	align-items: center;
	justify-content: center;
	width: 48px;
	height: 48px;
	border-radius: 15px;
	background: #fbecf0;
	font-size: 23px
}

.card-number {
	color: #c4a6af;
	font-size: 11px;
	font-weight: 700;
	letter-spacing: 1px
}

.account-card h3 {
	margin: 0 0 9px;
	color: #684750;
	font-family: 'Playfair Display', Georgia, serif;
	font-size: 21px;
	font-weight: 500
}

.account-card p {
	margin: 0 0 20px;
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7
}

.card-link {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	margin-top: auto;
	color: var(--rose-dark);
	text-decoration: none;
	font-size: 12px;
	font-weight: 700
}

.card-link span {
	transition: transform .2s
}

.card-link:hover span {
	transform: translateX(4px)
}

.profile-layout {
	display: grid;
	grid-template-columns: minmax(0, .72fr) minmax(0, 1.28fr);
	gap: 20px;
	margin-top: 22px
}

.profile-intro, .profile-details {
	border: 1px solid var(--line);
	border-radius: 20px;
	background: white;
	box-shadow: 0 7px 25px rgba(100, 50, 60, .035)
}

.profile-intro {
	display: flex;
	flex-direction: column;
	align-items: flex-start;
	justify-content: center;
	padding: 30px;
	background: linear-gradient(145deg, #f8e7ec, #fffaf8 72%)
}

.profile-avatar {
	display: flex;
	align-items: center;
	justify-content: center;
	width: 62px;
	height: 62px;
	margin-bottom: 18px;
	border: 1px solid #ebcbd5;
	border-radius: 50%;
	background: white;
	color: var(--rose-dark);
	font-family: 'Playfair Display', Georgia, serif;
	font-size: 25px
}

.profile-intro h3 {
	margin: 0 0 7px;
	font-family: 'Playfair Display', Georgia, serif;
	font-size: 23px;
	font-weight: 500;
	overflow-wrap: anywhere
}

.profile-intro p {
	margin: 0;
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7;
	overflow-wrap: anywhere
}

.profile-details {
	padding: 29px 32px
}

.profile-details h3 {
	margin: 0 0 20px;
	font-family: 'Playfair Display', Georgia, serif;
	font-size: 24px;
	font-weight: 500;
	color: #684750
}

.profile-row {
	display: grid;
	grid-template-columns: 130px minmax(0, 1fr);
	gap: 12px;
	padding: 15px 0;
	border-bottom: 1px solid #f5e9ec;
	font-size: 13px
}

.profile-row:last-child {
	border-bottom: 0
}

.profile-label {
	color: var(--muted)
}

.profile-value {
	color: var(--ink);
	font-weight: 600;
	overflow-wrap: anywhere
}

.account-footer {
	padding: 26px 7%;
	border-top: 1px solid var(--line);
	background: white;
	text-align: center
}

.footer-brand {
	margin-bottom: 7px;
	color: var(--rose-dark);
	font-size: 15px;
	font-weight: 700;
	letter-spacing: 3px
}

.account-footer p {
	margin: 0;
	color: var(--muted);
	font-size: 11px;
	letter-spacing: .3px
}

@media ( max-width :1000px) {
	.account-grid {
		grid-template-columns: repeat(2, minmax(0, 1fr))
	}
	.welcome-panel {
		padding: 34px
	}
	.header-note {
		display: none
	}
}

@media ( max-width :700px) {
	.account-header {
		padding: 16px 5%
	}
	.brand {
		font-size: 22px;
		letter-spacing: 3px
	}
	.header-actions {
		gap: 7px
	}
	.pill {
		padding: 9px 12px;
		font-size: 12px
	}
	.account-main {
		padding: 22px 5% 48px
	}
	.welcome-panel {
		grid-template-columns: 1fr;
		padding: 30px 25px
	}
	.welcome-art {
		display: none
	}
	.profile-layout {
		grid-template-columns: 1fr
	}
	.section-heading h2 {
		font-size: 25px
	}
}

@media ( max-width :480px) {
	.topline {
		font-size: 9px;
		letter-spacing: 1px
	}
	.account-grid {
		grid-template-columns: 1fr
	}
	.account-card {
		min-height: 190px
	}
	.header-link.primary {
		display: none
	}
	.welcome-panel h1 {
		font-size: 32px
	}
	.section-heading {
		align-items: flex-start;
		flex-direction: column
	}
	.profile-details {
		padding: 24px 20px
	}
	.profile-row {
		grid-template-columns: 95px minmax(0, 1fr)
	}
}
</style>
</head>
<body>
	<div class="account-page">
		<div class="topline">A little beauty, a little self-care — just
			for you</div>
		<header class="account-header">
			<a class="brand" href="${pageContext.request.contextPath}/home">CHROMA</a>
			<p class="header-note">BEAUTY IN EVERY SHADE</p>
			<nav class="header-actions" aria-label="Account navigation">
				<a class="pill" href="${pageContext.request.contextPath}/home">Home</a>
				<a class="pill primary header-link"
					href="${pageContext.request.contextPath}/products">Shop now</a> <a
					class="pill" href="${pageContext.request.contextPath}/logout">Logout
					↗</a>
			</nav>
		</header>

		<main class="account-main">
			<section class="welcome-panel">
				<div class="welcome-copy">
					<p class="eyebrow">Your CHROMA space</p>
					<h1>
						A little moment<br>that's all <span>yours.</span>
					</h1>
					<p class="welcome-description">
						Welcome back, <strong><c:out
								value="${sessionScope.loggedInUser.fullName}" /></strong>. Your beauty
						favourites, saved finds and everyday essentials are all in one
						place.
					</p>
					<div class="welcome-buttons">
						<a class="pill primary"
							href="${pageContext.request.contextPath}/products">Explore
							the collection →</a> <a class="pill" href="#profile">My profile</a>
					</div>
				</div>
				<div class="welcome-art" aria-hidden="true">
					<div class="art-circle">
						<div class="art-inner">🌸</div>
					</div>
					<div class="art-caption">Made for your everyday glow</div>
				</div>
			</section>

			<section aria-labelledby="account-tools-title">
				<div class="section-heading">
					<div>
						<h2 id="account-tools-title">Your account, your way</h2>
						<p>Everything you need for a lovely little beauty routine.</p>
					</div>
					<span class="section-kicker">Your personal space</span>
				</div>
				<div class="account-grid">
					<article class="account-card">
						<div class="card-top">
							<div class="card-icon">👤</div>
							<span class="card-number">01</span>
						</div>
						<h3>My Profile</h3>
						<p>Your registered details, all together in one place.</p>
						<a class="card-link" href="#profile">View profile <span>→</span></a>
					</article>
					<article class="account-card">
						<div class="card-top">
							<div class="card-icon">🛍️</div>
							<span class="card-number">02</span>
						</div>
						<h3>Shop Products</h3>
						<p>Explore skincare, makeup, haircare, fragrance and more.</p>
						<a class="card-link"
							href="${pageContext.request.contextPath}/products">Explore
							products <span>→</span>
						</a>
					</article>
					<article class="account-card">
						<div class="card-top">
							<div class="card-icon">🛒</div>
							<span class="card-number">03</span>
						</div>
						<h3>My Cart</h3>
						<p>Pick up where you left off and review your selected
							essentials.</p>
						<a class="card-link"
							href="${pageContext.request.contextPath}/cart">View cart <span>→</span></a>
					</article>
					<article class="account-card">
						<div class="card-top">
							<div class="card-icon">♡</div>
							<span class="card-number">04</span>
						</div>
						<h3>My Wishlist</h3>
						<p>Keep the products you love close for another day.</p>
						<a class="card-link"
							href="${pageContext.request.contextPath}/wishlist">View
							wishlist <span>→</span>
						</a>
					</article>
					<article class="account-card">
						<div class="card-top">
							<div class="card-icon">🌿</div>
							<span class="card-number">05</span>
						</div>
						<h3>Beauty Collection</h3>
						<p>Discover something new to make your daily ritual feel
							special.</p>
						<a class="card-link"
							href="${pageContext.request.contextPath}/products">Discover
							more <span>→</span>
						</a>
					</article>
					<article class="account-card">
						<div class="card-top">
							<div class="card-icon">⌂</div>
							<span class="card-number">06</span>
						</div>
						<h3>CHROMA Homepage</h3>
						<p>Return to the store for featured finds and beauty
							inspiration.</p>
						<a class="card-link"
							href="${pageContext.request.contextPath}/home">Visit homepage
							<span>→</span>
						</a>
					</article>
				</div>
			</section>

			<section id="profile" aria-labelledby="profile-section-title">
				<div class="section-heading">
					<div>
						<h2 id="profile-section-title">Your profile</h2>
						<p>Your account details, just as you registered them.</p>
					</div>
					<span class="section-kicker">Account information</span>
				</div>
				<div class="profile-layout">
					<div class="profile-intro">
						<div class="profile-avatar" aria-hidden="true">✿</div>
						<h3>
							<c:out value="${sessionScope.loggedInUser.fullName}" />
						</h3>
						<p>
							A CHROMA member<br>Beauty in every shade, every day.
						</p>
					</div>
					<div class="profile-details">
						<h3>Personal details</h3>
						<div class="profile-row">
							<span class="profile-label">Full name</span><span
								class="profile-value"><c:out
									value="${sessionScope.loggedInUser.fullName}" /></span>
						</div>
						<div class="profile-row">
							<span class="profile-label">Email address</span><span
								class="profile-value"><c:out
									value="${sessionScope.loggedInUser.email}" /></span>
						</div>
						<div class="profile-row">
							<span class="profile-label">Phone number</span><span
								class="profile-value"><c:choose>
									<c:when test="${not empty sessionScope.loggedInUser.phone}">
										<c:out value="${sessionScope.loggedInUser.phone}" />
									</c:when>
									<c:otherwise>Not provided</c:otherwise>
								</c:choose></span>
						</div>
					</div>
				</div>
			</section>
		</main>
		<footer class="account-footer">
			<div class="footer-brand">CHROMA</div>
			<p>Beauty in Every Shade · © 2026 CHROMA. Made with care.</p>
		</footer>
	</div>
</body>
</html>
