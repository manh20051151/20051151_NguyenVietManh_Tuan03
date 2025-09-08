<%--
  Created by IntelliJ IDEA.
  User: Student
  Date: 9/8/2025
  Time: 8:09 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<h1>Register</h1>
<form action="${pageContext.request.contextPath}/registerform" method="post">
    <label for="firstName">First Name:</label>
    <input type="text" id="firstName" name="firstName" required><br><br>

    <label for="lastName">Last Name:</label>
    <input type="text" id="lastName" name="lastName" required><br><br>

    <label for="email">Email:</label>
    <input type="email" id="email" name="email" required><br><br>

    <label for="password">Password:</label>
    <input type="password" id="password" name="password" required><br><br>

    <label for="dateOfBirth">Date of Birth:</label>
    <input type="date" id="dateOfBirth" name="dateOfBirth" required><br><br>

    <label>Gender:</label>
    <input type="radio" id="male" name="gender" value="true" required>
    <label for="male">Male</label>
    <input type="radio" id="female" name="gender" value="false" required>
    <label for="female">Female</label><br><br>

    <button type="submit">Register</button>
</form>
</body>
</html>
