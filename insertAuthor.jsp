<%-- 
    Document   : insertAuthor
    Author     : iffah
--%>

<html>
<body>
    <h2>Register New Author</h2>
    <form action="processAuthor.jsp" method="POST">
        Author No: <input type="text" name="authno"><br>
        Name: <input type="text" name="name"><br>
        Address: <input type="text" name="address"><br>
        City: <input type="text" name="city"><br>
        State: <input type="text" name="state"><br>
        Zip: <select name="zip">
                <option value="50000">50000</option>
                <option value="60000">60000</option>
             </select><br>
        <input type="submit" value="Submit">
        <input type="reset" value="Cancel">
    </form>
</body>
</html>