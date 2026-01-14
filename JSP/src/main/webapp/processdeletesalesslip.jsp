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
	
		String productId = request.getParameter("statementdate");
		
		PreparedStatement pstmt = null;
		ResultSet rs= null; 
		
		String sql = "select * from salesslip";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		
		
		
		if (rs.next()){
			sql = "delete from salesslip where s_statementdate=?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1,productId); //이거 뭐지?
			pstmt.executeQuery();
		}else
			out.println("일치하는 전표일자가 없습니다");
				  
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