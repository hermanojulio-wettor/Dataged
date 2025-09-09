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

		<nav class="navbar navbar-static-top"> <img
			src="web-files-new/img/login-default.png" width="200"
			style="margin: 20px 30px 0;" /> </nav>

		<div id="page-wrapper2">
			<div class="row">
				<div class="col-lg-12">
					<div class="page-header">
						<h3>
							<i class="fa fa-fw fa-hdd-o"></i> Validar/Arquivar chamado <a
								href='#' class="btn btn-default btn-sm pull-right"
								onClick="javascript:history.go(-1)" title='Pop Up'>Voltar
								para home</a>
						</h3>
					</div>
				</div>
			</div>

			<div class="row">


				<div class="col-sm-12">

					<form class="form-horizontal" method="post"
						action="peticionamentodataged">
						<input type="hidden" name="action" value="salvarArquivar">
						<input type="hidden" name="numPro" value="${numPro}"> 
						<input type="hidden" name="processo" value="${processo}"> 
						<input type="hidden" name="assunto" value="${assunto}"> 
						<input type="hidden" name="idTrami" value="${idTrami}"> 
						<input type="hidden" name="sequencial" value="${sequencial}">
						
						<input type="hidden" name="nome" value="${nome}">
						<input type="hidden" name="cnpj" value="${cnpj}">
						<input type="hidden" name="email" value="${email}">
						<input type="hidden" name="setor" value="${setor}">
							

						<div class="form-horizontal">


							<p class="breadcrumb-ged">Observação</p>
							<br>
							<div class="form-group">
								<label class="col-sm-2 text-right">Chamado:</label>
								<label class="col-sm-10" style="font-size: 25px;margin-top: -10px;">${processo}</label>
							</div>
							<div class="form-group">
								<label class="col-sm-2 text-right">Responsável:</label>
								<label class="col-sm-10" style="font-size: 15px;margin-top: -3px;">${email}</label>
							</div>
							<div class="form-group">
								<label class="col-sm-2 text-right">Descrever seu contexto:</label>
								<div class="col-sm-10">
									<textarea name="texto"></textarea>
								</div>
							</div>

							<hr>

							<div class="form-group">
								<div class="col-sm-2">&nbsp;</div>
								<div class="col-sm-10">
									<button class="btn btn-success btn-lg" type="submit">
										<i class="fa fa-hdd-o"></i> &nbsp Validar/Arquivar
									</button>
								</div>
							</div>

						</div>
					</form>


				</div>


			</div>

			<br> <br>


		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->
	
	<%@ include file="//includes/scriptText.jsp"%>


</body>

</html>
