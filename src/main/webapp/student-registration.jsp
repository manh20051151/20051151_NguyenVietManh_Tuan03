<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Registration Form</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container py-4">
    <h3 class="text-center mb-4">Student Registration Form</h3>

    <form action="${pageContext.request.contextPath}/student" method="post" class="needs-validation" novalidate>
        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label" for="firstName">First Name</label>
                <input type="text" class="form-control" id="firstName" name="firstName" required>
            </div>
            <div class="col-md-6">
                <label class="form-label" for="lastName">Last Name</label>
                <input type="text" class="form-control" id="lastName" name="lastName" required>
            </div>

            <div class="col-md-12">
                <label class="form-label" for="dateOfBirth">Date of Birth</label>
                <input type="date" class="form-control" id="dateOfBirth" name="dateOfBirth" required>
            </div>

            <div class="col-md-6">
                <label class="form-label" for="email">Email</label>
                <input type="email" class="form-control" id="email" name="email" required>
            </div>
            <div class="col-md-6">
                <label class="form-label" for="mobile">Mobile</label>
                <input type="tel" class="form-control" id="mobile" name="mobile">
            </div>

            <div class="col-md-12">
                <label class="form-label d-block">Gender</label>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" id="male" name="gender" value="true" required>
                    <label class="form-check-label" for="male">Male</label>
                </div>
                <div class="form-check form-check-inline">
                    <input class="form-check-input" type="radio" id="female" name="gender" value="false" required>
                    <label class="form-check-label" for="female">Female</label>
                </div>
            </div>

            <div class="col-12">
                <label class="form-label" for="address">Address</label>
                <textarea class="form-control" id="address" name="address" rows="3"></textarea>
            </div>

            <div class="col-md-6">
                <label class="form-label" for="city">City</label>
                <input type="text" class="form-control" id="city" name="city">
            </div>
            <div class="col-md-6">
                <label class="form-label" for="pin">Pin Code</label>
                <input type="text" class="form-control" id="pin" name="pin">
            </div>
            <div class="col-md-6">
                <label class="form-label" for="state">State</label>
                <input type="text" class="form-control" id="state" name="state">
            </div>
            <div class="col-md-6">
                <label class="form-label" for="country">Country</label>
                <input type="text" class="form-control" id="country" name="country">
            </div>

            <div class="col-12">
                <label class="form-label d-block">Hobbies</label>
                <div class="row g-2">
                    <div class="col-auto form-check">
                        <input class="form-check-input" type="checkbox" id="hobbyDrawing" name="hobbies" value="Drawing">
                        <label class="form-check-label" for="hobbyDrawing">Drawing</label>
                    </div>
                    <div class="col-auto form-check">
                        <input class="form-check-input" type="checkbox" id="hobbySinging" name="hobbies" value="Singing">
                        <label class="form-check-label" for="hobbySinging">Singing</label>
                    </div>
                    <div class="col-auto form-check">
                        <input class="form-check-input" type="checkbox" id="hobbyDancing" name="hobbies" value="Dancing">
                        <label class="form-check-label" for="hobbyDancing">Dancing</label>
                    </div>
                    <div class="col-auto form-check">
                        <input class="form-check-input" type="checkbox" id="hobbySketching" name="hobbies" value="Sketching">
                        <label class="form-check-label" for="hobbySketching">Sketching</label>
                    </div>
                    <div class="col-auto form-check">
                        <input class="form-check-input" type="checkbox" id="hobbyOthers" name="hobbies" value="Others">
                        <label class="form-check-label" for="hobbyOthers">Others</label>
                    </div>
                </div>
            </div>

            <div class="col-12">
                <label class="form-label d-block">Qualification</label>
                <div class="table-responsive">
                    <table class="table table-bordered align-middle mb-0">
                        <thead>
                        <tr>
                            <th style="width: 8rem;">SL.No</th>
                            <th>Examination</th>
                            <th>Board</th>
                            <th>Percentage</th>
                            <th>Year of Passing</th>
                        </tr>
                        </thead>
                        <tbody>
                        <tr>
                            <td>1</td>
                            <td>Class X</td>
                            <td><input type="text" class="form-control" name="board10"></td>
                            <td><input type="text" class="form-control" name="percentage10"></td>
                            <td><input type="text" class="form-control" name="yop10"></td>
                        </tr>
                        <tr>
                            <td>2</td>
                            <td>Class XII</td>
                            <td><input type="text" class="form-control" name="board12"></td>
                            <td><input type="text" class="form-control" name="percentage12"></td>
                            <td><input type="text" class="form-control" name="yop12"></td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="col-12">
                <label class="form-label d-block">Course applies for</label>
                <div class="row g-2">
                    <div class="col-auto form-check">
                        <input class="form-check-input" type="radio" id="courseBCA" name="course" value="BCA">
                        <label class="form-check-label" for="courseBCA">BCA</label>
                    </div>
                    <div class="col-auto form-check">
                        <input class="form-check-input" type="radio" id="courseBCom" name="course" value="B.Com">
                        <label class="form-check-label" for="courseBCom">B.Com</label>
                    </div>
                    <div class="col-auto form-check">
                        <input class="form-check-input" type="radio" id="courseBSc" name="course" value="B.Sc">
                        <label class="form-check-label" for="courseBSc">B.Sc</label>
                    </div>
                    <div class="col-auto form-check">
                        <input class="form-check-input" type="radio" id="courseBA" name="course" value="B.A">
                        <label class="form-check-label" for="courseBA">B.A</label>
                    </div>
                </div>
            </div>

            <div class="col-12 d-flex gap-2 mt-3">
                <button type="submit" class="btn btn-primary">Submit</button>
                <button type="reset" class="btn btn-secondary">Reset</button>
            </div>
        </div>
    </form>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
