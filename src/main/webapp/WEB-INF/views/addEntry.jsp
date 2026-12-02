<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>MyDiary App - Add Entry</title>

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
            font-family: Georgia, "Times New Roman", serif;

            font-size: 24px;

            font-weight: bold;
        }


        /* WELCOME */

        .welcome {
            margin-top: 28px;

            margin-left: 20px;

            font-family: Georgia, "Times New Roman", serif;

            font-size: 25px;

            font-weight: bold;
        }

        .username {
            color: #2995c1;
        }


        /* MAIN */

        .main-container {
            min-height: calc(100vh - 145px);

            display: flex;

            align-items: center;

            justify-content: center;

            gap: 250px;

            padding: 20px 50px 60px 50px;
        }


        /* BOOK IMAGE */

        .book-section {
            width: 430px;

            display: flex;

            justify-content: center;

            align-items: center;
        }

        .book-image {
            width: 380px;

            height: auto;

            display: block;
        }


        /* ADD ENTRY SECTION */

        .entry-section {
            width: 370px;
        }

        .entry-title {
            text-align: center;

            font-family: Georgia, "Times New Roman", serif;

            font-size: 30px;

            font-weight: bold;

            margin-bottom: 40px;
        }


        /* FORM */

        .form-row {
            margin-bottom: 25px;
        }

        .form-row label {
            display: block;

            font-family: Georgia, "Times New Roman", serif;

            font-size: 18px;

            font-weight: bold;

            margin-bottom: 8px;
        }

        .form-row input {
            width: 330px;

            height: 42px;

            border: 2px solid #cfcfcf;

            padding: 8px 12px;

            font-size: 15px;

            outline: none;
        }

        .form-row input:focus {
            border-color: #67c4e5;
        }

        .form-row textarea {
            width: 330px;

            height: 125px;

            border: 2px solid #cfcfcf;

            padding: 10px 12px;

            font-family: Arial, Helvetica, sans-serif;

            font-size: 15px;

            resize: vertical;

            outline: none;
        }

        .form-row textarea:focus {
            border-color: #67c4e5;
        }


        /* SAVE BUTTON */

        .save-button {
            width: 190px;

            height: 44px;

            display: block;

            margin: 30px auto 25px auto;

            background: #67c4e5;

            border: 2px solid #499dbd;

            color: #222;

            font-family: Georgia, "Times New Roman", serif;

            font-size: 16px;

            font-weight: bold;

            cursor: pointer;
        }

        .save-button:hover {
            background: #55b9dc;
        }


        /* BACK TO HOME */

        .back-home {
            text-align: center;
        }

        .back-home a {
            color: #2995c1;

            font-family: Georgia, "Times New Roman", serif;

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


    <!-- WELCOME -->

    <div class="welcome">

        Welcome

        <span class="username">
            ${sessionScope.username}
        </span>

    </div>


    <!-- MAIN CONTENT -->

    <div class="main-container">


        <!-- BOOK IMAGE -->

        <div class="book-section">

            <img
                src="${pageContext.request.contextPath}/images/book.jpg"
                class="book-image"
                alt="MyDiary Book">

        </div>


        <!-- ADD ENTRY FORM -->

        <div class="entry-section">

            <div class="entry-title">
                ADD ENTRY
            </div>


            <form action="addEntry" method="post">


                <div class="form-row">

                    <label for="entrydate">
                        Date
                    </label>

                    <input
                        type="date"
                        id="entrydate"
                        name="entrydate"
                        required>

                </div>


                <div class="form-row">

                    <label for="description">
                        Description
                    </label>

                    <textarea
                        id="description"
                        name="description"
                        placeholder="Write your diary entry here..."
                        required></textarea>

                </div>


                <button
                    type="submit"
                    class="save-button">

                    SAVE ENTRY

                </button>


            </form>


            <div class="back-home">

                <a href="home">
                    Back to Home
                </a>

            </div>


        </div>


    </div>


</body>

</html>