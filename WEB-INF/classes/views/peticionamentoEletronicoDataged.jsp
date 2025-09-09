<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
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


			<div class="container-fluid">

				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							Novo chamado técnico &nbsp;|&nbsp; <b>Etapa 1/2</b> <a
								href='peticionamentodataged?action=home&cnpj=${cnpj}&nome=${nome}&email=${email}&setor=${setor}'
								class="btn btn-default btn-sm pull-right" title='Pop Up'>Voltar
								para home</a>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">${mensagem}</p>
						</div>
					</c:if>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							id="form-peticionamento" action="peticionamentodataged">
							<input type="hidden" name="action" value="salvarCadastro">

							<input type="hidden" name="nome" value="${nome}"> <input
								type="hidden" name="cnpj" value="${cnpj}"> <input
								type="hidden" name="email" value="${email}"> <input
								type="hidden" name="setor" value="${setor}">

							<p class="breadcrumb-ged">Dados do documento</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Protocolo:</label>
								<div class="col-sm-2">
									<label class="control-label">Geração Automática</label>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Assunto:</label>
								<div class="col-sm-2">
									<label class="control-label">Chamado técnico</label>
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">Data Abertura:</label>
								<div class="col-sm-5">
									<label class="control-label">${dataHoje}</label>
								</div>
							</div>



							<div class="form-group">
								<label class="col-sm-2 control-label">CNPJ:</label>
								<div class="col-sm-3">
									<input type="text" name="cpfCnpj" value="${cnpj}"
										class="form-control input-sm" readonly="readonly">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Nome:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="representante" value="${nomeRepresentante}"
										class="form-control input-sm" readonly="readonly">
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">SLA:</label>
								<div class="col-sm-2">
									<select class="form-control input-sm" name="sla">
										<option value="0">--</option>
										<option value="1">CRÍTICA - 24H</option>
										<option value="2">ALTA - 72H</option>
										<option value="3">BAIXA - 120H</option>
										<option value="4">CUSTOMIZAÇÃO - A DEFINIR</option>
									</select>
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">Informações /
									Descrição / Observação:</label>
								<div class="col-sm-10">
									<textarea name="texto">
										<body>
											<p>Caminho: </p>
											<p>Descrição do Chamado: </p>
										</body>
									</textarea>
								</div>
							</div>

							<hr>

							<!-- <div class="form-group">
								<div class="col-sm-2">&nbsp;</div>
								<div id="load" class="col-sm-12"></div>
							</div> -->

							<div class="form-group">
								<div class="col-sm-2">&nbsp;</div>
								<div class="col-sm-10">
									<div class="g-recaptcha"
										data-sitekey="6Lek28wUAAAAAJHmR90qxUdLLxAW4jskbHK4HkZS"></div>
								</div>
							</div>
							<div class="form-group">
								<div class="col-sm-2">&nbsp;</div>
								<div class="col-sm-10">
									<button class="btn btn-success btn-lg" type="submit"
										id="enviarPeticionamento">Próxima etapa</button>
								</div>
							</div>

							<br> <br> <br>
						</form>
					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

	<script src="https://www.google.com/recaptcha/api.js" async defer></script>

	<%@ include file="//includes/scriptText.jsp"%>

	<script type="text/javascript">
		$(document).ready(function() {
			$("#cpfCnpj").bind("keyup blur focus", function(e) {
				e.preventDefault();
				var expre = /[^\d]/g;
				$(this).val($(this).val().replace(expre, ''));
			});
		});

		$(document)
				.on(
						'click',
						'#enviarPeticionamento',
						function() {
							$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Carregando...</b>";
							//$("#load").html($loading);
							//$("#enviarPeticionamento").attr("disabled", "disabled");
							//$("#enviarPeticionamento").hide();
							//$("#enviarPeticionamento").fadeIn();
							//$("#enviarPeticionamento").html($loading);
						});
	</script>

</body>

</html>
