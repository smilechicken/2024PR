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
	
		String customername = request.getParameter("customername");
		String balanceaccounts = request.getParameter("balanceaccounts");
		String actualbalance = request.getParameter("actualbalance");
		String adjustedbalance = request.getParameter("adjustedbalance");
		
		
		PreparedStatement pstmt = null;
		//Statement stmt = null;
		
		/* try{ */
	/* 			String sql = "INSERT INTO Member(id,passwd,name) VALUES('"+
		id + "','" + passwd + "','" + name + "')";
				stmt = conn.createStatement();
				stmt.executeUpdate(sql); */
				String sql="insert into baladj values(?,?,?,?)";
				pstmt = conn.prepareStatement(sql);
				pstmt.setString(1, customername);
				pstmt.setString(2, balanceaccounts);
				pstmt.setString(3, actualbalance);
				pstmt.setString(4, adjustedbalance);
				pstmt.executeUpdate();
		/*  		 out.println("Member 테이블 삽입이 성공했습니다.");
		}catch (SQLException ex){
			out.println("Member 테이블 삽입이 성공했습니다.");
			out.println("SQLException: " + ex.getMessage());
		}finally {   
			 if (stmt !=null)
				stmt.close();   */
			if (pstmt !=null)
				pstmt.close();
			if (conn !=null)
				conn.close(); 
			
			response.sendRedirect("baladj.jsp");
			/* }  */
		
	
	%>
</body>
</html>