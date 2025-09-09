<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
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
							<i class="fa fa-fw fa-user"></i> Vincular usuário <small>processo: ${processo}</small>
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

					<c:if test="${not empty erro}">
						<div class="col-lg-12">
							<div class="alert alert-danger alert-dismissable" id="newCall">
								<button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
								<i class="fa fa-times"></i> ${erro}
							</div>
						</div>
					</c:if>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post" action="sistema?page=workflow">
							<input type="hidden" name="action" value="salvarVincularUsuario"> <input
								type="hidden" name="numPro" value="${numPro}"> <input type="hidden" name="processo"
								value="${processo}">

							<p class="breadcrumb-ged">Dados</p>

							<div class="form-horizontal">

								<div class="form-group">
									<label class="col-sm-2 text-right">Local:</label>
									<div class="col-sm-5">${local}&nbsp</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Usuários:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="usuario">
											<option value="">--</option>
											<c:forEach var="usuario" items="${usuarios}">
												<option value="${usuario.idUsuario}">${usuario.usuario}</option>
											</c:forEach>
										</select>
									</div>
								</div>

								<p class="breadcrumb-ged">Observação</p>

								<textarea name="texto"></textarea>

								<hr>

								<h4 class="col-sm-12">
									Tem certeza que deseja vincular o processo nº: <b>${processo}</b> ao usuário escolhido?
								</h4>
								<div class="col-sm-12">
									<button class="btn btn-primary btn-sm">
										<i class="fa fa-fw fa-save"></i> &nbsp Vincular processo
									</button>
									&nbsp | &nbsp <a href="javascript:history.back()" class="btn btn-default btn-sm">
										Cancelar </a>
								</div>

							</div>
						</form>


					</div>
					<div class="clearfix"></div>
					<br> <br> <br>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

	<%-- <%@ include file="//includes/jqueryFiles-2.jsp"%> --%>
	<%@ include file="//includes/scriptText.jsp"%>
</body>
</html>
