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
							<i class="fa fa-fw fa-inbox"></i> ${title}</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->
				<form class="form-horizontal" method="post"
							action="sistema?page=processo">
							<input type="hidden" name="action"
								value="${actionValue}"> <input type="hidden"
								name="idArq" value="${dadosArq.id}"> <input type="hidden"
								name="numPro" value="${dadosArq.numPro}"> <input type="hidden"
								name="registro" value="${dadosArq.numPro}">
								<input type="hidden"
								name="nomeArq" value="${dadosArq.fileName}">
				<div class="row">

					<c:if test="${not empty mensagem}">
							<div class="alerta animated bounceInRight">
								<p class="alerta-fechar text-right">×</p>
								<p class="alerta-mensagem">
									 ${mensagem}
								</p>
							</div>
						</c:if>

					<div class="col-sm-12 form-horinzontal">

						<ol class="breadcrumb">
							<li><a href="sistema?page=home">Home</a></li>
							<li><a href="#" onclick="history.back();">Voltar
									processo</a></li>
						</ol>

						<p class="breadcrumb-ged">Informações do documento</p>

						<div class="form-group">
							<label class="col-sm-2 text-right">Processo: </label>
							<div class="col-sm-10">
								<p>
									<b>${processo}&nbsp</b>
								</p>
							</div>
						</div>

						<div class="form-group">
							<label class="col-sm-2 text-right">Arquivo: </label>
							<div class="col-sm-10">
								<p>
									<b>${dadosArq.fileName}&nbsp</b>
								</p>
							</div>
						</div>

						<div class="form-group">
							<label class="col-sm-2 text-right">Data:</label>
							<div class="col-sm-10">
								<p>${dadosArq.dataText}&nbsp</p>
							</div>
						</div>

						<div class="form-group">
							<label class="col-sm-2 text-right">Tipo documento:</label>
							<div class="col-sm-10">
								<p>${dadosArq.codTipoDesc}&nbsp</p>
							</div>
						</div>

						<div class="form-group">
							<label class="col-sm-2 text-right">Subtipo documento:</label>
							<div class="col-sm-10">
								<p>${dadosArq.codSubTipoDesc}&nbsp</p>
							</div>
						</div>
					</div>
				</div>
				
				<h4 class="col-sm-12">
									${msg}
									<b>${dadosArq.fileName}</b> ?
								</h4>
								<div class="col-sm-12">
									<button class="btn btn-primary btn-sm">
										<i class="${botaoClass}"></i> &nbsp ${botao}
									</button>									
								</div>	
					</form>					

			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->


</body>

</html>
