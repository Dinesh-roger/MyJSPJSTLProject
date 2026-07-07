<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.text.*" isELIgnored="false"%>
    <%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Student</title>
</head>
<body>

<sql:setDataSource
    var="myDS"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/javaschema"
    user="root"
    password="YourPassword" />

<%
  String id = request.getParameter("id");
  if (id == null || id.trim().isEmpty()) {
%>
  <h2>Error: No ID provided. Please go back and select an ID to delete.</h2>
  <a href="index.jsp">Go Back</a>
<%
  } else {
    request.setAttribute("deleteId", id);
  }
%>

<c:if test="${not empty deleteId}">
  <sql:update dataSource="${myDS}" var="n">
      DELETE FROM student WHERE id=?
      <sql:param value="${deleteId}"/>
  </sql:update>
  <h1>${n} number of records deleted</h1>
  <a href="index.jsp">Go Back</a>
</c:if>

</body>
</html>
