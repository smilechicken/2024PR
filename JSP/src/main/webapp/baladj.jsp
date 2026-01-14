<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="">
    <meta name="author" content="">

    <title>N coffee factory</title>

    <!-- Custom fonts for this template-->
    <link href="vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link
        href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i"
        rel="stylesheet">

    <!-- Custom styles for this template-->
<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/resources/css/sb-admin-2.min.css">
<!-- <link href="css/sb-admin-2.min.css" rel="stylesheet"> -->

<!-- <script>
	function chk(op) { // op라는 매개변수로 +나 -를 받아오도록 함
		var a = document.f1.a;
		var b = document.f1.b;
		if (a.value.trim() == '') {
			alert('A값을 입력하세요');
			return;} // 공백문자 인식불가를 위한 trim으로 제거
		if (b.value.trim() == '') {
			alert('B값을 입력하세요');
			return;}
		var numA = parseInt(a.value);
		var numB = parseInt(b.value);
		if (op == '+') {
			document.f1.result.value = numA + numB;}
		else if (op == '-') {
			document.f1.result.value = numA - numB;}
	}
</script> -->
<script>
	function autoCal(){
			var a=document.getElementById('balanceaccounts');
			var b=document.getElementById('actualbalance');
			
			var numA = parseInt(a.value);
			var numB = parseInt(b.value);
			
			if (!isNaN(numA) && !isNaN(numB)) {
				document.getElementById('adjustedbalance').value = numA - numB;
			} else {
				document.getElementById('adjustedbalance').value = '';
			}
	}
</script>     
</head>
<body>
<%@ include file="sidebar.jsp" %>
<%@ include file="dbconn.jsp"%>
<div id="content-wrapper" class="d-flex flex-column">
<div id="content">
<div class="container-fluid">

                  
                    <!-- DataTales Example -->
                    <div class="card shadow mb-4">
                        <div class="card-header py-3">
                            <h6 class="m-0 font-weight-bold text-primary">잔액조정 입력란</h6>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                                	<form method="post" action="processaddbaladj.jsp">
                                    <thead>
                                        <tr>
                                            <th>거래처명</th>
                                            <th>장부잔액</th>
                                            <th>실잔액</th>
                                            <th>조정잔액</th>
                                        </tr>
                                    </thead>
                                    <!-- <tfoot>
                                        <tr>
                                            <th>거래처명</th>
                                            <th>장부잔액</th>
                                            <th>실잔액</th>
                                            <th>조정잔액</th>
                                        </tr>
                                    </tfoot> -->
                                    <tbody>
                                        <tr>
                                        
                                            <td><input type="text" name="customername" id="customername"></td>
                                            <td><input type="text" name="balanceaccounts"id="balanceaccounts" oninput="autoCal()"></td>
                                            <td><input type="text" name="actualbalance"id="actualbalance" oninput="autoCal()"></td>
                                            <td><input type="text" name="adjustedbalance"id="adjustedbalance" readonly></td>
                                             
                                          
                                        </tr>
                                        	<td><input type="submit" value="전송"></td>
                                        <tr>
                                        </tr>
                                      <!--   <tr>
                                            <td>국민은행-234</td>
                                            <td>430000</td>
                                            <td>110000</td>
                                            <td>320000</td>
                                        </tr>
                                        <tr>
                                            <td>기업은행-123</td>
                                            <td>123213</td>
                                            <td>111113</td>
                                            <td>12100</td>
                                        </tr>    -->                      
                                  		
                                    </tbody>
                                    
									</form>
                                </table>
                            </div>
                        </div>
                    </div>

				<div class="card shadow mb-4">
					<div class="card-header py-3">
						<h6 class="m-0 font-weight-bold text-primary">잔액조정결과</h6>
					</div>
					<div class="card-body">
						<div class="table-responsive">
							<table class="table table-bordered" id="dataTable" width="100%"
								cellspacing="0">
								<tbody>
									<%
									PreparedStatement pstmt = null;
									ResultSet rs = null;
									String sql = "select * from baladj";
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
										<td><%=rs.getString("b_customername")%></td>
										<td><%=rs.getString("b_balanceaccounts")%></td>
										<td><%=rs.getString("b_actualbalance")%></td>
										<td><%=rs.getString("b_adjustedbalance")%></td>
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

	
		<!-- <form name="f1">
			A:<input type="text" name="a" id="a" /><br /> B:<input type="text" name="b" id="b" /><br /> 
				RESULT:<input type="text" name="result"
				id="result" /><br /> <input type="button" value="+"
				onclick="chk('+')" /> <input type="button" value="-"
				onclick="chk('-')" />
		</form> -->
	
	
	

</div>
	<footer class="sticky-footer bg-white">
		<div class="container my-auto">
			<div class="copyright text-center my-auto">
				<span>Copyright &copy; Your Website 2021</span>
			</div>
		</div>
	</footer>
</div>

	<!-- Scroll to Top Button-->
    <a class="scroll-to-top rounded" href="#page-top">
        <i class="fas fa-angle-up"></i>
    </a>

    <!-- Logout Modal-->
    <div class="modal fade" id="logoutModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel"
        aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Ready to Leave?</h5>
                    <button class="close" type="button" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">×</span>
                    </button>
                </div>
                <div class="modal-body">Select "Logout" below if you are ready to end your current session.</div>
                <div class="modal-footer">
                    <button class="btn btn-secondary" type="button" data-dismiss="modal">Cancel</button>
                    <a class="btn btn-primary" href="login.html">Logout</a>
                </div>
            </div>
        </div>
    </div>
    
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