<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
    <%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management</title>
<style>
  body { font-family: Arial, sans-serif; margin: 0; padding: 0; }


  .top-row {
    display: flex;          

    gap: 16px;              
    padding: 20px;
     
  }

 
  .insert-section,
  .update-section,
  .delete-section {
    flex: 1;               
    border: 5px solid black;
    padding: 20px;
    border-radius: 20px;
  }

  .insert-section { background-color: #87CEEB; }
  .update-section { background-color: #90EE90; }
  .delete-section { background-color: #FFFF99; }

  .insert-section h1,
  .update-section h1,
  .delete-section h1 { text-align: center; font-size: 18px; }

  /* LIST SECTION — full width below */
  .list-section {
    background-color: orange;
    border: 4px solid black;
    padding: 20px 40px;
    text-align: center;
    width: 100%;            
    box-sizing: border-box;
    border-radius:20px; 
  }

  .list-section h1 { font-weight: bold; }

  label { display: inline-block; width: 110px; }

  input[type="text"],
  input[type="number"],
  input[type="datetime-local"],
  select { margin-bottom: 8px; }

  .field-row { margin-bottom: 6px; font-size: 14px; }
</style>

</head>
<body>

<sql:setDataSource
    var="myDS"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/javaschema"
    user="root"
    password="YourPassword" />


<sql:query dataSource="${myDS}" var="allStudents">
    SELECT id FROM student ORDER BY id
</sql:query>


<div class="top-row">
<div class="insert-section">
  <h1>Insert Student Records</h1>
  <form action="InsertStudent.jsp" method="GET">
    <div class="field-row"><label>FirstName:</label><input type="text" name="fName"/></div>
    <div class="field-row"><label>LastName:</label><input type="text" name="lName"/></div>
    <div class="field-row"><label>Phone Number:</label><input type="text" name="phNo"/></div>
    <div class="field-row"><label>Age:</label><input type="number" name="age"/></div>
    <div class="field-row"><label>Join date:</label><input type="datetime-local" name="jDate"/></div>
    <input type="submit" value="submit"/>
  </form>
</div>


<div class="update-section">
  <h1>Update Record form:</h1>
  <form action="UpdateStudent.jsp" method="GET">
    <div class="field-row">
      <label>Id:</label>
      <select name="id">
        <c:forEach var="row" items="${allStudents.rows}">
          <option value="${row.id}">${row.id}</option>
        </c:forEach>
      </select>
    </div>
    <div class="field-row">
      <label>Field:</label>
      <input type="checkbox" name="updateFirstName" value="true"/> FirstName
      &nbsp;&nbsp; Value: <input type="text" name="fName"/>
    </div>
    <div class="field-row">
      <label>Field:</label>
      <input type="checkbox" name="updateLastName" value="true"/> LastName
      &nbsp;&nbsp; Value: <input type="text" name="lName"/>
    </div>
    <div class="field-row">
      <label>Field:</label>
      <input type="checkbox" name="updatePhone" value="true"/> Phno
      &nbsp;&nbsp; Value: <input type="text" name="phNo"/>
    </div>
    <div class="field-row">
      <label>Field:</label>
      <input type="checkbox" name="updateAge" value="true"/> Age
      &nbsp;&nbsp; Value: <input type="text" name="age"/>
    </div>
    <div class="field-row">
      <label>Field:</label>
      <input type="checkbox" name="updateJoinDate" value="true"/> Join_Date
      &nbsp;&nbsp; Value: <input type="datetime-local" name="jDate"/>
    </div>
    <input type="submit" value="submit"/>
  </form>
</div>

<div class="delete-section">
  <h1>Delete Record Form:</h1>
  <form action="Delete.jsp" method="GET">
    <div class="field-row">
      <label>Id:</label>
      <select name="id">
        <c:forEach var="row" items="${allStudents.rows}">
          <option value="${row.id}">${row.id}</option>
        </c:forEach>
      </select>
    </div>
    <input type="submit" value="submit"/>
  </form>
</div>
</div>



<div class="list-section">
  <h1>Please click the below button to get all Students:</h1>
  <form action="ListStudents.jsp" method="GET">
    <input type="submit" value="click"/>
  </form>
</div>



</body>
</html>
