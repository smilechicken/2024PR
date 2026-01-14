<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<meta name="description" content="">
<meta name="author" content="">

<title>N coffee factory</title>

<!-- Custom fonts for this template-->
<link href="vendor/fontawesome-free/css/all.min.css" rel="stylesheet"
	type="text/css">
<link
	href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i"
	rel="stylesheet">

<!-- Custom styles for this template-->
<link rel="stylesheet" type="text/css"
	href="${pageContext.request.contextPath}/resources/css/sb-admin-2.min.css">
<!-- <link href="css/sb-admin-2.min.css" rel="stylesheet"> -->


</head>
<body>
	<%@ include file="sidebar.jsp"%>
	<%@ include file="dbconn.jsp"%>
	
	<!-- <div id="wrapper"> -->
	<div id="content-wrapper" class="d-flex flex-column">
	<div id="content">
	<div class="container-fluid">
		<!-- DataTales Example -->
		<div class="card shadow mb-4">
			<div class="card-header py-3">
				<h6 class="m-0 font-weight-bold text-primary">카드등록 입력란</h6>
			</div>
			<div class="card-body">
				<div class="table-responsive">
					<table class="table table-bordered" id="dataTable" width="100%"
						cellspacing="0">
						<form method="post" action="processaddcardreg.jsp"id="addForm">
							<thead>
								<tr>
									<th>카드명</th>
									<th>카드구분</th>
									<th>결제계좌</th>
									<th>회계계정</th>
								</tr>
							</thead>

							<tbody>
								<tr>
									<td><input type="text" name="cardname"></td>
									<td><input type="radio" name="cardcla" value="체크카드">체크카드<input
										type="radio" name="cardcla" value="신용카드">신용카드</td>
									<!-- <input type="radio" name="banana" value="바나나">바나나 -->
									<td><input type="text" name="paymentacc"></td>
									<td><input type="text" name="accacc"></td>
								</tr>
										
							</tbody>


							<tfoot>
								<tr>
									<td><input type="submit" value="전송"class="btn btn-submit">
									<button type="button" class="btn btn-submit" onclick="deleteAction()">삭제</button></td>
								</tr>
							</form>
							</tfoot>
					</table>
				</div>
			</div>
		</div>

				<div class="card shadow mb-4">
					<div class="card-header py-3">
						<h6 class="m-0 font-weight-bold text-primary">등록된 카드</h6>
					</div>
					<div class="card-body">
						<div class="table-responsive">
							<table class="table table-bordered" id="dataTable" width="100%"
								cellspacing="0">
								<tbody>
									<%
									PreparedStatement pstmt = null;
									ResultSet rs = null;
									String sql = "select * from cardreg";
									pstmt = conn.prepareStatement(sql);
									rs = pstmt.executeQuery();
									while (rs.next()) {
									%>
									<!-- <tr> 문제가 생김 이제까지 상품등록할때 하나씩 등록했는데 두개이상의 상품을 한꺼번에 하는것은 안 배움  
                                            <td><input type="text" name="cardname"></td>
                                            <td><input type="radio" name="cardcla" value="checkcard">체크카드<input type="radio" name="cardcla" value="creditcard">신용카드</td>
                                            <input type="radio" name="banana" value="바나나">바나나
                                            <td><input type="text" name="paymentacc"></td>   
                                            <td><input type="text" name="accacc"></td>                                    
                                        </tr> -->
									<tr>
										<td><%=rs.getString("c_cardname")%></td>
										<td><%=rs.getString("c_cardcla")%></td>
										<td><%=rs.getString("c_paymentacc")%></td>
										<td><%=rs.getString("c_accacc")%></td>
									</tr>

									<%
									}
									if (rs != null)
									rs.close();
									if (pstmt != null)
									pstmt.close();
									if (conn != null)
									conn.close();
									%>
									<!-- <tr>
                                           <td>법인신용카드-214</td>
                                            <td><input type="radio" name="banana" value="바나나">체크카드<input type="radio" name="banana" value="바나나">신용카드</td>
                                            <input type="radio" name="banana" value="바나나">바나나
                                            <td>기업은행-577</td>
                                            <td>즉시지급</td>
                                        </tr> -->
								</tbody>
							</table>
						</div>
					</div>
				</div>
	</div>
	</div>
	<footer class="sticky-footer bg-white">
		<div class="container my-auto">
			<div class="copyright text-center my-auto">
				<span>Copyright &copy; Your Website 2021</span>
			</div>
		</div>
	</footer>
	<!-- 이 footer클래스가 div한개 위로 올라가면 card body부분 바로 밑에 생
	기고 현재 위치는 맨 밑에 생성되게해준다 -->
	<!-- </div> -->
	<!-- End of Content Wrapper -->
	</div>
	<!-- End of Wrapper -->
	<!-- Scroll to Top Button-->
	<a class="scroll-to-top rounded" href="#page-top"> <i
		class="fas fa-angle-up"></i>
	</a>

	<!-- Logout Modal-->
	<div class="modal fade" id="logoutModal" tabindex="-1" role="dialog"
		aria-labelledby="exampleModalLabel" aria-hidden="true">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="exampleModalLabel">Ready to Leave?</h5>
					<button class="close" type="button" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">×</span>
					</button>
				</div>
				<div class="modal-body">Select "Logout" below if you are ready
					to end your current session.</div>
				<div class="modal-footer">
					<button class="btn btn-secondary" type="button"
						data-dismiss="modal">Cancel</button>
					<a class="btn btn-primary" href="login.html">Logout</a>
				</div>
			</div>
		</div>
	</div>
	<script>
	function deleteAction() {
		document.getElementById("addForm").action = "processdeletecardreg.jsp";
		document.getElementById("addForm").submit();
	}
	</script>
	<!-- Bootstrap core JavaScript-->
	<script src="resources/vendor/jquery/jquery.min.js"></script>
	<script src="resources/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
	<script src="resources/vendor/jquery-easing/jquery.easing.min.js"></script>
	<script src="resources/js/sb-admin-2.min.js"></script>
	<script src="resources/vendor/chart.js/Chart.min.js"></script>
	<script src="resources/js/demo/chart-area-demo.js"></script>
	<script src="resources/js/demo/chart-pie-demo.js"></script>

</body>
</html>