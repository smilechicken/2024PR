<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%-- <%
	Connection conn=null;
	
	String url="jdbc:mysql://localhost:3306/ERPDB";
	String user="root";
	String password="1234";
	
	Class.forName("com.mysql.jdbc.Driver");
	conn = DriverManager.getConnection(url,user,password);
%>  --%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
      Connection conn = null;
      try{
         String DB_URL = "jdbc:mariadb://localhost:3307/MariaDB";
         String DB_USER = "user";
         String DB_PASSWORD = "1234";
         
         Class.forName("org.mariadb.jdbc.Driver");
         conn = DriverManager.getConnection(DB_URL,DB_USER,DB_PASSWORD);
         
      } catch (SQLException ex) {
         out.println("데이터 베이스 연결 실패<br>");
         out.println("SQLException: " + ex.getMessage());
      } 
   %>
</body>
</html>