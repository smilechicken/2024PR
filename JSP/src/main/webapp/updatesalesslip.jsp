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

<script>
	function autoCal(){
			var a=document.getElementById('supplyvalue');
			/* var b=document.getElementById('actualbalance'); */
			
			var numA = parseInt(a.value);
			/* var numB = parseInt(b.value); */
			
			if (!isNaN(numA)) {
				document.getElementById('surtax').value = numA / 10;
			} else {
				document.getElementById('surtax').value = '';
			}
	}
</script>  
</head>
<body>
<%@ include file="sidebar.jsp" %>
<%@ include file="dbconn.jsp"%>
<%
				String productId = request.getParameter("statementdate");
	
				PreparedStatement pstmt = null;
				ResultSet rs = null;
				
				String sql = "select * from salesslip where s_statementdate =?";
				pstmt = conn.prepareStatement(sql);
				pstmt.setString(1,productId);
				rs = pstmt.executeQuery();
				while (rs.next()){
	%>
<div id="content-wrapper" class="d-flex flex-column">
<div id="content">
<div class="container-fluid">

                  
                    <!-- DataTales Example -->
				<div class="card shadow mb-4">
					<div class="card-header py-3">
						<h6 class="m-0 font-weight-bold text-primary">DataTables
							Example</h6>
					</div>
					<div class="card-body">
						<div class="table-responsive">
							<table class="table table-bordered" id="dataTable" width="100%"
								cellspacing="0">
								<form method="post" action="processaddsalesslip.jsp" id="addForm">
									<thead>
										<tr>
											<th>전표일자</th>
											<th>거래처</th>
											<th>공급가액</th>
											<th>부가세</th>
											<th>매출계정</th>
											<th>입금계좌</th>
										</tr>
									</thead>
									<!-- <tfoot>
                                        <tr>
                                            <th>거래처명</th>
                                            <th>장부잔액</th>
                                            <th>실잔액</th>
                                            <th>조정잔액</th>
                                        </tr>
                                         <input type="date" name="schedule" min="2022-04-01" max="2022-04-30" />
                                    </tfoot> -->
									<tbody>
										<tr>
											<td><input type="date" name="statementdate"
												min="2022-01-01" max="2023-12-31" value="<%=rs.getString("s_statementdate") %>"></td>
											<td><input type="text" name="client" value="<%=rs.getString("s_client") %>"></td>
											<td><input type="text" name="supplyvalue"
												id="supplyvalue" oninput="autoCal()"value="<%=rs.getString("s_supplyvalue") %>"></td>
											<td><input type="text" name="surtax" id="surtax"
												readonly value="<%=rs.getString("s_surtax") %>"></td>
											<td><input type="text" name="salesacc"value="<%=rs.getString("s_salesacc") %>"></td>
											<td><input type="text" name="depositacc"value="<%=rs.getString("s_depositacc") %>"></td>
										</tr>
									<!-- 	<tr>
											<td>2021/1/1</td>
											<td>스타벅스</td>
											<td>1000000</td>
											<td>100000</td>
											<td>외상매출금</td>
											<td>ibk통장-412</td>
										</tr>
										<tr>
											<td>2021/10/6</td>
											<td>블루 보틀 커피</td>
											<td>990000</td>
											<td>99000</td>
											<td>현금</td>
											<td>하나은행통장-431</td>
										</tr>
										<tr>
											<td>2021/7/5</td>
											<td>스티빈스</td>
											<td>3300000</td>
											<td>330000</td>
											<td>계좌</td>
											<td>국민은행통장-124</td>
										</tr> -->
										  <%-- <tr>
											<td><%=rs.getString("s_statementdate")%></td>
											<td><%=rs.getString("s_client")%></td>
											<td><%=rs.getString("s_supplyvalue")%></td>
											<td><%=rs.getString("s_surtax")%></td>
											<td><%=rs.getString("s_salesacc")%></td>
											<td><%=rs.getString("s_depositacc")%></td>
										</tr>
								<%
								}
														if (rs != null)
															rs.close();
														if (pstmt != null)
															pstmt.close();
														if (conn != null)
															conn.close();
								%> --%>
								<%
								}
														if (rs != null)
															rs.close();
														if (pstmt != null)
															pstmt.close();
														if (conn != null)
															conn.close();
								%>


									</tbody>
									<tfoot>
										<tr>
											<td>
											<input type="submit" value="전송"class="btn btn-submit">
											<button type="button" class="btn btn-submit" onclick="updateAction()">수정</button>
											<button type="button" class="btn btn-submit" onclick="registerAction()">등록</button>
											<!-- <td><a href="./updatesalesslip.jsp"
						class="btn btn-submit" role="button">수정 </a></td> -->
											</td>
										</tr>
									</tfoot>
							</table>
						</div>
					</div>
				</div>
				<%-- <div class="card shadow mb-4">
					<div class="card-header py-3">
						<h6 class="m-0 font-weight-bold text-primary">DataTables
							Example</h6>
					</div>
					<div class="card-body">
						<div class="table-responsive">
							<table class="table table-bordered" id="dataTable" width="100%"
								cellspacing="0">
								<tbody>
									<%
									PreparedStatement pstmt = null;
									ResultSet rs = null;
									String sql = "select * from salesslip";
									pstmt = conn.prepareStatement(sql);
									rs = pstmt.executeQuery();
									while (rs.next()) {
									%>
									<tr>
											<td><%=rs.getString("s_statementdate")%></td>
											<td><%=rs.getString("s_client")%></td>
											<td><%=rs.getString("s_supplyvalue")%></td>
											<td><%=rs.getString("s_surtax")%></td>
											<td><%=rs.getString("s_salesacc")%></td>
											<td><%=rs.getString("s_depositacc")%></td>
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
								</tbody>
							</table>
						</div>
					</div>
				</div> --%>
		
</div>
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
	<script>
		function updateAction() {
			document.getElementById("addForm").action = "updatesalesslip.jsp";
			document.getElementById("addForm").submit();
		}
	</script>
	<script>
		// 이전 코드 생략

		function registerAction() {
			document.getElementById("addForm").action = "processupdatesalesslip.jsp";
			document.getElementById("addForm").submit();
		}
	</script>
	<script src="resources/vendor/jquery/jquery.min.js"></script>
	<script src="resources/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
	<script src="resources/vendor/jquery-easing/jquery.easing.min.js"></script>
	<script src="resources/js/sb-admin-2.min.js"></script>
	<script src="resources/vendor/chart.js/Chart.min.js"></script>
	<script src="resources/js/demo/chart-area-demo.js"></script>
	<script src="resources/js/demo/chart-pie-demo.js"></script>

</body>
</html>