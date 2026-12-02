<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>MyDiary App - My Entries</title>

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


        /* TOP SECTION */

        .top-section {
            position: relative;

            width: 100%;

            padding: 25px 20px 0 20px;
        }

        .welcome {
            font-size: 24px;
            font-weight: bold;
        }

        .username {
            color: #2995c1;
        }


        /* SIGNOUT */

        .signout {
            position: absolute;

            right: 20px;
            top: 25px;
        }

        .signout a {
            color: #a52a2a;

            font-size: 20px;

            font-weight: bold;

            text-decoration: underline;
        }


        /* ADD ENTRY BUTTON */

        .add-entry {
            position: absolute;

            right: 20px;
            top: 105px;
        }

        .add-entry a {
            display: inline-block;

            width: 155px;

            height: 42px;

            background: #67c4e5;

            border: 2px solid #499dbd;

            color: white;

            text-align: center;

            line-height: 38px;

            font-size: 14px;

            font-weight: bold;

            text-decoration: none;
        }

        .add-entry a:hover {
            background: #55b9dc;
        }


        /* LIST HEADING */

        .list-section {
            margin-top: 80px;

            padding: 0 20px;
        }

        .list-title {
            color: #d8b45a;

            font-size: 24px;

            font-weight: bold;

            margin-bottom: 28px;
        }


        /* TABLE */

        .entries-table {
            width: 100%;

            border-collapse: collapse;

            font-size: 18px;
        }

        .entries-table th {
            border: 2px solid #cfcfcf;

            padding: 5px 8px;

            text-align: left;

            font-weight: bold;
        }

        .entries-table td {
            border: 2px solid #cfcfcf;

            padding: 7px 10px;

            height: 42px;
        }

        .date-column {
            width: 34%;
        }

        .actions-column {
            width: 66%;
        }


        /* ACTION LINKS */

        .action-link {
            color: #000080;

            font-size: 18px;

            font-weight: bold;

            text-decoration: underline;
        }

        .action-separator {
            color: #555;

            margin: 0 35px;
        }


        /* EMPTY MESSAGE */

        .empty-message {
            padding: 15px;

            border: 2px solid #cfcfcf;

            font-size: 17px;

            color: #666;
        }


        /* RESPONSIVE */

        @media screen and (max-width: 800px) {

            .entries-table {
                font-size: 15px;
            }

            .action-link {
                font-size: 15px;
            }

            .action-separator {
                margin: 0 10px;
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


    <!-- TOP SECTION -->

    <div class="top-section">

        <div class="welcome">

            welcome

            <span class="username">
                ${sessionScope.username}
            </span>

        </div>


        <div class="signout">

            <a href="login">
                Signout
            </a>

        </div>


        <div class="add-entry">

            <a href="addEntry">
                Add Entry
            </a>

        </div>

    </div>


    <!-- ENTRIES -->

    <div class="list-section">

        <div class="list-title">
            List of Past Entries
        </div>


        <c:choose>


            <c:when test="${not empty entries}">

                <table class="entries-table">


                    <tr>

                        <th class="date-column">
                            Date
                        </th>

                        <th class="actions-column">
                            Actions
                        </th>

                    </tr>


                    <c:forEach var="entry" items="${entries}">


                        <tr>

                            <td>
                                ${entry.entrydate}
                            </td>


                            <td>

                                <a
                                    class="action-link"
                                    href="viewEntry?id=${entry.id}">

                                    View

                                </a>


                                <span class="action-separator">
                                    |
                                </span>


                                <a
                                    class="action-link"
                                    href="editEntry?id=${entry.id}">

                                    Update

                                </a>


                                <span class="action-separator">
                                    |
                                </span>


                                <a
                                    class="action-link"
                                    href="deleteEntry?id=${entry.id}">

                                    Delete

                                </a>

                            </td>

                        </tr>


                    </c:forEach>


                </table>

            </c:when>


            <c:otherwise>

                <div class="empty-message">

                    No diary entries found.

                </div>

            </c:otherwise>


        </c:choose>


    </div>


</body>

</html>