<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Murach's Java Servlets and JSP</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>

<c:if test="${sqlStatement == null}">
    <c:set var="sqlStatement" value='select * from "User"' />
</c:if>

<div class="container">
    <h1>The SQL Gateway</h1>
    <p>Enter an SQL statement and click the Execute button.</p>
    <p><b>Table name:</b> <code>"User"</code> (must use quotes)</p>
    <p><b>Columns of User:</b> UserID, Email, FirstName, LastName </p>

    <form action="sqlGateway" method="post" class="sql-form">
        <label for="sqlStatement"><b>SQL statement:</b></label><br>
        <textarea id="sqlStatement" name="sqlStatement" class="sql-textarea">${sqlStatement}</textarea>
        <br>
        <input type="submit" value="Execute" class="sql-btn">
    </form>

    <p><b>SQL result:</b></p>
    <div class="sql-result">
        ${sqlResult}
    </div>
</div>

</body>
</html>
