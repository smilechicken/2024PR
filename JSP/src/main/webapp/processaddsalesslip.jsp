<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@include file="dbconn.jsp" %>
	<%
		request.setCharacterEncoding("utf-8");
	
		String statementdate = request.getParameter("statementdate");
		String client = request.getParameter("client");
		String supplyvalue = request.getParameter("supplyvalue");
		String surtax = request.getParameter("surtax");
		String salesacc = request.getParameter("salesacc");
		String depositacc = request.getParameter("depositacc");
		
		
		PreparedStatement pstmt = null;
		//Statement stmt = null;
		
		/* try{ */
	/* 			String sql = "INSERT INTO Member(id,passwd,name) VALUES('"+
		id + "','" + passwd + "','" + name + "')";
				stmt = conn.createStatement();
				stmt.executeUpdate(sql); */
				String sql="insert into salesslip values(?,?,?,?,?,?)";
				pstmt = conn.prepareStatement(sql);
				pstmt.setString(1, statementdate);
				pstmt.setString(2, client);
				pstmt.setString(3, supplyvalue);
				pstmt.setString(4, surtax);
				pstmt.setString(5, salesacc);
				pstmt.setString(6, depositacc);
				pstmt.executeUpdate();
				/* out.println("Member 테이블 삽입이 성공했습니다.");
		}catch (SQLException ex){
			out.println("Member 테이블 삽입이 성공했습니다.");
			out.println("SQLException: " + ex.getMessage());
		}finally {  
			 if (stmt !=null)
				stmt.close();  */
			if (pstmt !=null)
				pstmt.close();
			if (conn !=null)
				conn.close(); 
			
			response.sendRedirect("salesslip.jsp");
			/* }  */
		
	
	%>
</body>
</html>