<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>CHROMA — Beauty in Every Shade</title>
<meta name="description"
	content="Discover skincare, makeup, haircare, fragrance and beauty tools at CHROMA.">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap"
	rel="stylesheet">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">
<style>
:root {
	--ink: #35282d;
	--muted: #827078;
	--rose: #b75d78;
	--rose-dark: #93445e;
	--blush: #f8e8eb;
	--cream: #fffaf7;
	--line: #eee2e4;
	--sage: #e9eee5;
	--shadow: 0 14px 38px rgba(73, 42, 54, .09)
}

* {
	box-sizing: border-box
}

html {
	scroll-behavior: smooth;
	scroll-padding-top: 95px
}

body {
	margin: 0;
	color: var(--ink);
	background: #fffdfb;
	font-family: "DM Sans", sans-serif
}

img {
	display: block;
	max-width: 100%
}

a {
	color: inherit
}

button, input {
	font: inherit
}

.announcement {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 10px;
	flex-wrap: wrap;
	padding: 10px 16px;
	color: #fffaf8;
	background: #76515d;
	text-align: center;
	font-size: .76rem;
	letter-spacing: .025em
}

.announcement b {
	color: #ffe6ec
}

.topbar {
	position: sticky;
	top: 0;
	z-index: 50;
	display: flex;
	align-items: center;
	gap: 22px;
	padding: 14px clamp(16px, 4vw, 58px);
	background: rgba(255, 253, 251, .96);
	border-bottom: 1px solid var(--line);
	backdrop-filter: blur(14px)
}

.brand {
	display: inline-flex;
	align-items: center;
	gap: 10px;
	flex-shrink: 0;
	text-decoration: none
}

.brand-mark {
	display: grid;
	place-items: center;
	width: 42px;
	height: 42px;
	border-radius: 50%;
	color: var(--rose-dark);
	background: var(--blush);
	font-size: 1.45rem
}

.brand-text {
	display: flex;
	flex-direction: column;
	font-weight: 700;
	font-size: 1.2rem;
	letter-spacing: .16em;
	line-height: 1.15
}

.brand-text small {
	margin-top: 4px;
	color: var(--muted);
	font-size: .61rem;
	font-weight: 500;
	letter-spacing: .02em
}

.menu-toggle {
	display: none;
	margin-left: auto;
	padding: 8px;
	border: 0;
	background: transparent;
	cursor: pointer
}

.menu-toggle span {
	display: block;
	width: 23px;
	height: 2px;
	margin: 5px;
	background: var(--ink)
}

.main-nav {
	display: flex;
	align-items: center;
	gap: clamp(10px, 1.5vw, 22px);
	margin-left: auto
}

.nav-link {
	padding: 8px 0;
	color: #68575e;
	font-size: .84rem;
	text-decoration: none;
	white-space: nowrap
}

.nav-link:hover, .nav-link.active {
	color: var(--rose-dark)
}

.nav-link.active {
	font-weight: 700
}

.search-box {
	display: flex;
	align-items: center;
	gap: 8px;
	min-width: 170px;
	max-width: 240px;
	padding: 10px 13px;
	border: 1px solid var(--line);
	border-radius: 999px;
	background: #fff
}

.search-box span {
	color: var(--rose);
	font-size: 1.2rem
}

.search-box input {
	width: 100%;
	min-width: 0;
	border: 0;
	outline: 0;
	background: transparent;
	font-size: .76rem
}

.header-actions {
	display: flex;
	gap: 8px
}

.header-icon {
	position: relative;
	display: grid;
	place-items: center;
	width: 39px;
	height: 39px;
	border: 1px solid var(--line);
	border-radius: 50%;
	color: #5c414c;
	background: white;
	font-size: 1.15rem;
	text-decoration: none;
	transition: .2s
}

.header-icon:hover {
	transform: translateY(-2px);
	background: var(--blush)
}

.main-content {
	width: min(1450px, 100%);
	margin: auto;
	padding: 25px clamp(15px, 4vw, 55px) 0
}

