<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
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
							<i class="fa fa-fw fa-files-o"></i> Juntada <small>processo
								origem: ${processo}</small>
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
								<button type="button" class="close" data-dismiss="alert"
									aria-hidden="true">×</button>
								<i class="fa fa-times"></i> ${erro}
							</div>
						</div>
					</c:if>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							action="sistema?page=mesclagem" id="form-despacharProc">
							<input type="hidden" name="action" value="juntadaConfirm">
							<input type="hidden" name="numProOri" value="${numProOri}"> <input
								type="hidden" name="processoOri" value="${processoOri}"> <input
								type="hidden" name="idTrami" value="${idTrami}"> <input
								type="hidden" name="sequencial" value="${sequencial}">

							<p class="breadcrumb-ged">Dados para juntada</p>

							<div class="form-horizontal">
								<div class="form-group">
									<label class="col-sm-3 text-right">Processo de origem:
									</label>
									<div class="col-sm-5">${processoOri}&nbsp</div>
								</div>
								<div class="form-group">
									<label class="col-sm-3 text-right">Usuário: </label>
									<div class="col-sm-5">${usuario}&nbsp</div>
								</div>
								<div class="form-group">
									<label class="col-sm-3 text-right">Órgão: </label>
									<div class="col-sm-5">${orgao}&nbsp</div>
								</div>
								<div class="form-group">
									<label class="col-sm-3 text-right">Local: </label>
									<div class="col-sm-5">${local}&nbsp</div>
								</div>

								<p class="breadcrumb-ged">Processo destino</p>
								<br>

								<div class="form-group">
									<label class="col-sm-3 control-label">Processo destino:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase'
											name="processoDes" id="processoCheckJuntada" autofocus class="form-control input-sm"
											placeholder="Digite o processo de destino">
									</div>
									
									<div class="col-sm-4 checkJuntada"
									style="display: none; padding-top: 7px;"></div>
									
								</div>

								<hr>
								<button class="btn btn-primary" type="submit">
									<i class="fa fa-files-o"></i> &nbsp Juntar
								</button>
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

	
</body>

</html>
