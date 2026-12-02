<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>MyDiary App - Home</title>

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

            gap: 170px;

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


        /* HOME SECTION */

        .home-section {
            width: 360px;
        }

        .home-title {
            text-align: center;

            font-size: 30px;

            margin-bottom: 20px;

            font-weight: bold;
        }

        .welcome-text {
            text-align: center;

            font-size: 16px;

            color: #666;

            margin-bottom: 35px;
        }


        /* BUTTONS */

        .button {
            display: block;

            width: 220px;

            height: 42px;

            margin: 15px auto;

            background: #67c4e5;

            border: 2px solid #499dbd;

            color: #222;

            text-decoration: none;

            text-align: center;

            line-height: 38px;

            font-weight: bold;

            font-size: 14px;
        }

        .button:hover {
            background: #55b9dc;
        }


        /* LOGOUT */

        .logout {
            margin-top: 30px;

            text-align: center;
        }

        .logout a {
            color: #2995c1;

            text-decoration: none;

            font-weight: bold;

            font-size: 14px;
        }

        .logout a:hover {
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


        <!-- HOME OPTIONS -->

        <div class="home-section">

            <div class="home-title">
                MY DIARY
            </div>


            <div class="welcome-text">
                Welcome to your personal diary
            </div>


            <a
                href="addEntry"
                class="button">

                ADD ENTRY

            </a>


            <a
                href="viewEntries"
                class="button">

                VIEW ENTRIES

            </a>


            <div class="logout">

                <a href="login">
                    Logout
                </a>

            </div>

        </div>


    </div>


</body>

</html>