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
							<i class="fa fa-fw fa-inbox"></i> Arquivos <small>valores
								da consulta</small>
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



						<p class="breadcrumb-ged">Valores</p>

						<p>&nbsp</p>

						<div class="col-sm-4">
							<div class="well well-sm text-center">
								<p class="control-label">Quantidade de arquivos</p> <h3
									class="control-label">${contador}</h3>
							</div>
						</div>

						<div class="col-sm-4">
							<div class="well well-sm text-center">
								<p class="control-label">Tamanho total dos arquivos</p>
								<h3 class="control-label">${totalMegas}</h3>
							</div>
						</div>

						<div class="col-sm-4">
							<div class="well well-sm text-center">
								<p class="control-label">Total de páginas dos
									arquivos</p> <h3 class="control-label">${totalPaginas}</h3>
							</div>
						</div>



						<p>&nbsp</p>
						<hr>

					</div>


				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

	<!-- Modal -->
	<div class="modal fade tempPdf" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Visualizar PDF</h4>
				</div>
				<div class="modal-body" id="conteudoPdf"></div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

	<script src="web-files-new/js/scriptsProcesso.js"></script>

</body>

</html>
