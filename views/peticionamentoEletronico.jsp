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
							<img src="web-files-new/img/timbrado-default.png" width=300>
							<b class="pull-right">Etapa 1/2</b>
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
							action="peticionamento">
							<input type="hidden" name="action" value="salvarCadastro">

							<p class="breadcrumb-ged">Dados do documento</p>
							
							<div class="form-group">
							<label class="col-sm-2 control-label">Protocolo:</label>
								<div class="col-sm-2">
									<label class="control-label">Geração Automática</label>
								</div>
							</div>						
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Assunto:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="assunto"
										id="prioridade">
										<option value="622">CONTRATO COMERCIAL</option>
										<%-- <option value="">--Selecione--</option>
										<c:forEach var="assunto" items="${assuntoList}">
											<option value="${assunto.idAssunto}">${assunto.descricao}</option>
										</c:forEach> --%>
									</select>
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
								    
							<!-- <div class="form-group">
								<label class="col-sm-2 control-label"></label>
								<div class="col-sm-4 inputFile">
									<div class="radio">
										 <label> <input type="radio"
											name="optionsRadios" id="radioOAB" value="oab">
											OAB
										</label>&nbsp; 
										<label> 
										 <input type="radio" name="optionsRadios"
											id="radioCpf" value="cpf" checked="checked"> CPF
										</label> &nbsp; 
										<label> <input type="radio"
											name="optionsRadios" id="radioCnpj" value="cnpj">
											CNPJ
										</label>
									</div>
								</div>
							</div> -->


							<div class="form-group">
								<label class="col-sm-2 control-label">CPF:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="cpfCnpj" id="cpfCnpj" value="${oab}"
										class="form-control input-sm"
										placeholder="CPF">
 									<!-- <font style="color: red">* Somente números</font> -->								
 							</div>
								<!-- <div class="col-sm-4">
									<a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#consultaRequerente"> <span
										class="glyphicon glyphicon-search"></span> Pesquisar
									</a> <a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#novoRequerente" id="clienteCadAjaxButton"> <span
										class="glyphicon glyphicon-inbox"></span> Novo
									</a>
								</div> -->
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
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Telefone:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: lowercase' name="telefone" value="${telefone}"
										class="form-control input-sm" placeholder="Telefone">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Celular:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: lowercase' name="celular" value="${celular}"
										class="form-control input-sm" placeholder="Celular">
								</div>
							</div>

							<br>

							<p class="breadcrumb-ged">Observação</p>

							<br>
							<%-- <div class="form-group">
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
									<a class="btn btn-default btn-sm" id="selectModelo"> <span
										class="glyphicon glyphicon-copy"></span> Selecionar
									</a>
								</div>
							</div> --%>
							<div id="loadModelo">
								<textarea name="texto"></textarea>
							</div>
							<br>								   
							
							<hr>
							
							<div class="form-group">
								<div id="load" class="col-sm-6">									
									<div class="g-recaptcha" data-sitekey="6Lek28wUAAAAAJHmR90qxUdLLxAW4jskbHK4HkZS"></div>
								</div>
							</div>
							
							<div class="form-group">
								<div class="col-sm-6">
									<button class="btn btn-success btn-lg" type="submit" id="enviarPeticionamento" >Próximo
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
	<div class="modal fade" id="consultaCliente" tabindex="-1"
		role="dialog" aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<i class="fa fa-search"></i> Consulta Cliente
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
						clientes</div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default btn-sm"
						data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

	<div class="modal fade" id="novoRequerente" tabindex="-1" role="dialog"
		aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<span class="fa fa-inbox"></span> Novo Cliente
					</h4>
				</div>
				<div class="modal-body" id="clienteCadAjax"></div>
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
			//$("#load").html($loading);
			//$("#enviarPeticionamento").attr("disabled", "disabled");
			
			//$("#enviarPeticionamento").hide();
			//$("#enviarPeticionamento").fadeIn();
			//$("#enviarPeticionamento").html($loading);
						
			
		});
	</script>
	<script src="https://www.google.com/recaptcha/api.js" async defer></script>

</body>

</html>
