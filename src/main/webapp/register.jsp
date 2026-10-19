<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Create Account | CHROMA — Beauty in Every Shade</title>

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap"
        rel="stylesheet">

    <style>
        :root {
            --pink: #bd788b;
            --pink-dark: #98576c;
            --pink-light: #f8e7eb;
            --pink-pale: #fff5f6;
            --cream: #fffaf7;
            --text: #49373d;
            --muted: #907d83;
            --border: #eedde1;
            --white: #ffffff;
            --shadow: 0 20px 65px rgba(123, 74, 90, 0.11);
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            color: var(--text);
            font-family: 'DM Sans', sans-serif;

            background:
                radial-gradient(
                    ellipse at 10% 15%,
                    rgba(244, 211, 221, 0.65),
                    transparent 35%
                ),
                radial-gradient(
                    ellipse at 90% 85%,
                    rgba(247, 230, 213, 0.65),
                    transparent 32%
                ),
                var(--cream);
        }

        a {
            color: inherit;
            text-decoration: none;
        }

        button,
        input {
            font: inherit;
        }

        /* Main page */

        .register-page {
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            padding: 45px 20px;
            overflow: hidden;
        }

        /* Decorative background circles */

        .decoration {
            position: absolute;
            z-index: 0;
            pointer-events: none;
            border-radius: 50%;
        }

        .decoration-one {
            top: 9%;
            left: 9%;
            width: 180px;
            height: 180px;
            border: 1px solid rgba(189, 120, 139, 0.18);
        }

        .decoration-two {
            right: 8%;
            bottom: 10%;
            width: 230px;
            height: 230px;
            border: 1px solid rgba(189, 120, 139, 0.15);
        }

        .decoration-three {
            top: 16%;
            right: 17%;
            width: 65px;
            height: 65px;
            background: rgba(243, 215, 224, 0.35);
            filter: blur(1px);
        }

        /* Registration card */

        .register-card {
            position: relative;
            z-index: 1;
            width: 100%;
            max-width: 470px;
            padding: 39px 40px 34px;

            border: 1px solid rgba(238, 221, 225, 0.95);
            border-radius: 24px;

            background: rgba(255, 255, 255, 0.94);
            box-shadow: var(--shadow);

            animation: cardAppear 0.6s ease both;
        }

        @keyframes cardAppear {
            from {
                opacity: 0;
                transform: translateY(15px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Brand */

        .register-brand {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 8px;
            margin-bottom: 24px;
        }

        .brand-symbol {
            display: grid;
            width: 37px;
            height: 37px;
            place-items: center;
            border-radius: 12px;

            background: linear-gradient(
                135deg,
                #f6e1e7,
                #fdf2f2
            );

            color: var(--pink-dark);
            font-size: 21px;
        }

        .brand-name {
            color: #684650;
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            font-weight: 700;
            letter-spacing: 4px;
        }

        /* Heading */

        .register-heading {
            margin-bottom: 27px;
            text-align: center;
        }

        .register-eyebrow {
            display: inline-block;
            margin-bottom: 12px;
            padding: 6px 12px;
            border: 1px solid #f0dce2;
            border-radius: 20px;

            background: var(--pink-pale);
            color: var(--pink-dark);

            font-size: 9px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        .register-heading h1 {
            margin: 0;
            color: #583c45;

            font-family: 'Playfair Display', serif;
            font-size: 34px;
            font-weight: 500;
            line-height: 1.3;
            letter-spacing: -0.6px;
        }

        .register-heading h1 span {
            color: var(--pink);
            font-style: italic;
        }

        .register-heading p {
            max-width: 310px;
            margin: 11px auto 0;

            color: var(--muted);
            font-size: 12px;
            line-height: 1.9;
        }

        /* Error message */

        .register-error {
            display: flex;
            align-items: flex-start;
            gap: 10px;

            margin-bottom: 21px;
            padding: 13px 15px;

            border: 1px solid #f1caca;
            border-radius: 10px;
            background: #fff2f1;

            color: #a52828;
            font-size: 12px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        .error-icon {
            flex-shrink: 0;
            font-size: 16px;
        }

        /* Form */

        .register-form .form-group {
            margin-bottom: 19px;
        }

        .register-form label {
            display: block;
            margin-bottom: 8px;

            color: #59434a;
            font-size: 12px;
            font-weight: 700;
        }

        .required-star {
            color: var(--pink);
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            top: 50%;
            left: 14px;

            display: flex;
            align-items: center;
            justify-content: center;

            width: 19px;
            height: 19px;

            color: #b28b97;
            font-size: 16px;

            transform: translateY(-50%);
            pointer-events: none;
        }

        .register-form input {
            display: block;
            width: 100%;
            height: 49px;
            padding: 12px 14px 12px 43px;

            border: 1px solid #eadde0;
            border-radius: 10px;

            outline: none;
            background: #fffdfd;
            color: var(--text);

            font-family: 'DM Sans', sans-serif;
            font-size: 12px;

            transition:
                border-color 0.2s,
                box-shadow 0.2s,
                background 0.2s;
        }

        .register-form input::placeholder {
            color: #b7a6ab;
        }

        .register-form input:hover {
            border-color: #dfc1ca;
        }

        .register-form input:focus {
            border-color: var(--pink);
            background: white;
            box-shadow: 0 0 0 4px rgba(189, 120, 139, 0.11);
        }

        /* Password visibility button */

        .password-input {
            padding-right: 76px !important;
        }

        .toggle-password {
            position: absolute;
            top: 50%;
            right: 12px;

            padding: 5px 3px;
            border: none;
            background: transparent;

            color: var(--pink-dark);
            font-size: 10px;
            font-weight: 700;

            cursor: pointer;
            transform: translateY(-50%);
        }

        .toggle-password:hover {
            color: #744051;
        }

        /* Password hint */

        .password-hint {
            display: block;
            margin-top: 7px;
            color: #a08c92;
            font-size: 10px;
            line-height: 1.6;
        }

        /* Create account button */

        .register-button {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;

            width: 100%;
            min-height: 51px;
            margin-top: 8px;
            padding: 14px 18px;

            border: none;
            border-radius: 10px;

            background: linear-gradient(
                135deg,
                #c9899a,
                #ad687d
            );

            box-shadow: 0 7px 17px rgba(173, 104, 125, 0.20);

            color: white;
            font-size: 13px;
            font-weight: 700;

            cursor: pointer;

            transition:
                transform 0.2s,
                box-shadow 0.2s,
                background 0.2s;
        }

        .register-button:hover {
            transform: translateY(-2px);

            background: linear-gradient(
                135deg,
                #b9788b,
                #98556c
            );

            box-shadow: 0 10px 22px rgba(173, 104, 125, 0.28);
        }

        .register-button:active {
            transform: translateY(0);
        }

        .button-arrow {
            font-size: 17px;
            transition: transform 0.2s;
        }

        .register-button:hover .button-arrow {
            transform: translateX(4px);
        }

        /* Divider */

        .register-divider {
            display: flex;
            align-items: center;
            gap: 13px;
            margin: 23px 0;
            color: #b3a0a6;
            font-size: 10px;
        }

        .register-divider::before,
        .register-divider::after {
            content: "";
            flex: 1;
            height: 1px;
            background: #f0e3e6;
        }

        /* Sign-in footer */

        .register-footer {
            text-align: center;
            color: var(--muted);
            font-size: 12px;
        }

        .register-footer a {
            margin-left: 4px;
            color: var(--pink-dark);
            font-weight: 700;
            text-decoration: none;
            transition: color 0.2s;
        }

        .register-footer a:hover {
            color: #754051;
            text-decoration: underline;
        }

        /* Bottom note */

        .register-note {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 7px;

            margin-top: 25px;
            color: #a08d92;

            font-size: 10px;
            text-align: center;
        }

        .register-note span {
            color: #718a75;
            font-size: 13px;
        }

        /* Mobile */

        @media (max-width: 520px) {
            .register-page {
                min-height: 100vh;
                padding: 25px 14px;
            }

            .register-card {
                padding: 30px 23px 27px;
                border-radius: 19px;
            }

            .register-heading h1 {
                font-size: 30px;
            }

            .register-heading p {
                font-size: 11px;
            }

            .decoration-one {
                top: 3%;
                left: -80px;
            }

            .decoration-two {
                right: -110px;
                bottom: 3%;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            *,
            *::before,
            *::after {
                animation: none !important;
                transition: none !important;
            }
        }
    </style>
</head>

<body>

<main class="register-page">

    <!-- Decorative background -->

    <div class="decoration decoration-one"></div>
    <div class="decoration decoration-two"></div>
    <div class="decoration decoration-three"></div>


    <!-- Registration card -->

    <section class="register-card">

        <!-- Brand -->

        <div class="register-brand">

            <div class="brand-symbol">✿</div>

            <span class="brand-name">CHROMA</span>

        </div>


        <!-- Heading -->

        <header class="register-heading">

            <div class="register-eyebrow">
                A BEAUTIFUL BEGINNING
            </div>

            <h1>Create Your <span>Account</span></h1>

            <p>
                Join our beauty-loving community and discover
                little luxuries that make every day special.
            </p>

        </header>


        <!-- Error message -->

        <c:if test="${not empty error}">

            <div class="register-error" role="alert">

                <span class="error-icon">⚠</span>

                <div>
                    <c:out value="${error}" />
                </div>

            </div>

        </c:if>


        <!-- Registration form -->

        <form class="register-form"
              action="${pageContext.request.contextPath}/register"
              method="post">


            <!-- Full name -->

            <div class="form-group">

                <label for="fullName">
                    Full Name <span class="required-star">*</span>
                </label>

                <div class="input-wrapper">

                    <span class="input-icon" aria-hidden="true">♙</span>

                    <input
                        type="text"
                        id="fullName"
                        name="fullName"
                        maxlength="100"
                        autocomplete="name"
                        placeholder="Enter your full name"
                        required>

                </div>

            </div>


            <!-- Email -->

            <div class="form-group">

                <label for="email">
                    Email Address <span class="required-star">*</span>
                </label>

                <div class="input-wrapper">

                    <span class="input-icon" aria-hidden="true">✉</span>

                    <input
                        type="email"
                        id="email"
                        name="email"
                        maxlength="150"
                        autocomplete="email"
                        placeholder="you@example.com"
                        required>

                </div>

            </div>


            <!-- Phone -->

            <div class="form-group">

                <label for="phone">
                    Phone Number
                </label>

                <div class="input-wrapper">

                    <span class="input-icon" aria-hidden="true">☎</span>

                    <input
                        type="tel"
                        id="phone"
                        name="phone"
                        maxlength="15"
                        autocomplete="tel"
                        inputmode="tel"
                        placeholder="Enter your phone number">

                </div>

            </div>


            <!-- Password -->

            <div class="form-group">

                <label for="password">
                    Password <span class="required-star">*</span>
                </label>

                <div class="input-wrapper">

                    <span class="input-icon" aria-hidden="true">♙</span>

                    <input
                        type="password"
                        id="password"
                        name="password"
                        class="password-input"
                        minlength="8"
                        autocomplete="new-password"
                        placeholder="Create a strong password"
                        required>

                    <button
                        type="button"
                        class="toggle-password"
                        id="togglePassword"
                        aria-controls="password"
                        aria-pressed="false">

                        Show

                    </button>

                </div>

                <small class="password-hint">
                    Use at least 8 characters for your password.
                </small>

            </div>


            <!-- Submit -->

            <button type="submit" class="register-button">

                <span>Create My Account</span>

                <span class="button-arrow" aria-hidden="true">→</span>

            </button>

        </form>


        <!-- Divider -->

        <div class="register-divider">
            ALREADY PART OF CHROMA?
        </div>


        <!-- Login link -->

        <div class="register-footer">

            Already have an account?

            <a href="${pageContext.request.contextPath}/login">
                Sign In
            </a>

        </div>


        <!-- Bottom note -->

        <div class="register-note">

            <span>♡</span>

            Your beauty journey begins here.

        </div>

    </section>

</main>


<!-- Show / hide password -->

<script>
    const passwordInput = document.getElementById("password");
    const togglePassword = document.getElementById("togglePassword");

    togglePassword.addEventListener("click", function () {

        const isPassword = passwordInput.type === "password";

        passwordInput.type = isPassword ? "text" : "password";

        togglePassword.textContent = isPassword ? "Hide" : "Show";

        togglePassword.setAttribute(
            "aria-pressed",
            String(isPassword)
        );

    });
</script>

</body>
</html>