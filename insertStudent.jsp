<%-- 
    Document   : insertStudent
    Author     : iffah
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Insert Student</title>
    </head>
    <body>
        <h2>Register New Student</h2>
        <form action="processStudent.jsp" method="post">
            <%-- Nama diganti ke 'stuno' supaya sepadan dengan Book.java --%>
            Student ID: 
            <input type="text" name="stuno" 
                   pattern="[A-Z]{2}[0-9]{4}" 
                   title="Format: 2 huruf besar + 4 nombor (contoh: AB1234)" 
                   required><br><br>

            Name: 
            <input type="text" name="stuname" required><br><br>

            Program: 
            <select name="stuprogram">
                <option>Diploma IT</option>
                <option>Degree CS</option>
                <option>Software Engineering</option>
                <option>BSc with IM</option>
                <option>BSc in Robotics</option>
            </select><br><br>

            Address: 
            <input type="text" name="address"><br><br>

            <input type="submit" value="Submit">
            <input type="reset" value="Cancel">
        </form>
    </body>
</html>