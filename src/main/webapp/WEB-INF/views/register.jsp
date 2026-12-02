<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>MyDiary App - Register</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: white;
            color: #222;
        }


        /* HEADER */

        .header {
            height: 90px;

            display: flex;
            align-items: center;

            padding-left: 25px;

            border-bottom: 2px solid #e5e5e5;
        }

        .header-book-image {
    width: 55px;
    height: 55px;
    object-fit: contain;
    display: block;
    margin-right: 10px;
}

        .header-title {
            font-size: 24px;
            font-weight: bold;
        }


        /* MAIN */

        .main-container {
            min-height: calc(100vh - 92px);

            display: flex;

            align-items: center;

            justify-content: center;

            gap: 180px;

            padding: 50px;
        }


        /* BOOK IMAGE */

        .book-section {
            width: 420px;

            display: flex;

            justify-content: center;

            align-items: center;
        }

        .book-image {
            width: 380px;

            height: auto;

            display: block;
        }


        /* REGISTER SECTION */

        .register-section {
            width: 340px;
        }

        .register-title {
            text-align: center;

            font-size: 28px;

            margin-bottom: 40px;

            font-weight: bold;
        }


        /* FORM */

        .form-row {
            display: flex;

            align-items: center;

            margin-bottom: 20px;
        }

        .form-row label {
            width: 100px;

            font-size: 14px;

            font-weight: bold;

            color: #555;
        }

        .form-row input {
            width: 190px;

            height: 36px;

            border: 2px solid #d9d9d9;

            padding: 5px 8px;

            font-size: 14px;

            outline: none;
        }

        .form-row input:focus {
            border-color: #67c4e5;
        }


        /* REGISTER BUTTON */

        .register-button {
            width: 160px;

            height: 38px;

            display: block;

            margin: 30px auto 25px auto;

            background: #67c4e5;

            border: 2px solid #499dbd;

            color: #222;

            font-weight: bold;

            cursor: pointer;
        }

        .register-button:hover {
            background: #55b9dc;
        }


        /* LOGIN LINK */

        .login-text {
            text-align: center;

            font-size: 14px;

            color: #666;
        }

        .login-text a {
            color: #2995c1;

            text-decoration: none;

            font-weight: bold;
        }

        .login-text a:hover {
            text-decoration: underline;
        }


        /* RESPONSIVE */

        @media screen and (max-width: 900px) {

            .main-container {
                gap: 50px;
            }

            .book-image {
                width: 320px;
            }

        }

    </style>

</head>


<body>


    <!-- HEADER -->

<div class="header">

    <img
        src="${pageContext.request.contextPath}/images/book.jpg"
        class="header-book-image"
        alt="MyDiary">

    <div class="header-title">
        MyDiary App
    </div>

</div>


    <!-- MAIN -->

    <div class="main-container">


        <!-- BOOK IMAGE -->

        <div class="book-section">

            <img
                src="${pageContext.request.contextPath}/images/book.jpg"
                class="book-image"
                alt="MyDiary Book">

        </div>


        <!-- REGISTER FORM -->

        <div class="register-section">

            <div class="register-title">
                REGISTER HERE
            </div>


            <form action="register" method="post">


                <div class="form-row">

                    <label for="username">
                        username
                    </label>

                    <input
                        type="text"
                        id="username"
                        name="username"
                        required>

                </div>


                <div class="form-row">

                    <label for="password">
                        password
                    </label>

                    <input
                        type="password"
                        id="password"
                        name="password"
                        required>

                </div>


                <div class="form-row">

                    <label for="confirmPassword">
                        confirm password
                    </label>

                    <input
                        type="password"
                        id="confirmPassword"
                        name="confirmPassword"
                        required>

                </div>


                <button
                    type="submit"
                    class="register-button">

                    REGISTER

                </button>


            </form>


            <div class="login-text">

                Already a User?

                <a href="login">
                    Login here
                </a>

            </div>

        </div>


    </div>


</body>

</html>