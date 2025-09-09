<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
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
							<i class="fa fa-fw fa-inbox"></i> Requerimento <small>Abertura de
								requerimento</small>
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

						<form class="form-horizontal" method="post" action="sistema?page=processo"
						id="requerProcessoCad">
							<input type="hidden" name="action" value="salvarCadastro"> 
							<input type="hidden" name="sender" value="requerimento">

							<p class="breadcrumb-ged">Dados do documento</p>
							<div class="form-group">
								<label class="col-sm-2 control-label">Assunto:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="assunto" id="prioridade">
										<c:choose>
											<c:when test="${requerimentoAutorizacao == true}">											
													<option value="${assunto.idAssunto}">${assunto.descricao}</option>												
											</c:when>										
											<c:otherwise>
									            <option value="${assunto.idAssunto}">${assunto.descricao}</option>
									        </c:otherwise>
									      </c:choose>  										
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Nº Documento:</label>
								<div class="col-sm-5">									
									<label class="control-label">FORNECIDO APÓS SALVAR O CADASTRO</label>
								</div>

								<div class="col-sm-4 checkProcess" style="display: none; padding-top: 7px;"></div>

							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Orgão Destino:</label>
								<div class="col-sm-5">
									<input type="text" class="form-control input-sm" value="${usuarioSessao.descGrupo}"
										disabled>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Local Destino:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="locDes">
										<c:choose>
											
											<c:when test="${requerimentoAutorizacao == true}">
												<option value="${usuarioSessao.local}">${usuarioSessao.descLocal}</option>
											</c:when>						
											
											<c:otherwise >												
												
												<c:forEach var="local" items="${setorLocalList}">																												
		        									<option value="${local.idSL}">${local.descricao}</option>																									
												</c:forEach>
												
											</c:otherwise>
											
										</c:choose>
									</select>

								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Data abertura:</label>
								<div class="col-sm-2">
									<input type="text" id="datepicker1" class="form-control input-sm" value="${dataHoje}"
										disabled> <input type="hidden" id="datepicker1" class="form-control input-sm"
										name="dataIni" value="${dataHoje}"> <input type="hidden" id="datepicker1"
										class="form-control input-sm" name="dataFim" value="">
								</div>

								<label class="col-sm-2 control-label">Prioridade:</label>
								<div class="col-sm-2">
									<select class="form-control input-sm" name="prioridade" id="prioridade">
										<option value="0">NÃO</option>
										<option value="1">SIM</option>
									</select>
								</div>
							</div>

							<p class="breadcrumb-ged">Dados do Cliente &nbsp</p>


							<c:choose>
								<c:when test="${requerenteCadastrado == true}">

									<div class="form-group">
										<label class="col-sm-2 control-label">Matrícula:</label>
										<div class="col-sm-3">
											<label class="control-label">${matricula}</label>
										</div>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">Usuário:</label>
										<div class="col-sm-10">
											<label class="control-label">${usuario}</label> <input type="hidden" name="representante"
												value="${usuario}">
										</div>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">CPF:</label>
										<div class="col-sm-3">
											<label class="control-label">${cpf}</label> <input type="hidden" value="${cpf}"
												name="cpfCnpj">
										</div>
									</div>

								</c:when>
								
								<c:otherwise>



									<div class="form-group">
										<label class="col-sm-2 control-label">CPF:</label>
										<div class="col-sm-3">
											<input type="text" style='text-transform: uppercase'
												name="cpfCnpj" id="cpfCnpj" class="form-control input-sm"
												placeholder="Somente números">
										</div>
										<div class="form-group">
											<div>
												<a class="btn btn-default btn-sm" data-toggle="modal"
													data-target="#consultaRequerente"> <span
													class="glyphicon glyphicon-search"></span> Pesquisar
												</a> <a class="btn btn-default btn-sm" data-toggle="modal"
													data-target="#novoRequerente" id="clienteCadAjaxButton">
													<span class="glyphicon glyphicon-inbox"></span> Novo
												</a>
											</div>

										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">Nome:</label>
										<div class="col-sm-5">
											<input type="text" style='text-transform: uppercase' id="nomeRequerente" name="nome"
												class="form-control input-sm" placeholder="Confirme CPF/CNPJ acima" readonly> <input
												type="hidden" id="nomeRequerenteHidden" name="representante">
										</div>
									</div>

								</c:otherwise>
							</c:choose>							

							<p class="breadcrumb-ged">Assunto / Observação / Editor de Texto</p>

							<br>
							<div class="form-group">
								<label class="col-sm-2 control-label">Modelos prontos:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="modelos" id="modelos">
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
							</div>
							<br>

							<div id="loadModelo">
								<textarea name="texto"></textarea>
							</div>
							<br>


							<p class="breadcrumb-ged">Responsável Origem</p>
							<div class="form-group">
								<label class="col-sm-2 control-label">Órgão:</label>
								<div class="col-sm-5">
									<label class="control-label">${usuarioSessao.descGrupo}</label>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Setor:</label>
								<div class="col-sm-5">
									<label class="control-label">${usuarioSessao.descLocal}</label>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Usuário:</label>
								<div class="col-sm-5">
									<label class="control-label">${usuarioSessao.usuario}</label>
								</div>
							</div>

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">


									<!-- Modal -->
									<div class="modal fade" id="cadastrarRequerimento" tabindex="-1" role="dialog"
										aria-labelledby="myModalLabel">
										<div class="modal-dialog" role="document">
											<div class="modal-content">

												<div class="modal-header">
													<button type="button" class="close" data-dismiss="modal" aria-label="Close">
														<span aria-hidden="true">&times;</span>
													</button>
													<h4 class="modal-title" id="myModalLabel">
														<span class="fa fa-save"></span> Confirmação
													</h4>
												</div>

												<div class="modal-body form-horizontal">Deseja realmente cadastrar esse
													requerimento?</div>

												<div class="modal-footer">
													<button type="button" class="btn btn-default btn-sm" data-dismiss="modal">Cancelar</button>
													&nbsp&nbsp|&nbsp
													<button class="btn btn-success btn-sm btnSalvarCadastro" type="button">Salvar
														cadastro</button>
												</div>

											</div>
										</div>
									</div>

									<button class="btn btn-success" type="button" id="btnCadastrar">Cadastrar Requerimento</button>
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
	<div class="modal fade" id="consultaRequerente" tabindex="-1" role="dialog"
		aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<i class="fa fa-search"></i> Consulta requerente
					</h4>
				</div>
				<div class="modal-body form-horizontal">

					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase' id="nomeRequerenteConsult"
								name="requerenteModal" class="form-control input-sm"
								placeholder="Digite o Nome ou Razão Social" autofocus>
						</div>
					</div>
					<p class="breadcrumb-ged">Resultado</p>
					<div id="conteudoAjaxModal">Digite para carregar os requerentes</div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default btn-sm" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

	<div class="modal fade" id="novoRequerente" tabindex="-1" role="dialog"
		aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<span class="fa fa-inbox"></span> Novo Requerente
					</h4>
				</div>
				<div class="modal-body" id="clienteCadAjax"></div>
			</div>
		</div>

	</div>
	<script>
		
		$(document).ready(function() {
			
			jQuery.validator.addMethod("notEqual", function(value, element, param) {
				  return this.optional(element) || value.toLowerCase() != param;
				}, "Please specify a different (non-default) value");

			$("#requerProcessoCad").validate({
				errorClass : "invalid",
				focusInvalid: false,
			    invalidHandler: function(form, validator) {

			        if (!validator.numberOfInvalids())
			            return;

			        $('html, body').animate({
			            scrollTop: $(validator.errorList[0].element).offset().top
			        }, 500);

			    },

				rules : {
					assunto : "required",
					cpfCnpj : "required",
					nome : { notEqual: "não encontrado" }
				},
				messages : {
					assunto : "Esse campo é obrigatorio",
					cpfCnpj : "Esse campo é obrigatorio",
					nome : "CPF não consta no sistema, favor adicionar novo requerente"
				}
			})

			$('#btnCadastrar').click(function() {
				if (!$("#requerProcessoCad").validate().form()) {
				}else{
					$('.btnSalvarCadastro').attr('type', 'submit');
				    $('#cadastrarRequerimento').modal('toggle');
				}
			});
		});
	</script>

	<%@ include file="//includes/scriptText.jsp"%>

</body>

</html>
