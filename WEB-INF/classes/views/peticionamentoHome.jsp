<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
</head>

<body>

	<div id="wrapper">
		

		<div id="page-wrapper2">

			<div class="container-fluid">

				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<img src="web-files-new/img/timbrado-default.png" width=300>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

					<p class="breadcrumb-ged">Você já é cliente Wettor?</p>

					<div class="col-sm-12">
						<div class="form-group">
							<form method="post" id="form-peticionamento"
								action="http://localhost:8080/wettor/index.jsp">
								<button>Sim</button>
							</form>
							<form method="post" id="form-peticionamento"
								action="peticionamento-wettor">
								<input type="hidden" name="action" value="cadastrar">
								<button>Não</button>
							</form>
						</div>
					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

	<%@ include file="//includes/scriptText.jsp"%>

</body>

</html>
