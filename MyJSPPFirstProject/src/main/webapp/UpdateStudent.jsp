<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.text.*" isELIgnored="false"%>
    <%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>
</head>
<body>

<sql:setDataSource
    var="myDS"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/javaschema"
    user="root"
    password="YourPassword" />

<%
  String id       = request.getParameter("id");

  // Only read values for checked fields
  String updateFirstName = request.getParameter("updateFirstName");
  String updateLastName  = request.getParameter("updateLastName");
  String updatePhone     = request.getParameter("updatePhone");
  String updateAge       = request.getParameter("updateAge");
  String updateJoinDate  = request.getParameter("updateJoinDate");

  String fName = (updateFirstName != null) ? request.getParameter("fName") : null;
  String lName = (updateLastName  != null) ? request.getParameter("lName") : null;
  String phNo  = (updatePhone     != null) ? request.getParameter("phNo")  : null;
  String age = (updateAge    != null) ? request.getParameter("age")  : null;
  
 

  java.sql.Date sDate = null;
  if (updateJoinDate != null) {
      String jDate = request.getParameter("jDate");
    
          SimpleDateFormat sd = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
          try {
              java.util.Date uDate = sd.parse(jDate);
              sDate = new java.sql.Date(uDate.getTime());
          } catch(ParseException pe) { pe.printStackTrace(); }
      }
  

  // Build dynamic UPDATE SQL for only checked fields
  StringBuilder sql = new StringBuilder("UPDATE student SET ");
  java.util.List<String> parts = new java.util.ArrayList<>();
  if (fName != null)  parts.add("firstName=?");
  if (lName != null)  parts.add("lastName=?");
  if (age   != null)  parts.add("age=?");
  if (phNo  != null)  parts.add("phonenumber=?");
  if (sDate != null)  parts.add("joindate=?");

  if (parts.isEmpty()) {
%>
  <h2>No fields were selected for update. Please go back and check at least one field.</h2>
  <a href="index.jsp">Go Back</a>
<%
  } else {
    for (int i = 0; i < parts.size(); i++) {
        if (i > 0) sql.append(", ");
        sql.append(parts.get(i));
    }
    sql.append(" WHERE id=?");
    request.setAttribute("dynamicSQL", sql.toString());
    request.setAttribute("fName", fName);
    request.setAttribute("lName", lName);
    request.setAttribute("age",   age);
    request.setAttribute("phNo",  phNo);
    request.setAttribute("sDate", sDate);
    request.setAttribute("id",    id);
  }
%>

<c:if test="${not empty dynamicSQL}">
  <sql:update dataSource="${myDS}" var="n" sql="${dynamicSQL}">
    <c:if test="${not empty fName}"><sql:param value="${fName}"/></c:if>
    <c:if test="${not empty lName}"><sql:param value="${lName}"/></c:if>
    <c:if test="${not empty age}"><sql:param value="${age}"/></c:if>
    <c:if test="${not empty phNo}"><sql:param value="${phNo}"/></c:if>
    <c:if test="${not empty sDate}"><sql:param value="${sDate}"/></c:if>
    <sql:param value="${id}"/>
  </sql:update>
  <h1>${n} number of records updated</h1>
  <a href="index.jsp">Go Back</a>
</c:if>

</body>
</html>
