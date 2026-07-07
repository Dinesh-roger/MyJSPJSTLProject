<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.text.*" isELIgnored="false"%>
    <%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert Form</title>

</head>
<body>

<sql:setDataSource 
    var="myDS" 
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/javaschema"
    user="root" 
    password="YourPassword" />
    
  <%
  String fName=request.getParameter("fName");
  String lName=request.getParameter("lName");
  String phNo=request.getParameter("phNo");
  int age=Integer.parseInt(request.getParameter("age"));
  
  String jDate=request.getParameter("jDate");
  
  SimpleDateFormat sd=new SimpleDateFormat("yyyy-MM-dd'T'hh:mm");
  
  java.sql.Date sDate=null;
  
  try
  {
	 java.util.Date uDate=sd.parse(jDate);
	 
	 sDate=new java.sql.Date(uDate.getTime());
	  
  }
  catch(ParseException pe)
  {
	  pe.printStackTrace();
  }
  %>  
    
<sql:update dataSource="${myDS}" var="n">
    insert into student(firstName,lastName,age,phonenumber,joindate) values (?,?,?,?,?)
    
    <sql:param value="<%=fName%>"/>
    <sql:param value="<%=lName%>"/>
    <sql:param value="<%=age%>"/>
      <sql:param value="<%=phNo%>"/>
    <sql:param value="<%=sDate%>"/>
</sql:update>

<H1>${n} number of records inserted</H1>
  <button  onclick="window.location.href='index.jsp'"> Go Back</button>

</body>
</html>