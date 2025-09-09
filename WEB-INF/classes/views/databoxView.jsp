<%@ page language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
</head>

<body>
	<div id="wrapper">

		<%@ include file="//includes/navbar.jsp"%>

		<div id="page-wrapper">

			<div class="container-fluid">


				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<i class="fa fa-inbox"></i> Databox <small>Usuário responsável: <b>${usuarioSessao.usuario}</b></small>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">


					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								 ${mensagem}
							</p>
						</div>
					</c:if>


					<div class="col-sm-12">

						<iframe src="${path}" width="100%" style="position: absolute; height:100vh; display: block; border: none;">

						<br>
					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

</body>

</html>
