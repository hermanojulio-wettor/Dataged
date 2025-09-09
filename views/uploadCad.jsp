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
							<i class="fa fa-fw fa-inbox"></i> UploadGed <small>Uploads
								de arquivos!</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

					<c:if test="${not empty sucesso}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								 ${sucesso}
							</p>
						</div>
					</c:if>

					<div class="col-sm-12">


						<div class="form-horizontal">
							<p class="breadcrumb-ged">Dados do Processo</p>

							<div class="form-group">
								<label class="col-sm-2 text-right">Processo: </label>
								<div class="col-sm-5">${processo}</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 text-right">Representante: </label>
								<div class="col-sm-5">${representante}</div>
							</div>
						</div>

						<p class="breadcrumb-ged">Arquivo para upload</p>

						<div id="dadosUp">
							<form class="form-horizontal" id="fazerUpload" method="post"
								action="sistema?page=upload&action=salvarArquivo&proc=${idProcesso}"
								enctype="multipart/form-data">

								<div class="form-group">
									<label class="col-sm-2 text-right">Responsável: </label>
									<div class="col-sm-5">
										<b>${usuarioSessao.usuario}</b>
									</div>
								</div>

								<div class="form-group">
									<label class="col-sm-2 control-label">Tipo documento:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="tipoDoc"
											required="required" id="selectSubtipo">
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
											<option>--</option>
										</select>
									</div>
								</div>

								<div class="form-group">
									<label class="col-sm-2 control-label"> <span
										class="glyphicon glyphicon-paperclip"></span> Anexar:
									</label>
									<div class="col-sm-6 inputFile">
										<input type="file" name="arquivo" required="required" multiple>
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label"></label>
									<div class="col-sm-6 col-xs-9">
										<button class="btn btn-success btn-sm" id="fazerUploadButton">Fazer
											upload</button>
									</div>
								</div>

							</form>


						</div>


						<div id="mensagemUpload" style="display: none;"
							class="text-center">
							<div id="viewReturn"></div>
							<br>
							<button class="btn btn-default btn-xs" id="voltarUpload">
								<i class="fa fa-angle-double-left "></i> Voltar para UploadGED
							</button>
							<br> <br>
						</div>

					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

	<script type="text/javascript">
		var frm = $('#fazerUpload');
		frm		
				.submit(function(ev) {					
					$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Carregando...</b>";
					$.ajax({
						enctype : 'multipart/form-data',
						type : frm.attr('method'),
						url : frm.attr('action'),
						data : new FormData(this),
						processData : false,
						contentType : false,
						beforeSend : function() {
							$("#dadosUp").hide();
							$("#mensagemUpload").fadeIn();
							$("#viewReturn").html($loading);
						},
						success : function(data) {
							$("#viewReturn").html(data);
						}
					});
					ev.preventDefault();
				});
		$(document).on('click', '#voltarUpload', function() {
			$("#mensagemUpload").hide();
			$("#dadosUp").fadeIn();
		});
	</script>

</body>

</html>