.hero {
	position: relative;
	overflow: hidden;
	aspect-ratio: 3.1/1;
	min-height: 230px;
	max-height: 440px;
	border-radius: 22px;
	background: linear-gradient(120deg, #f5d7d8, #e9d9cf 55%, #e9e8dc);
	box-shadow: var(--shadow)
}

.hero img {
	width: 100%;
	height: 100%;
	position: absolute;
	inset: 0;
	object-fit: cover;
	object-position: center;
	transition: opacity .3s
}

.hero-arrow {
	position: absolute;
	top: 50%;
	z-index: 2;
	display: grid;
	place-items: center;
	width: 42px;
	height: 42px;
	transform: translateY(-50%);
	border: 1px solid #ffffffb3;
	border-radius: 50%;
	color: var(--rose-dark);
	background: #ffffffe8;
	font-size: 1.7rem;
	cursor: pointer
}

.hero-prev {
	left: 16px
}

.hero-next {
	right: 16px
}

.hero-dots {
	position: absolute;
	right: 22px;
	bottom: 17px;
	z-index: 2;
	display: flex;
	gap: 8px
}

.hero-dots button {
	width: 9px;
	height: 9px;
	padding: 0;
	border: 0;
	border-radius: 50%;
	background: #ffffff9e;
	cursor: pointer
}

.hero-dots button.selected {
	transform: scale(1.2);
	background: #fff
}

.trust-strip {
	display: grid;
	grid-template-columns: repeat(4, minmax(0, 1fr));
	gap: 12px;
	margin: 18px 0 52px
}

.trust-item {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 9px;
	padding: 14px 10px;
	border: 1px solid #f1e7e7;
	border-radius: 13px;
	color: #705d64;
	background: #fff;
	text-align: center;
	font-size: .78rem
}

.trust-item span {
	color: var(--rose);
	font-size: 1.15rem
}

.section {
	margin: 0 0 60px
}

.section-heading {
	display: flex;
	justify-content: space-between;
	align-items: end;
	gap: 18px;
	margin-bottom: 21px
}

.eyebrow {
	display: inline-block;
	margin-bottom: 9px;
	color: var(--rose-dark);
	font-size: .69rem;
	font-weight: 700;
	letter-spacing: .15em
}

.section-heading h2, .routine-copy h2 {
	margin: 0;
	font-family: "Playfair Display", serif;
	font-size: clamp(1.75rem, 3vw, 2.4rem);
	font-weight: 500;
	line-height: 1.15
}

.section-heading p {
	margin: 8px 0 0;
	color: var(--muted);
	font-size: .88rem
}

.view-link {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	color: var(--rose-dark);
	font-size: .83rem;
	font-weight: 700;
	text-decoration: none;
	white-space: nowrap
}

.view-link:hover {
	gap: 12px
}

.category-grid {
	display: grid;
	grid-template-columns: repeat(5, minmax(0, 1fr));
	gap: 16px
}

.category-card {
	display: block;
	overflow: hidden;
	padding: 9px 9px 16px;
	border: 1px solid #f0e5e5;
	border-radius: 16px;
	background: white;
	text-align: center;
	text-decoration: none;
	transition: transform .25s, box-shadow .25s
}

.category-card:hover {
	transform: translateY(-5px);
	box-shadow: var(--shadow)
}

.category-image {
	overflow: hidden;
	aspect-ratio: 1;
	border-radius: 11px;
	background: var(--blush)
}

.category-image img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: transform .4s
}

.category-card:hover .category-image img {
	transform: scale(1.05)
}

.category-card h3 {
	margin: 13px 0 4px;
	font-size: .92rem;
	font-weight: 700
}

.category-card p {
	margin: 0;
	color: var(--muted);
	font-size: .74rem
}

.featured-layout {
	display: grid;
	grid-template-columns: minmax(0, 1fr) 255px;
	gap: 24px;
	align-items: start
}

.product-grid {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 16px
}

.product-card {
	position: relative;
	min-width: 0;
	overflow: hidden;
	border: 1px solid #efe4e5;
	border-radius: 16px;
	background: white;
	transition: transform .25s, box-shadow .25s
}

.product-card:hover {
	transform: translateY(-4px);
	box-shadow: var(--shadow)
}

