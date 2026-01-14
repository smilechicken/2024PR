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

<div id="content-wrapper" class="d-flex flex-column">
<div id="content">
<div class="container-fluid">

                  
                    <!-- DataTales Example -->
				<div class="card shadow mb-4">
					<div class="card-header py-3">
						<h6 class="m-0 font-weight-bold text-primary">매출전표 입력란</h6>
					</div>
					<div class="card-body">
						<div class="table-responsive">
							<table class="table table-bordered" id="dataTable" width="100%"
								cellspacing="0">
								<!-- id="dataTable" -->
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
							
									<tbody>
										<tr>
											<td><input type="date" name="statementdate"
												min="2022-01-01" max="2023-12-31"></td>
											<td><input type="text" name="client"></td>
											<td><input type="text" name="supplyvalue"
												id="supplyvalue" oninput="autoCal()"></td>
											<td><input type="text" name="surtax" id="surtax"
												readonly></td>
											<td><input type="text" name="salesacc"></td>
											<td><input type="text" name="depositacc"></td>
										</tr>
								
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
											<td>
											<button type="button" class="btn btn-submit" onclick="slipAction()">전표</button>
											<button type="button" class="btn btn-submit" onclick="printSalesSlip()">인쇄</button>
											</td>
										</tr>
									</tfoot>
							</table>
						</div>
					</div>
				</div>
				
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
				<div class="card shadow mb-4">
					<div class="card-header py-3">
						<h6 class="m-0 font-weight-bold text-primary">매출전표</h6>
					</div>
					<div class="card-body">
						<div class="table-responsive">
							<table class="table table-bordered" id="dataTable" width="100%"
								cellspacing="0">
								<div class="container col-8 alert alert-info">
								
									<div class="text-center">
										<h1>매출전표</h1>
									</div>
									<div class="col-12" align="left">
									<h3>전표일자:<%=rs.getString("s_statementdate")%></h3>
									<h3>매출계정:<%=rs.getString("s_salesacc")%></h3>
									<h3>입금계좌:<%=rs.getString("s_depositacc")%></h3>
									<h3>거래처명:<%=rs.getString("s_client")%></h3>
									<h3>공급가액:<%=rs.getString("s_supplyvalue")%></h3>
									<h3>부가세:<%=rs.getString("s_surtax")%></h3>						
									<h3>대표자서명:</h3>
									<canvas id="signatureCanvas" class="signature-canvas"></canvas>
									
									</div>
								</div>
								<%
								}
														if (rs != null)
															rs.close();
														if (pstmt != null)
															pstmt.close();
														if (conn != null)
															conn.close();
								%>
							</table>
						</div>
					</div>
				</div>
		
</div>
</div>	          



	
	
</div>


	
<script>
  const canvas = document.getElementById('signatureCanvas');
  const ctx = canvas.getContext('2d');

  let isDrawing = false;
  let lastX = 0;
  let lastY = 0;

  canvas.addEventListener('mousedown', (e) => {
    isDrawing = true;
    [lastX, lastY] = [e.offsetX, e.offsetY];
  });

  canvas.addEventListener('mousemove', (e) => {
    if (!isDrawing) return;
    ctx.beginPath();
    ctx.moveTo(lastX, lastY);
    ctx.lineTo(e.offsetX, e.offsetY);
    ctx.stroke();
    [lastX, lastY] = [e.offsetX, e.offsetY];
  });

  canvas.addEventListener('mouseup', () => {
    isDrawing = false;
  });
</script>

<%-- 이후에 CSS 코드를 추가합니다 --%>
<style>
  .signature-canvas {
    width: 200px;
    height: 100px;
    border: 2px solid black;
  }
</style>
    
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
		function slipAction() {
			document.getElementById("addForm").action = "slip.jsp";
			document.getElementById("addForm").submit();
		}
		
	</script>
	<script>
  function printSalesSlip() {
    window.print();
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