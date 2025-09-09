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
							<i class="fa fa-fw fa-ban"></i> Arquivar permanente <small>processo:
								${processo}</small>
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

						<form class="form-horizontal" method="post"
							action="sistema?page=workflow">
							<input type="hidden" name="action"
								value="salvarArquivarPermanente"> <input type="hidden"
								name="numPro" value="${numPro}"> <input type="hidden"
								name="processo" value="${processo}"> <input type="hidden"
								name="assunto" value="${assunto}"> <input
								type="hidden" name="idTrami" value="${idTrami}"> <input
								type="hidden" name="sequencial" value="${sequencial}">

							<p class="breadcrumb-ged">Dados do responsável</p>

							<div class="form-horizontal">

								<div class="form-group">
									<label class="col-sm-2 text-right">Órgão: </label>
									<div class="col-sm-5">${orgao}&nbsp</div>
								</div>

								<div class="form-group">
									<label class="col-sm-2 text-right">Local:</label>
									<div class="col-sm-5">${local}&nbsp</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 text-right">Usuário: </label>
									<div class="col-sm-5">${usuario}&nbsp</div>
								</div>

								<hr>

								<h4 class="col-sm-12">
									Tem certeza que deseja arquivar permanentemente o processo nº:
									<b>${processo}</b> ?
								</h4>
								<div class="col-sm-12">
									<button class="btn btn-primary btn-sm">
										<i class="fa fa-fw fa-ban"></i> &nbsp Arquivar permanente
									</button>
									&nbsp | &nbsp <a
										href="sistema?page=workflow&action=caixaAnalise&tipo=normal&abaNormal=active"
										class="btn btn-default btn-sm"> Cancelar </a>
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

</body>

</html>
