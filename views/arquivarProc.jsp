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
							<i class="fa fa-fw fa-hdd-o"></i> Arquivar processo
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
							<input type="hidden" name="action" value="salvarArquivar">
							<input type="hidden" name="numPro" value="${numPro}"> <input
								type="hidden" name="processo" value="${processo}"> <input
								type="hidden" name="assunto" value="${assunto}"> <input
								type="hidden" name="idTrami" value="${idTrami}"> <input
								type="hidden" name="sequencial" value="${sequencial}">

							<div class="form-horizontal">
							
							
								<p class="breadcrumb-ged">Dados do processo</p>
								<div class="form-horizontal">
									<div class="form-group">
										<label class="col-sm-2 control-label">Processo:</label>
										<label class="col-sm-10" style="margin-top: 7px;">${processo}</label>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">Assunto:</label>
										<label class="col-sm-10" style="margin-top: 7px;">${assuntoDesc}</label>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">Cliente:</label>
										<label class="col-sm-10" style="margin-top: 7px;">${cliente}</label>
									</div>
								</div>


								<p class="breadcrumb-ged">Nota</p>
								<br>
								<div class="form-group">
									<label class="col-sm-2 control-label">Modelos prontos:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="modelos"
											id="modelos">
											<option value="">--</option>
											<c:forEach var="modelos" items="${listModelo}">
												<option value="${modelos.id}">${modelos.descricao}</option>
											</c:forEach>
										</select>
									</div>
									<div class="col-sm-4">
										<a class="btn btn-default btn-sm" id="selectModelo" data-value="${numPro}"> <span
											class="glyphicon glyphicon-copy"></span> Selecionar
										</a>
									</div>
								</div>
								<br>
								<div id="loadModelo">
									<textarea name="texto"><body>${texto}</body></textarea>
								</div>
								<br>

								<hr>
								<button class="btn btn-primary">
									<i class="fa fa-hdd-o"></i> &nbsp Arquivar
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

	<%@ include file="//includes/scriptText.jsp"%>


</body>

</html>
