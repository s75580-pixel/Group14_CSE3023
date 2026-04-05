<%-- 
    Document   : greeting.jsp
    Created on : Mar 31, 2026, 11:28:48 PM
    Author     : Admin
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta http-equiv="refresh" content="5">
    <title>Greeting Page</title>
    <style>
        body { font-family: sans-serif; text-align: center; margin-top: 50px; }
        .timestamp { color: #666; font-style: italic; }
    </style>
</head>
<body>

    <%-- Retrieve the attribute set by the Servlet --%>
    <% String displayName = (String) request.getAttribute("userName"); %>

    <h1>Hello, <%= displayName %>!</h1>

    <p class="timestamp">
        Current Date and Time: <strong><%= new Date().toString() %></strong>
    </p>

    <p><small>(This page refreshes every 5 seconds to update the time)</small></p>

</body>
</html>