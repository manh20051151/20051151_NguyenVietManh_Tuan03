<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container py-4">
    <h3 class="text-center mb-4">Submitted Student Details</h3>

    <div class="card">
        <div class="card-body">
            <div class="row g-3">
                <div class="col-md-6"><strong>First Name:</strong> ${student.firstName}</div>
                <div class="col-md-6"><strong>Last Name:</strong> ${student.lastName}</div>
                <div class="col-md-6"><strong>Date of Birth:</strong> ${student.dateOfBirth}</div>
                <div class="col-md-6"><strong>Email:</strong> ${student.email}</div>
                <div class="col-md-6"><strong>Mobile:</strong> ${student.mobile}</div>
                <div class="col-md-6"><strong>Gender:</strong> ${student.gender ? 'Male' : 'Female'}</div>
                <div class="col-md-12"><strong>Address:</strong> ${student.address}</div>
                <div class="col-md-6"><strong>City:</strong> ${student.city}</div>
                <div class="col-md-6"><strong>Pin:</strong> ${student.pin}</div>
                <div class="col-md-6"><strong>State:</strong> ${student.state}</div>
                <div class="col-md-6"><strong>Country:</strong> ${student.country}</div>
                <div class="col-md-12"><strong>Hobbies:</strong> ${student.hobbies != null ? fn:join(student.hobbies, ', ') : ''}</div>
            </div>
            <hr/>
            <div class="row g-3">
                <div class="col-md-4"><strong>Board (X):</strong> ${student.board10}</div>
                <div class="col-md-4"><strong>Percentage (X):</strong> ${student.percentage10}</div>
                <div class="col-md-4"><strong>Year of Passing (X):</strong> ${student.yop10}</div>
                <div class="col-md-4"><strong>Board (XII):</strong> ${student.board12}</div>
                <div class="col-md-4"><strong>Percentage (XII):</strong> ${student.percentage12}</div>
                <div class="col-md-4"><strong>Year of Passing (XII):</strong> ${student.yop12}</div>
            </div>
            <hr/>
            <div><strong>Course:</strong> ${student.course}</div>
        </div>
    </div>

    <div class="mt-3">
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/student-registration.jsp">Back</a>
    </div>
</div>
</body>
</html>