.product-photo {
	position: relative;
	display: block;
	overflow: hidden;
	aspect-ratio: 1/1.02;
	background: #f8f0ee
}

.product-photo img {
	width: 100%;
	height: 100%;
	object-fit: contain;
	padding: 8px;
	transition: transform .4s
}

.product-card:hover .product-photo img {
	transform: scale(1.035)
}

.product-tag {
	position: absolute;
	top: 11px;
	left: 11px;
	padding: 6px 9px;
	border-radius: 99px;
	color: #4b654c;
	background: #edf3e9;
	font-size: .62rem;
	font-weight: 700
}

.wishlist-form {
	position: absolute;
	top: 10px;
	right: 10px;
	z-index: 3
}

.wishlist-btn {
	display: grid;
	place-items: center;
	width: 35px;
	height: 35px;
	border: 1px solid #ffffffdb;
	border-radius: 50%;
	color: var(--rose-dark);
	background: #fffffff2;
	font-size: 1.25rem;
	cursor: pointer
}

.wishlist-btn:hover {
	color: white;
	background: var(--rose)
}

.product-info {
	padding: 14px
}

.product-category {
	color: var(--muted);
	font-size: .67rem;
	letter-spacing: .06em;
	text-transform: uppercase
}

.product-info h3 {
	min-height: 2.55em;
	margin: 7px 0 9px;
	font-size: .9rem;
	font-weight: 600;
	line-height: 1.3
}

.product-price {
	margin-bottom: 12px;
	font-size: .98rem
}

.add-cart {
	width: 100%;
	padding: 10px;
	border: 1px solid var(--rose);
	border-radius: 9px;
	color: var(--rose-dark);
	background: #fff8fa;
	font-size: .78rem;
	font-weight: 700;
	cursor: pointer;
	transition: .2s
}

.add-cart:hover {
	color: #fff;
	background: var(--rose)
}

.no-products {
	grid-column: 1/-1;
	padding: 32px;
	border: 1px dashed #e5cbd2;
	border-radius: 15px;
	color: var(--muted);
	background: #fff9fa;
	text-align: center
}

.promo-card {
	position: relative;
	min-height: 410px;
	overflow: hidden;
	border-radius: 19px;
	background: #e9e7db
}

.promo-card>img {
	position: absolute;
	inset: 0;
	width: 100%;
	height: 100%;
	object-fit: cover
}

