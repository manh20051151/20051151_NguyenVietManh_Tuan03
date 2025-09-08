<%--
  Created by IntelliJ IDEA.
  User: Student
  Date: 9/8/2025
  Time: 8:40 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<h1>Account List</h1>
<table border="1">
    <thead>
    <tr>
        <th>ID</th>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Email</th>
        <th>Date of Birth</th>
        <th>Gender</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="account" items="${ACCOUNTS}">
        <tr>
            <td>${account.id}</td>
            <td>${account.firstName}</td>
            <td>${account.lastName}</td>
            <td>${account.email}</td>
            <td>${account.dateOfBirth}</td>
            <td>
                <c:choose>
                    <c:when test="${account.gender}">Male</c:when>
                    <c:otherwise>Female</c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</body>
</html>
