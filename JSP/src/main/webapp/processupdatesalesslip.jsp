<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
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
		ResultSet rs= null;
		
		String sql = "select * from salesslip where s_statementdate=?";
		pstmt = conn.prepareStatement(sql);
		pstmt.setString(1,statementdate);
		rs = pstmt.executeQuery();
		//Statement stmt = null;
		
		/* try{ */
	/* 			String sql = "INSERT INTO Member(id,passwd,name) VALUES('"+
		id + "','" + passwd + "','" + name + "')";
				stmt = conn.createStatement();
				stmt.executeUpdate(sql); */
		while(rs.next()){
				sql="UPDATE salesslip SET s_client=?, s_supplyvalue=?, s_surtax=?, ";
				sql+="s_salesacc=?, s_depositacc=? WHERE s_statementdate=?" ;
				pstmt = conn.prepareStatement(sql);
				
				pstmt.setString(1, client);
				pstmt.setString(2, supplyvalue);
				pstmt.setString(3, surtax);
				pstmt.setString(4, salesacc);
				pstmt.setString(5, depositacc);
				pstmt.setString(6, statementdate);
				pstmt.executeUpdate();
		}
		  
			if(rs != null)
				rs.close();
			if (pstmt !=null)
				pstmt.close();
			if (conn !=null)
				conn.close(); 
			
			response.sendRedirect("salesslip.jsp");
			/* }  */
		
	
	%>
</body>
</html>