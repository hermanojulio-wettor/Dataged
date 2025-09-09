<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
<link href="web-files-new/css/bootstrap-select.min.css" rel="stylesheet">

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
							<i class="fa fa-fw fa-send"></i> ${titulo}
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

						<form class="form-horizontal" method="post" action="sistema?page=emcliente">
							<input type="hidden" name="action" value="atualizar"> 
							<input type="hidden" name="numPro" value="${dadosProc.numPro}"> 
							<input type="hidden" name="statusGuarda" value="${statusGuarda}">

							<p class="breadcrumb-ged">Dados do processo</p>
							<div class="form-horizontal">
								<div class="form-group">
									<label class="col-sm-2 control-label">Processo:</label>
									<label class="col-sm-10" style="margin-top: 7px;">${dadosProc.numero}</label>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Assunto:</label>
									<label class="col-sm-10" style="margin-top: 7px;">${dadosProc.descAssunto}</label>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Requerente:</label>
									<label class="col-sm-10" style="margin-top: 7px;">${dadosProc.nomeCli}</label>
								</div>
							
							</div>

							<div class="form-horizontal">

								<hr>
								<div class="form-group">
									<label class="col-sm-2 control-label">Modelos prontos:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm selectpicker" name="modelos" id="modelos">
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
								<div class="form-group">
									<label class="col-sm-2 control-label">Observação:</label>
									<div class="col-sm-10">
										<div id="loadModelo">
											<textarea name="texto"><body></body></textarea>
										</div>
									</div>
								</div>

								<hr>

								<div class="form-group">
									<label class="col-sm-2 control-label">&nbsp;</label>
									<div class="col-sm-5">
										<button class="btn btn-primary" type="submit">
											<i class="fa fa-send"></i> &nbsp ${botao}
										</button>
									</div>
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
	
	<%@ include file="//includes/scriptText.jsp"%>

</body>

</html>
