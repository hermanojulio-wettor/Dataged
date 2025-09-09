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
							<i class="fa fa-fw fa-inbox"></i> Consulta <small>Consulta completa dos cadastros</small>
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

						<p class="breadcrumb-ged">Dados</p>

						<!-- Nav tabs -->
						<ul class="nav nav-tabs" role="tablist">
							<li role="presentation" class="active"><a href="#processo"
								aria-controls="processo" role="tab" data-toggle="tab">Processo</a></li>
							<li role="presentation"><a href="#cliente"
								aria-controls="cliente" role="tab" data-toggle="tab">Cliente</a></li>							
							<li role="presentation"><a href="#setor"
								aria-controls="setor" role="tab" data-toggle="tab">Setor/Local</a></li>
							<li role="presentation"><a href="#assunto"
								aria-controls="assunto" role="tab" data-toggle="tab">Assunto</a></li>
							<li role="presentation"><a href="#usuario"
								aria-controls="usuario" role="tab" data-toggle="tab">Usuário</a></li>
							<li role="presentation"><a href="#tipoSubtipo"
								aria-controls="tipoSubtipo" role="tab" data-toggle="tab">Tipo/Subtipo</a></li>
							<li role="presentation"><a href="#arqFisico"
								aria-controls="arqFisico" role="tab" data-toggle="tab">Arquivo
									Físico</a></li>
							<li role="presentation"><a href="#termoExpurgo"
								aria-controls="termoExpurgo" role="tab" data-toggle="tab">Termo de expurgo</a></li>
							<li role="presentation"><a href="#transferenciaAcervo"
								aria-controls="transferenciaAcervo" role="tab" data-toggle="tab">Transferência de acervo</a></li>
							<li role="presentation"><a href="#marca"
								aria-controls="marca" role="tab" data-toggle="tab">Marca</a></li>
						</ul>

						<!-- Tab panes -->
						<div class="tab-content">

							<%@ include file="consultaTabs/processo.jsp"%>

							<%@ include file="consultaTabs/cliente.jsp"%>

							<%@ include file="consultaTabs/orgaoEmpresa.jsp"%>

							<%@ include file="consultaTabs/setor.jsp"%>

							<%@ include file="consultaTabs/assunto.jsp"%>

							<%@ include file="consultaTabs/usuario.jsp"%>

							<%@ include file="consultaTabs/tipoSubtipo.jsp"%>

							<%@ include file="consultaTabs/arqFisico.jsp"%>

							<%@ include file="consultaTabs/termoExpurgo.jsp"%>

							<%@ include file="consultaTabs/transferenciaAcervo.jsp"%>

							<%@ include file="consultaTabs/marca.jsp"%>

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
