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
							<i class="fa fa-fw fa-inbox"></i> Editar <small>Documento</small>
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

						<ol class="breadcrumb">
							<li><a href="sistema?page=home">Home</a></li>
							<li><a href="#" onclick="history.back();">Voltar
									processo</a></li>
						</ol>

						<p class="breadcrumb-ged">Informações do documento</p>

						<div id="viewReturn" style="display: none;" class="text-center">
							<br>
							<div id="viewReturnDados">${teste}</div>
							<br>
							<button class="btn btn-default btn-xs" id="voltarListaArq">
								<i class="fa fa-angle-double-left "></i> Voltar para lista
							</button>
							<br> <br> <br>
						</div>

						<div id="formCadReq">
							<form class="form-horizontal" method="post" id="updateArquivo"
								action="sistema?page=processo&action=atualizarDoc">
								<input type="hidden" name="registro"
									value="${dadosArq.id}"> <input type="hidden"
									name="processo" value="${dadosArq.numPro}"> <input
									type="hidden" name="notaAnt" value="${dadosArq.observacao}">

								<div class="form-group">
									<label class="col-sm-2 text-right">Arquivo: </label>
									<div class="col-sm-5">
										<b>${dadosArq.fileName}&nbsp</b>
									</div>
								</div>

								<div class="form-group">
									<label class="col-sm-2 control-label">Data:</label>
									<div class="col-sm-2">
										<input type="text" id="datepicker1"
											class="form-control input-sm" name="data"
											value="${dadosArq.dataText}">
									</div>
								</div>

								<div class="form-group">
									<label class="col-sm-2 control-label">Tipo documento:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="tipoDoc"
											id="selectSubtipo">
											<option value="${dadosArq.codTipo}">${dadosArq.codTipoDesc}</option>
											<option value="">--</option>
											<c:forEach var="tipo" items="${listTipo}">
												<option value="${tipo.idTipo}">${tipo.descricaoTipo}</option>
											</c:forEach>
										</select>
									</div>
								</div>

								<div class="form-group">
									<label class="col-sm-2 control-label">Subtipo
										documento:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="subTipoDoc"
											id="subtipos">
											<option value="${dadosArq.codSubTipo}">${dadosArq.codSubTipoDesc}</option>
											<option>--</option>
										</select>
									</div>
								</div>

								<p class="breadcrumb-ged">Observações</p>

								<textarea name="texto"><body>${dadosArq.observacao}<body></textarea>
								<hr>
								<div class="form-group">
									<div class="col-sm-8">
										<button class="btn btn-primary" id="cadReqButton">Atualizar
											documento</button>
									</div>
								</div>

							</form>
						</div>
						<br>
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
