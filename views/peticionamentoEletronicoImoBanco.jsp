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
		

		<div id="page-wrapper2">

			<div class="container-fluid">

				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<!-- <i class="fa fa-gavel"></i> Abertura
								de Peticionamento Eletrônico - TJDFCE <b
								class="pull-right">Etapa 1/2</b> -->
								<img src="web-files-new/img/logo-imobanco.png">
								<b class="pull-right"></b>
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

						<form class="form-horizontal" method="post" id="form-peticionamento"
							action="peticionamentoImoBanco">
							<input type="hidden" name="action" value="salvarCadastro">

							<p class="breadcrumb-ged">Dados do documento</p>
							
							<div class="form-group">
							<label class="col-sm-2 control-label">Protocolo:</label>
								<div class="col-sm-2">
									<label class="control-label">Geração Automática</label>
								</div>
							</div>											

							<div class="form-group">
							<label class="col-sm-2 control-label">Data Abertura:</label>
								<div class="col-sm-5">
									<label class="control-label">${dataHoje}</label>									
								</div>
							</div>
							
							<p class="breadcrumb-ged">Dados do Interessado / Envolvido /
								Cliente</p>
								
							<div class="form-group">
								<label class="col-sm-2 control-label">CNPJ/CPF:</label>
								<div class="col-sm-3">
									<input type="number" style='text-transform: uppercase'
										name="cpfCnpj" id="cpfCnpj" value="${oab}"
										class="form-control input-sm"
										placeholder="CNPJ/CPF">
 <font style="color: red">* Somente números</font>								</div>
								
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Nome:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="nomeRequerente" name="nome" value="${nome}" class="form-control input-sm"
										placeholder="NOME" > <input
										type="hidden" id="nomeRequerenteHidden" name="representante">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: lowercase' name="email" value="${email}"
										class="form-control input-sm" placeholder="Email">
								</div>
							</div>

							<br>				
							
							<br>								   
							
							<hr>
							
							<div class="form-group">
								<div id="load" class="col-sm-6 col-xs-9">
									
								</div>
							</div>
							
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success" type="submit" id="enviarPeticionamento" >Próximo
										</button>
								</div>
							</div>

							<br>
						</form>
					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->




	<!-- Modal -->
	<div class="modal fade" id="consultaRequerente" tabindex="-1"
		role="dialog" aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<i class="fa fa-search"></i> Consulta requerente
					</h4>
				</div>
				<div class="modal-body form-horizontal">

					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								id="nomeRequerenteConsult" name="requerenteModal"
								class="form-control input-sm"
								placeholder="Digite o Nome ou Razão Social">
						</div>
					</div>
					<p class="breadcrumb-ged">Resultado</p>
					<div id="conteudoAjaxModal">Digite para carregar os
						requerentes</div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default btn-sm"
						data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>	
	<%@ include file="//includes/scriptText.jsp"%>

	<script type="text/javascript">
	
		$(document).ready(function() {
			
			$("#cpfCnpj").bind("keyup blur focus", function(e) {
				e.preventDefault();
				var expre = /[^\d]/g;
				$(this).val($(this).val().replace(expre, ''));
			});
			
		});	
	
		$(document).on('click', '#enviarPeticionamento', function() {						
			$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Carregando...</b>";
					
		});
	</script>

</body>

</html>
