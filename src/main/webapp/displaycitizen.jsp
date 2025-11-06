<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Citizen Details</title>
</head>
<body>

<h2>Citizen Details</h2>

<table border="1">
    <tr>
        <th>Aadhaar No</th>
        <td><c:out value="${citizen.aadhaarno}"/></td>
    </tr>
    <tr>
        <th>Name</th>
        <td><c:out value="${citizen.name}"/></td>
    </tr>
    <tr>
        <th>Gender</th>
        <td><c:out value="${citizen.gender}"/></td>
    </tr>
    <tr>
        <th>Address</th>
        <td><c:out value="${citizen.address}"/></td>
    </tr>
    <tr>
        <th>Phone Number</th>
        <td><c:out value="${citizen.phno}"/></td>
    </tr>
    <tr>
        <th>Constituency</th>
        <td><c:out value="${citizen.constituency}"/></td>
    </tr>
    <tr>
        <th>Email</th>
        <td><c:out value="${citizen.email}"/></td>
    </tr>
    <tr>
        <th>Password</th>
        <td><c:out value="${citizen.password}"/></td>
    </tr>
    <tr>
        <th>Image</th>
        <td><img src="data:image/jpeg;base64,<c:out value="${citizen.image}" />" width="100px" height="100px"/></td>
    </tr>
</table>

</body>
</html>
