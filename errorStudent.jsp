<%-- 
    Document   : errorStudent
    Author     : iffah
--%>

<%@ page isErrorPage="true" %>

Error:
<%= request.getParameter("msg")%>