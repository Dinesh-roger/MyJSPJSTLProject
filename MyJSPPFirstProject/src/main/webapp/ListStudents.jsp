<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
    <%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
table 
{
width:100%;
border:2px solid red;

}
th,td 
{
width:20px;
border:2px solid red;
text-align:center;
padding:10px 0px 10px 0px;

}


.btn-back
{ 


text-align: center;
margin-top: 10px;

   


}
.btn-back1
{
width:150px;  
height:50px;
font-size: 18px;
border-radius:30px;
background-color: #87CEEB;
cursor:pointer;
color:red;

}

</style>

</head>
<body>

<sql:setDataSource 
    var="myDS" 
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/javaschema"
    user="root" 
    password="YourPassword" />
<sql:query dataSource="${myDS}" var="student">
    SELECT * from student
</sql:query>
<H1>Following are the list of students:</H1>
<table>
<tr><th>Id</th><th>FirstName</th><th>LastName</th><th>Age</th><th>Phone Number</th><th>Join Date</th></tr>

<c:forEach var="row" items="${student.rows}">
<tr><td>${row.id}</td><td>${row.firstName}</td><td>${row.lastName}</td><td>${row.age}</td><td>${row.phonenumber}</td><td>${row.joindate}</td></tr>
</c:forEach>


</table>
<div class="btn-back">

<button class="btn-back1"  onclick="window.location.href='index.jsp'"> Go Back</button>
</div>
</body>
</html>