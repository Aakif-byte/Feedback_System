<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>

<head>
    <title>Feedback</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
    <style>
        * {
            padding: 0px;
            margin: 0px;
            margin-top: 50px;
            box-sizing: border-box;
            list-style: none;
            font-family: 'Poppins', sans-serif;
        }

        .get-started {
            padding: 20px;
            border-radius: 5px;
            width: 500px;
            margin: 0 auto;
            background-image: url("[image path]"); /* Replace with your image path */
            background-size: full; /* Resize the image to cover the container */
            background-position: center; /* Center the image */
        }

        .get-started1 {
            background-color: #dde8d3 ;
            border: 2px solid #388E3C;
            margin-top: 50px;
            padding-top: 30px;
            padding-bottom: 30px;
        }

        .navbar {
            width: 100%;
            height: 80px;
            background-color: #bac7ab;
            display: flex;
            justify-content: space-around;
            align-items: center;
            color: #000;
        }

        .get-started h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        .get-started input[type="text"],
        .get-started input[type="email"],
        .get-started input[type="tel"] {
            width: 80%;
            padding: 20px;
            border: 2px solid #388E3C;
            border-radius: 3px;
            margin-bottom: 15px;
        }

        .get-started textarea {
            width: 80%;
            height: 100px;
            padding: 10px;
            border: 2px solid #388E3C;
            border-radius: 3px;
            margin-bottom: 15px;
        }

        /* Button Styles */
        .btn {
            background-color: #13e89a;
            color: red;
            padding: 10px 20px;
            text-decoration: none;
            border: Groove;
            border-radius: 5px;
            cursor: pointer;
            text-align: center;
        }

        .btn:hover {
            background-color: 0D8A34;
        }
    </style>
    <script>
        function validateForm() {
            var name = document.forms["feedbackForm"]["name"].value;
            var phone = document.forms["feedbackForm"]["phone"].value;

            // Validate name
            if (!/^[a-zA-Z ]+$/.test(name)) {
                alert("Name must contain only alphabetical characters.");
                return false;
            }

            // Validate phone number
            if (!/^\d{10}$/.test(phone)) {
                alert("Phone number must be 10 digits.");
                return false;
            }

            return true;
        }
    </script>
</head>

<body>
    <jsp:include page="header.jsp" />
    <br>
    <section>
        <div class="get-started1">
            <div class="get-started" style="background-color:#abde7e">
                <div class="get-started, get-started1">
                    <c:if test="${customer != null}">
                        <form name="feedbackForm" action="update" method="post" onsubmit="return validateForm()">
                    </c:if>
                    <c:if test="${customer == null}">
                        <form name="feedbackForm" action="insert" method="post" onsubmit="return validateForm()">
                    </c:if>

                    <caption>
                        <h2>
                            <c:if test="${customer != null}">
                                Feedback
                            </c:if>
                            <c:if test="${customer == null}">
                                Feedback
                            </c:if>
                        </h2>
                    </caption>

                    <c:if test="${customer != null}">
                        <input type="hidden" name="id" value="<c:out value='${customer.id}' />" />
                    </c:if>

                    <fieldset class="get-started input[type='text']">
                        <label>Customer Name</label> <input type="text" value="<c:out value='${customer.name}' />"
                            class="form-control" name="name" placeholder="Enter your name" required="required">
                    </fieldset>

                    <fieldset class="get-started input[type='email']">
                        <label>Customer Email</label> <input type="email" value="<c:out value='${customer.email}' />"
                            class="form-control" name="email" placeholder="example@gmail.com">
                    </fieldset>

                    <fieldset class="get-started input[type='tel']">
                        <label>Customer Phone</label> <input type="tel" value="<c:out value='${customer.phone}' />"
                            class="form-control" name="phone" placeholder="077xxxxxxx" maxlength="10">
                    </fieldset>

                    <fieldset class="get-started textarea">
                        <label>Customer Feedback</label> <textarea class="form-control" name="message" placeholder="Get started with a free quotation"
                            required><c:out value='${customer.message}' /></textarea>
                    </fieldset>

                    <button type="submit" class="btn">Save Change</button>
                    </form>
                </div>
            </div>
        </div>
    </section>
    <div>
        <section>
            <footer>
              <jsp:include page="footer1.jsp" />
            </footer>
        </section>
    </div>
</body>

</html>
