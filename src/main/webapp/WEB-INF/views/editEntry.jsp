<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>MyDiary App - Edit Entry</title>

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


        /* EDIT ENTRY SECTION */

        .entry-section {
            width: 370px;
        }

        .entry-title {
            text-align: center;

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


        /* UPDATE BUTTON */

        .update-button {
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

        .update-button:hover {
            background: #55b9dc;
        }


        /* BACK LINKS */

        .back-links {
            text-align: center;

            margin-top: 25px;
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


        <!-- EDIT ENTRY FORM -->

        <div class="entry-section">

            <div class="entry-title">
                EDIT ENTRY
            </div>


            <form action="editEntry" method="post">


                <input
                    type="hidden"
                    name="id"
                    value="${entry.id}">


                <div class="form-row">

                    <label for="entrydate">
                        Date
                    </label>

                    <input
                        type="date"
                        id="entrydate"
                        name="entrydate"
                        value="${entry.entrydate}"
                        required>

                </div>


                <div class="form-row">

                    <label for="description">
                        Description
                    </label>

                    <textarea
                        id="description"
                        name="description"
                        required>${entry.description}</textarea>

                </div>


                <button
                    type="submit"
                    class="update-button">

                    UPDATE ENTRY

                </button>


            </form>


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