.promo-card:after {
	position: absolute;
	inset: 0;
	content: "";
	background: linear-gradient(180deg, #231e1905 10%, #231e19b3 100%)
}

.promo-copy {
	position: absolute;
	right: 21px;
	bottom: 23px;
	left: 21px;
	z-index: 1;
	color: white
}

.promo-copy .eyebrow {
	color: #ffe2e8
}

.promo-copy h2 {
	margin: 0 0 11px;
	font-family: "Playfair Display", serif;
	font-size: 2.15rem;
	font-weight: 500;
	line-height: 1.08
}

.promo-copy p {
	margin: 0 0 17px;
	color: #ffffffeb;
	font-size: .81rem;
	line-height: 1.6
}

.button {
	display: inline-flex;
	justify-content: center;
	align-items: center;
	gap: 8px;
	padding: 12px 17px;
	border: 0;
	border-radius: 9px;
	color: white;
	background: var(--rose-dark);
	font-size: .81rem;
	font-weight: 700;
	text-decoration: none;
	transition: transform .2s, background .2s
}

.button:hover {
	transform: translateY(-2px);
	background: #74354b
}

.button-light {
	color: var(--rose-dark);
	background: white
}

.routine-banner {
	display: grid;
	grid-template-columns: 1fr 1fr;
	overflow: hidden;
	margin-bottom: 58px;
	border-radius: 22px;
	background: #f5e9e5
}

.routine-image {
	min-height: 320px;
	background: #ead8d0
}

.routine-image img {
	width: 100%;
	height: 100%;
	min-height: 320px;
	object-fit: cover
}

.routine-copy {
	display: flex;
	flex-direction: column;
	align-items: flex-start;
	justify-content: center;
	padding: clamp(25px, 5vw, 60px)
}

.routine-copy h2 {
	margin-bottom: 15px;
	font-size: clamp(2rem, 4vw, 3rem)
}

.routine-copy h2 em {
	color: var(--rose-dark);
	font-weight: 500
}

.routine-copy p {
	max-width: 430px;
	margin: 0 0 22px;
	color: #77666b;
	font-size: .91rem;
	line-height: 1.8
}

.footer {
	margin: 0 calc(clamp(15px, 4vw, 55px)*-1);
	padding: 45px clamp(20px, 4vw, 58px) 0;
	color: #f8edef;
	background: #49353e
}

.footer-main {
	display: grid;
	grid-template-columns: 1.5fr repeat(3, 1fr);
	gap: 30px;
	max-width: 1380px;
	margin: auto;
	padding-bottom: 34px
}

.footer .brand-mark {
	color: #ffe3e9;
	background: #ffffff1f
}

.footer .brand-text small {
	color: #d8c3ca
}

.footer-brand p {
	max-width: 300px;
	margin: 16px 0;
	color: #d8c6cc;
	font-size: .82rem;
	line-height: 1.7
}

.footer-column {
	display: flex;
	flex-direction: column;
	align-items: flex-start;
	gap: 11px
}

.footer-column h3 {
	margin: 4px 0 7px;
	color: white;
	font-size: .88rem
}

.footer-column a {
	color: #d9c8ce;
	font-size: .8rem;
	text-decoration: none
}

.footer-column a:hover {
	color: white
}

.footer-bottom {
	display: flex;
	justify-content: space-between;
	gap: 15px;
	max-width: 1380px;
	margin: auto;
	padding: 18px 0;
	border-top: 1px solid #6b535e;
	color: #d8c6cc;
	font-size: .72rem
}

@media ( max-width :1200px) {
	.topbar {
		gap: 14px
	}
	.main-nav {
		gap: 11px
	}
	.search-box {
		min-width: 145px
	}
	.featured-layout {
		grid-template-columns: minmax(0, 1fr) 220px
	}
	.product-grid {
		grid-template-columns: repeat(2, minmax(0, 1fr))
	}
}

@media ( max-width :900px) {
	.topbar {
		flex-wrap: wrap
	}
	.menu-toggle {
		display: block
	}
	.main-nav {
		display: none;
		order: 5;
		width: 100%;
		flex-wrap: wrap;
		padding: 8px 0
	}
	.main-nav.open {
		display: flex
	}
	.search-box {
		flex: 1;
		max-width: none
	}
	.header-actions {
		margin-left: 0
	}
	.category-grid {
		grid-template-columns: repeat(3, minmax(0, 1fr))
	}
	.featured-layout {
		grid-template-columns: 1fr
	}
	.promo-card {
		min-height: 280px
	}
	.promo-copy {
		max-width: 300px
	}
	.trust-strip {
		grid-template-columns: repeat(2, minmax(0, 1fr))
	}
	.footer-main {
		grid-template-columns: repeat(2, minmax(0, 1fr))
	}
}

@media ( max-width :600px) {
	.announcement {
		font-size: .66rem;
		gap: 6px
	}
	.topbar {
		gap: 9px;
		padding: 11px 14px
	}
	.brand-mark {
		width: 36px;
		height: 36px
	}
	.brand-text {
		font-size: 1.02rem
	}
	.brand-text small {
		font-size: .55rem
	}
	.search-box {
		order: 6;
		flex-basis: 100%
	}
	.header-actions {
		gap: 5px
	}
	.header-icon {
		width: 34px;
		height: 34px;
		font-size: 1rem
	}
	.main-content {
		padding: 16px 13px 0
	}
	.hero {
		aspect-ratio: 1.45/1;
		min-height: 185px;
		border-radius: 15px
	}
	.hero-arrow {
		width: 34px;
		height: 34px
	}
	.hero-prev {
		left: 8px
	}
	.hero-next {
		right: 8px
	}
	.hero-dots {
		right: 12px;
		bottom: 11px
	}
	.trust-strip {
		gap: 7px;
		margin: 13px 0 38px
	}
	.trust-item {
		justify-content: flex-start;
		padding: 10px 8px;
		font-size: .67rem;
		text-align: left
	}
	.section {
		margin-bottom: 42px
	}
	.section-heading {
		align-items: flex-start
	}
	.section-heading h2 {
		font-size: 1.65rem
	}
	.section-heading p {
		font-size: .77rem
	}
	.view-link {
		font-size: .7rem
	}
	.category-grid {
		grid-template-columns: repeat(2, minmax(0, 1fr));
		gap: 10px
	}
	.category-card {
		padding: 7px 7px 12px
	}
	.category-card h3 {
		margin-top: 9px;
		font-size: .84rem
	}
	.product-grid {
		grid-template-columns: repeat(2, minmax(0, 1fr));
		gap: 10px
	}
	.product-info {
		padding: 10px
	}
	.product-info h3 {
		font-size: .8rem
	}
	.product-category {
		font-size: .59rem
	}
	.add-cart {
		padding: 9px 5px;
		font-size: .69rem
	}
	.wishlist-btn {
		width: 31px;
		height: 31px
	}
	.routine-banner {
		grid-template-columns: 1fr;
		margin-bottom: 40px
	}
	.routine-image, .routine-image img {
		min-height: 210px;
		max-height: 260px
	}
	.routine-copy {
		padding: 25px 21px 29px
	}
	.routine-copy h2 {
		font-size: 2rem
	}
	.footer {
		padding: 32px 18px 0
	}
	.footer-main {
		grid-template-columns: 1fr 1fr;
		gap: 25px 18px
	}
	.footer-brand {
		grid-column: 1/-1
	}
	.footer-bottom {
		flex-direction: column;
		font-size: .67rem
	}
}

@media ( prefers-reduced-motion :reduce) {
	html {
		scroll-behavior: auto
	}
	*, *:before, *:after {
		transition-duration: .01ms !important;
		animation-duration: .01ms !important
	}
}
</style>
</head>
<body>
	<div class="announcement">
		<span aria-hidden="true">✦</span><span>A LITTLE SELF-CARE GOES
			A LONG WAY</span><span aria-hidden="true">✦</span><b>Free delivery on
			orders over ₹999</b>
	</div>

	<header class="topbar">
		<a class="brand" href="${pageContext.request.contextPath}/home"
			aria-label="CHROMA home"> <span class="brand-mark"
			aria-hidden="true">❋</span> <span class="brand-text">CHROMA<small>Beauty
					in Every Shade</small></span>
		</a>
		<button class="menu-toggle" id="menuToggle" type="button"
			aria-label="Open navigation" aria-expanded="false"
			aria-controls="mainNav">
			<span></span><span></span><span></span>
		</button>
		<nav class="main-nav" id="mainNav" aria-label="Main navigation">
			<a class="nav-link active"
				href="${pageContext.request.contextPath}/home">Home</a> <a
				class="nav-link" href="${pageContext.request.contextPath}/products">Shop</a>
			<a class="nav-link"
				href="${pageContext.request.contextPath}/home#categories">Categories</a>
			<a class="nav-link"
				href="${pageContext.request.contextPath}/home#about">Our Story</a> <a
				class="nav-link"
				href="${pageContext.request.contextPath}/home#contact">Contact</a>
			<c:choose>
				<c:when test="${not empty sessionScope.loggedInUser}">
					<a class="nav-link"
						href="${pageContext.request.contextPath}/account">My Account</a>
					<a class="nav-link"
						href="${pageContext.request.contextPath}/logout">Logout</a>
				</c:when>
				<c:otherwise>
					<a class="nav-link" href="${pageContext.request.contextPath}/login">Sign
						In</a>
				</c:otherwise>
			</c:choose>
		</nav>
		<form class="search-box"
			action="${pageContext.request.contextPath}/products" method="get"
			role="search">
			<span aria-hidden="true">⌕</span><input type="search" name="q"
				placeholder="Search beauty essentials..."
				aria-label="Search beauty products">
		</form>
		<div class="header-actions" aria-label="Quick links">
			<a class="header-icon"
				href="${pageContext.request.contextPath}/wishlist"
				aria-label="Open wishlist" title="Wishlist">♡</a>
			<c:choose>
				<c:when test="${not empty sessionScope.loggedInUser}">
					<a class="header-icon"
						href="${pageContext.request.contextPath}/account"
						aria-label="My account" title="My account">♙</a>
				</c:when>
				<c:otherwise>
					<a class="header-icon"
						href="${pageContext.request.contextPath}/login"
						aria-label="Sign in" title="Sign in">♙</a>
				</c:otherwise>
			</c:choose>
			<a class="header-icon" href="${pageContext.request.contextPath}/cart"
				aria-label="Open shopping cart" title="Shopping bag">♧</a>
		</div>
	</header>

	<main class="main-content">
		<section class="hero" id="heroCarousel"
			aria-label="Featured beauty collections">
			<img id="heroBannerImage"
				src="${pageContext.request.contextPath}/images/chroma-hero.png"
				alt="CHROMA beauty collection">
			<button class="hero-arrow hero-prev" id="heroPrev" type="button"
				aria-label="Previous banner">‹</button>
			<button class="hero-arrow hero-next" id="heroNext" type="button"
				aria-label="Next banner">›</button>
			<div class="hero-dots" aria-label="Choose banner">
				<button class="selected" type="button" data-slide="0"
					aria-label="Show banner 1" aria-pressed="true"></button>
				<button type="button" data-slide="1" aria-label="Show banner 2"
					aria-pressed="false"></button>
				<button type="button" data-slide="2" aria-label="Show banner 3"
					aria-pressed="false"></button>
			</div>
		</section>

		<section class="trust-strip" aria-label="CHROMA promises">
			<div class="trust-item">
				<span>♡</span>Thoughtfully selected beauty
			</div>
			<div class="trust-item">
				<span>✧</span>Everyday essentials
			</div>
			<div class="trust-item">
				<span>♧</span>A simple shopping experience
			</div>
			<div class="trust-item">
				<span>✦</span>A little ritual, every day
			</div>
		</section>

		<section class="section" id="categories">
			<div class="section-heading">
				<div>
					<span class="eyebrow">FIND YOUR FAVOURITES</span>
					<h2>Shop by Category</h2>
					<p>Little things that make you feel a little more you.</p>
				</div>
				<a class="view-link"
					href="${pageContext.request.contextPath}/products">Explore all
					→</a>
			</div>
			<div class="category-grid">
				<a class="category-card"
					href="${pageContext.request.contextPath}/products?category=Skincare"><div
						class="category-image">
						<img
							src="https://images.unsplash.com/photo-1601049541289-9b1b7bbbfe19?auto=format&fit=crop&w=700&q=85"
							alt="Skincare and botanical ingredients" loading="lazy">
					</div>
					<h3>Skincare</h3>
					<p>Glow &amp; care</p></a> <a class="category-card"
					href="${pageContext.request.contextPath}/products?category=Makeup"><div
						class="category-image">
						<img
							src="https://images.unsplash.com/photo-1580870069867-74c57ee1bb07?auto=format&fit=crop&w=700&q=85"
							alt="Makeup essentials" loading="lazy">
					</div>
					<h3>Makeup</h3>
					<p>Express yourself</p></a> <a class="category-card"
					href="${pageContext.request.contextPath}/products?category=Haircare"><div
						class="category-image">
						<img
							src="https://images.unsplash.com/photo-1556229010-6c3f2c9ca5f8?auto=format&fit=crop&w=700&q=85"
							alt="Haircare essentials" loading="lazy">
					</div>
					<h3>Haircare</h3>
					<p>Healthy hair days</p></a> <a class="category-card"
					href="${pageContext.request.contextPath}/products?category=Fragrance"><div
						class="category-image">
						<img
							src="https://images.unsplash.com/photo-1594035910387-fea47794261f?auto=format&fit=crop&w=700&q=85"
							alt="Elegant perfume bottle" loading="lazy">
					</div>
					<h3>Fragrance</h3>
					<p>Your signature scent</p></a> <a class="category-card"
					href="${pageContext.request.contextPath}/products?category=Beauty%20Tools"><div
						class="category-image">
						<img
							src="https://images.unsplash.com/photo-1512496015851-a90fb38ba796?auto=format&fit=crop&w=700&q=85"
							alt="Beauty brushes and tools" loading="lazy">
					</div>
					<h3>Beauty Tools</h3>
					<p>Finishing touches</p></a>
			</div>
		</section>

		<section class="section" id="featured">
			<div class="section-heading">
				<div>
					<span class="eyebrow">THE CHROMA EDIT</span>
					<h2>Little Beauty Loves</h2>
					<p>Everyday favourites, chosen with care.</p>
				</div>
				<a class="view-link"
					href="${pageContext.request.contextPath}/products">Shop all →</a>
			</div>
			<div class="featured-layout">
				<div class="product-grid">
					<c:choose>
						<c:when test="${not empty products}">
							<c:forEach var="product" items="${products}">
								<article class="product-card">
									<a class="product-photo"
										href="${pageContext.request.contextPath}/product-details?id=${product.productId}">
										<img
										src="${pageContext.request.contextPath}/${product.imageUrl}"
										alt="${product.productName}" loading="lazy"> <c:if
											test="${product.featured}">
											<span class="product-tag">CHROMA PICK</span>
										</c:if>
									</a>
									<form class="wishlist-form" method="post"
										action="${pageContext.request.contextPath}/wishlist">
										<input type="hidden" name="action" value="add"><input
											type="hidden" name="productId" value="${product.productId}">
										<button class="wishlist-btn" type="submit"
											aria-label="Add product to wishlist" title="Add to wishlist">♡</button>
									</form>
									<div class="product-info">
										<span class="product-category"><c:out
												value="${product.categoryName}" /></span>
										<h3>
											<c:out value="${product.productName}" />
										</h3>
										<div class="product-price">
											<strong>₹<c:out value="${product.price}" /></strong>
										</div>
										<form method="post"
											action="${pageContext.request.contextPath}/cart">
											<input type="hidden" name="productId"
												value="${product.productId}"><input type="hidden"
												name="quantity" value="1">
											<button class="add-cart" type="submit">＋ Add to Bag</button>
										</form>
									</div>
								</article>
							</c:forEach>
						</c:when>
						<c:otherwise>
							<div class="no-products">
								<h3>Your next favourite is waiting.</h3>
								<p>Products will appear here when the catalogue is
									available.</p>
								<a class="button"
									href="${pageContext.request.contextPath}/products">Explore
									the shop</a>
							</div>
						</c:otherwise>
					</c:choose>
				</div>
				<aside class="promo-card">
					<img
						src="https://images.unsplash.com/photo-1556229010-6c3f2c9ca5f8?auto=format&fit=crop&w=900&q=85"
						alt="A calm collection of beauty essentials" loading="lazy">
					<div class="promo-copy">
						<span class="eyebrow">THE CHROMA EDIT</span>
						<h2>
							Your beauty.<br>Your rhythm.
						</h2>
						<p>Make space for the little rituals that help you feel your
							best.</p>
						<a class="button button-light"
							href="${pageContext.request.contextPath}/products">Discover
							the edit →</a>
					</div>
				</aside>
			</div>
		</section>

		<section class="routine-banner" id="about">
			<div class="routine-image">
				<img
					src="https://images.unsplash.com/photo-1571781926291-c477ebfd024b?auto=format&fit=crop&w=1000&q=85"
					alt="A curated collection of skincare essentials" loading="lazy">
			</div>
			<div class="routine-copy">
				<span class="eyebrow">YOUR MOMENT, YOUR RITUAL</span>
				<h2>
					Good skin days<br>start with <em>you.</em>
				</h2>
				<p>Discover beauty essentials that fit your skin, your lifestyle
					and your everyday moments. No rush, no rules—just a little care,
					your way.</p>
				<a class="button" href="${pageContext.request.contextPath}/products">Find
					your essentials →</a>
			</div>
		</section>

		<footer class="footer" id="contact">
			<div class="footer-main">
				<div class="footer-brand">
					<a class="brand" href="${pageContext.request.contextPath}/home"><span
						class="brand-mark">❋</span><span class="brand-text">CHROMA<small>Beauty
								in Every Shade</small></span></a>
					<p>Beauty that feels like you. Thoughtfully chosen essentials
						for every shade, mood and moment.</p>
				</div>
				<div class="footer-column">
					<h3>Explore</h3>
					<a href="${pageContext.request.contextPath}/products">Shop all</a><a
						href="${pageContext.request.contextPath}/products?category=Skincare">Skincare</a><a
						href="${pageContext.request.contextPath}/products?category=Makeup">Makeup</a><a
						href="${pageContext.request.contextPath}/products?category=Haircare">Haircare</a>
				</div>
				<div class="footer-column">
					<h3>Your account</h3>
					<c:choose>
						<c:when test="${not empty sessionScope.loggedInUser}">
							<a href="${pageContext.request.contextPath}/account">My
								account</a>
							<a href="${pageContext.request.contextPath}/wishlist">Wishlist</a>
							<a href="${pageContext.request.contextPath}/cart">Shopping
								bag</a>
							<a href="${pageContext.request.contextPath}/logout">Sign out</a>
						</c:when>
						<c:otherwise>
							<a href="${pageContext.request.contextPath}/login">Sign in</a>
							<a href="${pageContext.request.contextPath}/register">Create
								account</a>
							<a href="${pageContext.request.contextPath}/wishlist">Wishlist</a>
							<a href="${pageContext.request.contextPath}/cart">Shopping
								bag</a>
						</c:otherwise>
					</c:choose>
				</div>
				<div class="footer-column">
					<h3>Need a hand?</h3>
					<a href="#contact">Contact us</a><a href="#contact">Delivery
						&amp; returns</a><a href="#contact">FAQs</a><a href="#contact">Privacy
						policy</a>
				</div>
			</div>
			<div class="footer-bottom">
				<span>© <span id="year"></span> CHROMA Beauty. Made with care
					♡
				</span><span>YOUR BEAUTY. YOUR RITUAL.</span>
			</div>
		</footer>
	</main>

	<script>
(function(){
    const contextPath='${pageContext.request.contextPath}';
    const image=document.getElementById('heroBannerImage');
    const previous=document.getElementById('heroPrev');
    const next=document.getElementById('heroNext');
    const dots=Array.from(document.querySelectorAll('#heroCarousel .hero-dots button'));
    const banners=[
        {src:contextPath+'/images/chroma-hero.png',alt:'CHROMA beauty collection'},
        {src:contextPath+'/images/chroma-hero-2.png',alt:'CHROMA skincare and beauty edit'},
        {src:contextPath+'/images/chroma-hero-3.png',alt:'CHROMA beauty essentials'}
    ];
    let current=0,timer;
    function showBanner(index){
        current=(index+banners.length)%banners.length;
        const selected=banners[current];
        const preload=new Image();
        preload.onload=function(){image.style.opacity='0';window.setTimeout(function(){image.src=selected.src;image.alt=selected.alt;image.style.opacity='1';},150);};
        preload.onerror=function(){if(current!==0){current=0;image.src=banners[0].src;image.alt=banners[0].alt;image.style.opacity='1';}};
        preload.src=selected.src;
        dots.forEach(function(dot,i){dot.classList.toggle('selected',i===current);dot.setAttribute('aria-pressed',i===current?'true':'false');});
    }
    function restartTimer(){window.clearInterval(timer);timer=window.setInterval(function(){showBanner(current+1);},6000);}
    previous.addEventListener('click',function(){showBanner(current-1);restartTimer();});
    next.addEventListener('click',function(){showBanner(current+1);restartTimer();});
    dots.forEach(function(dot){dot.addEventListener('click',function(){showBanner(Number(dot.dataset.slide));restartTimer();});});
    const menuToggle=document.getElementById('menuToggle'),mainNav=document.getElementById('mainNav');
    if(menuToggle&&mainNav){menuToggle.addEventListener('click',function(){const open=mainNav.classList.toggle('open');menuToggle.setAttribute('aria-expanded',open?'true':'false');menuToggle.setAttribute('aria-label',open?'Close navigation':'Open navigation');});}
    const year=document.getElementById('year');if(year){year.textContent=new Date().getFullYear();}
    showBanner(0);
    if(!window.matchMedia('(prefers-reduced-motion: reduce)').matches){restartTimer();}
})();
</script>
	<script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
