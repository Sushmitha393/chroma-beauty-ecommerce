<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Sign In | CHROMA — Beauty in Every Shade</title>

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
            --green: #52745a;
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

        /* Main container */

        .login-container {
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;

            min-height: 100vh;
            padding: 35px 18px;
            overflow: hidden;
        }

        /* Decorative circles */

        .decoration {
            position: absolute;
            z-index: 0;
            border-radius: 50%;
            pointer-events: none;
        }

        .decoration-one {
            top: 10%;
            left: 9%;
            width: 190px;
            height: 190px;
            border: 1px solid rgba(189, 120, 139, 0.17);
        }

        .decoration-two {
            right: 8%;
            bottom: 9%;
            width: 240px;
            height: 240px;
            border: 1px solid rgba(189, 120, 139, 0.15);
        }

        .decoration-three {
            top: 18%;
            right: 18%;
            width: 65px;
            height: 65px;
            background: rgba(243, 215, 224, 0.35);
        }

        /* Login card */

        .login-card {
            position: relative;
            z-index: 1;

            width: 100%;
            max-width: 450px;
            padding: 40px;

            border: 1px solid rgba(238, 221, 225, 0.95);
            border-radius: 24px;

            background: rgba(255, 255, 255, 0.95);
            box-shadow: var(--shadow);

            animation: cardAppear 0.55s ease both;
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

        .brand {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 9px;
            margin-bottom: 24px;
        }

        .brand-symbol {
            display: grid;
            width: 39px;
            height: 39px;
            place-items: center;
            border-radius: 12px;

            background: linear-gradient(
                135deg,
                #f6e1e7,
                #fdf2f2
            );

            color: var(--pink-dark);
            font-size: 22px;
        }

        .brand-name {
            color: #684650;
            font-family: 'Playfair Display', serif;
            font-size: 27px;
            font-weight: 700;
            letter-spacing: 5px;
        }

        /* Heading */

        .login-heading {
            margin-bottom: 28px;
            text-align: center;
        }

        .login-eyebrow {
            display: inline-block;
            margin-bottom: 13px;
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

        .login-heading h1 {
            margin: 0;
            color: #583c45;

            font-family: 'Playfair Display', serif;
            font-size: 35px;
            font-weight: 500;
            line-height: 1.3;
            letter-spacing: -0.5px;
        }

        .login-heading h1 span {
            color: var(--pink);
            font-style: italic;
        }

        .subtitle {
            max-width: 300px;
            margin: 11px auto 0;

            color: var(--muted);
            font-size: 12px;
            line-height: 1.9;
        }

        /* Registration success */

        .success-message {
            display: flex;
            align-items: flex-start;
            gap: 10px;

            margin-bottom: 20px;
            padding: 14px;

            border: 1px solid #cde5d0;
            border-radius: 11px;

            background: #f0faf1;
            color: #28663b;

            font-size: 12px;
            line-height: 1.7;
        }

        .success-icon {
            display: grid;
            flex-shrink: 0;
            width: 23px;
            height: 23px;
            place-items: center;
            border-radius: 50%;

            background: #d9f0dc;
            color: #28663b;
            font-size: 13px;
            font-weight: 700;
        }

        /* Error message */

        .error-message {
            display: flex;
            align-items: flex-start;
            gap: 10px;

            margin-bottom: 20px;
            padding: 14px;

            border: 1px solid #f1caca;
            border-radius: 11px;

            background: #fff2f1;
            color: #a52828;

            font-size: 12px;
            line-height: 1.7;
            overflow-wrap: anywhere;
        }

        .error-icon {
            flex-shrink: 0;
            font-size: 16px;
        }

        /* Form fields */

        .login-form .form-group {
            margin-bottom: 21px;
        }

        .form-group label {
            display: block;
            margin-bottom: 9px;

            color: #59434a;
            font-size: 12px;
            font-weight: 700;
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

        .form-group input {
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

        .form-group input::placeholder {
            color: #b7a6ab;
        }

        .form-group input:hover {
            border-color: #dfc1ca;
        }

        .form-group input:focus {
            border-color: var(--pink);
            background: white;
            box-shadow: 0 0 0 4px rgba(189, 120, 139, 0.11);
        }

        /* Password visibility */

        .password-input {
            padding-right: 75px !important;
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
            color: #754051;
        }

        /* Sign-in button */

        .login-button {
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

        .login-button:hover {
            transform: translateY(-2px);

            background: linear-gradient(
                135deg,
                #b9788b,
                #98556c
            );

            box-shadow: 0 10px 22px rgba(173, 104, 125, 0.28);
        }

        .login-button:active {
            transform: translateY(0);
        }

        .button-arrow {
            font-size: 17px;
            transition: transform 0.2s;
        }

        .login-button:hover .button-arrow {
            transform: translateX(4px);
        }

        /* Divider */

        .login-divider {
            display: flex;
            align-items: center;
            gap: 13px;

            margin: 25px 0 21px;

            color: #b3a0a6;
            font-size: 9px;
            letter-spacing: 1px;
        }

        .login-divider::before,
        .login-divider::after {
            content: "";
            flex: 1;
            height: 1px;
            background: #f0e3e6;
        }

        /* Register link */

        .register-link {
            color: var(--muted);
            font-size: 12px;
            text-align: center;
        }

        .register-link a {
            margin-left: 4px;
            color: var(--pink-dark);
            font-weight: 700;
            transition: color 0.2s;
        }

        .register-link a:hover {
            color: #754051;
            text-decoration: underline;
        }

        /* Back to home */

        .back-link {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 7px;

            width: fit-content;
            margin: 23px auto 0;

            color: var(--muted);
            font-size: 11px;

            transition:
                color 0.2s,
                gap 0.2s;
        }

        .back-link:hover {
            gap: 11px;
            color: var(--pink-dark);
        }

        /* Bottom note */

        .login-note {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 7px;

            margin-top: 25px;

            color: #a08d92;
            font-size: 10px;
            text-align: center;
        }

        .login-note span {
            color: #718a75;
            font-size: 13px;
        }

        /* Mobile */

        @media (max-width: 520px) {
            .login-container {
                padding: 25px 14px;
            }

            .login-card {
                padding: 30px 23px 27px;
                border-radius: 19px;
            }

            .login-heading h1 {
                font-size: 31px;
            }

            .subtitle {
                font-size: 11px;
            }

            .decoration-one {
                top: 3%;
                left: -90px;
            }

            .decoration-two {
                right: -120px;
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

<div class="login-container">

    <!-- Decorative background -->

    <div class="decoration decoration-one"></div>
    <div class="decoration decoration-two"></div>
    <div class="decoration decoration-three"></div>


    <!-- Login card -->

    <main class="login-card">

        <!-- Brand -->

        <div class="brand">

            <div class="brand-symbol">✿</div>

            <span class="brand-name">CHROMA</span>

        </div>


        <!-- Heading -->

        <header class="login-heading">

            <div class="login-eyebrow">
                YOUR BEAUTY UNIVERSE
            </div>

            <h1>Welcome <span>Back.</span></h1>

            <p class="subtitle">
                Your favourite beauty essentials are waiting.
                Sign in and continue your CHROMA journey.
            </p>

        </header>


        <!-- Registration success message -->

        <c:if test="${not empty param.registered}">

            <div class="success-message" role="status">

                <span class="success-icon">✓</span>

                <div>
                    <strong>You're all set!</strong>
                    <br>
                    Registration successful. Please sign in to your account.
                </div>

            </div>

        </c:if>


        <!-- Login error message -->

        <c:if test="${not empty error}">

            <div class="error-message" role="alert">

                <span class="error-icon">⚠</span>

                <div>
                    <c:out value="${error}" />
                </div>

            </div>

        </c:if>


        <!-- Login form -->

        <form class="login-form"
              action="${pageContext.request.contextPath}/login"
              method="post">


            <!-- Email -->

            <div class="form-group">

                <label for="email">
                    Email Address
                </label>

                <div class="input-wrapper">

                    <span class="input-icon" aria-hidden="true">✉</span>

                    <input
                        type="email"
                        id="email"
                        name="email"
                        autocomplete="email"
                        placeholder="Enter your email address"
                        required>

                </div>

            </div>


            <!-- Password -->

            <div class="form-group">

                <label for="password">
                    Password
                </label>

                <div class="input-wrapper">

                    <span class="input-icon" aria-hidden="true">♙</span>

                    <input
                        type="password"
                        id="password"
                        name="password"
                        class="password-input"
                        autocomplete="current-password"
                        placeholder="Enter your password"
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

            </div>


            <!-- Submit button -->

            <button type="submit" class="login-button">

                <span>Sign In to CHROMA</span>

                <span class="button-arrow" aria-hidden="true">→</span>

            </button>

        </form>


        <!-- Divider -->

        <div class="login-divider">
            NEW TO CHROMA?
        </div>


        <!-- Register link -->

        <div class="register-link">

            Don't have an account?

            <a href="${pageContext.request.contextPath}/register">
                Create Account
            </a>

        </div>


        <!-- Home link -->

        <a href="${pageContext.request.contextPath}/home"
           class="back-link">

            <span aria-hidden="true">←</span>
            Back to Home

        </a>


        <!-- Footer note -->

        <div class="login-note">

            <span>♡</span>

            A little self-care goes a long way.

        </div>

    </main>

</div>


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