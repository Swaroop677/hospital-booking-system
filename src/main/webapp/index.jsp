<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- 
    index.jsp - Entry point of the application.
    Redirects the user to the Home servlet which loads data
    and forwards to the actual home page.
--%>
<% response.sendRedirect(request.getContextPath() + "/home"); %>
