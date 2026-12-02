<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>MyDiary App - View Entry</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            background: white;
            color: #222;
            font-family: Georgia, "Times New Roman", serif;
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

            gap: 220px;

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


        /* VIEW ENTRY */

        .entry-section {
            width: 360px;
        }

        .entry-title {
            text-align: center;

            font-size: 30px;

            font-weight: bold;

            margin-bottom: 40px;
        }


        /* DETAILS */

        .detail-row {
            margin-bottom: 25px;
        }

        .detail-label {
            display: block;

            font-size: 18px;

            font-weight: bold;

            margin-bottom: 8px;
        }

        .detail-box {
            width: 330px;

            min-height: 42px;

            border: 2px solid #cfcfcf;

            padding: 10px 12px;

            font-family: Arial, Helvetica, sans-serif;

            font-size: 15px;

            background: white;
        }

        .description-box {
            min-height: 125px;

            line-height: 1.5;
        }


        /* BACK LINKS */

        .back-links {
            text-align: center;

            margin-top: 30px;
        }

        .back-links a {
            color: #2995c1;

            font-size: 15px;

            font-weight: bold;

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


        <!-- ENTRY DETAILS -->

        <div class="entry-section">

            <div class="entry-title">
                VIEW ENTRY
            </div>


            <div class="detail-row">

                <div class="detail-label">
                    Date
                </div>

                <div class="detail-box">
                    ${entry.entrydate}
                </div>

            </div>


            <div class="detail-row">

                <div class="detail-label">
                    Description
                </div>

                <div class="detail-box description-box">
                    ${entry.description}
                </div>

            </div>


            <div class="back-links">

                <a href="viewEntries">
                    Back to Entries
                </a>

                &nbsp;&nbsp;&nbsp;

                <a href="home">
                    Home
                </a>

            </div>


        </div>


    </div>


</body>

</html>