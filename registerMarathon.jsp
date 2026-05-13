<%-- 
    Document   : registerMarathon
    Created on : 13 May 2026, 7:47:48 pm
    Author     : iffah
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Marathon Registration</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 20px;
            }
            .container {
                width: 400px;
                padding: 20px;
                border: 1px solid #ccc;
                border-radius: 10px;
            }
            h2 {
                text-align: center;
                color: #2c3e50;
            }
            input[type=text], select {
                width: 100%;
                padding: 10px;
                margin: 8px 0;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
            }
            input[type=submit] {
                width: 45%;
                background-color: #4CAF50;
                color: white;
                padding: 10px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }
            input[type=reset] {
                width: 45%;
                background-color: #f44336;
                color: white;
                padding: 10px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }
            .button-group {
                text-align: center;
                margin-top: 10px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Marathon Event Registration</h2>
            <form action="processMarathon.jsp" method="POST">
                <label for="icNo">IC Number:</label>
                <input type="text" id="icNo" name="icNo" required placeholder="e.g. 00010101xxxx">

                <label for="name">Full Name:</label>
                <input type="text" id="name" name="name" required placeholder="Enter your full name">

                <label for="category">Category:</label>
                <select id="category" name="category">
                    <option value="5KM Fun Run">5KM Fun Run</option>
                    <option value="10KM Competitive">10KM Competitive</option>
                    <option value="21KM Half Marathon">21KM Half Marathon</option>
                    <option value="42KM Full Marathon">42KM Full Marathon</option>
                </select>

                <div class="button-group">
                    <input type="submit" value="Register">
                    <input type="reset" value="Clear">
                </div>
            </form>
        </div>
    </body>
</html>