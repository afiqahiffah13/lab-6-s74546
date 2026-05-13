<%-- 
    Document   : processMarathon
    Created on : 13 May 2026, 7:23:25 pm
    Author     : iffah
--%>

<%@page import="lab6.com.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%-- Langkah 10: Instantiate object Marathon --%>
<jsp:useBean id="mBean" class="lab6.com.Marathon" />
<jsp:setProperty name="mBean" property="*" />

<!DOCTYPE html>
<html>
    <head><title>Processing Registration</title></head>
    <body>
        <%
            // Langkah 11: Invoke object untuk inserting record
            MarathonDAO dao = new MarathonDAO();
            int status = dao.addMarathon(mBean);

            if (status > 0) {
                out.println("<h2 style='color:green;'>Registration Successful!</h2>");
                out.println("IC No: " + mBean.getIcNo() + "<br>");
                out.println("Name: " + mBean.getName() + "<br>");
                out.println("Category: " + mBean.getCategory());
            } else {
                out.println("<h2 style='color:red;'>Registration Failed.</h2>");
            }
        %>
        <br><a href="registerMarathon.jsp">Back to Form</a>
    </body>
</html>
