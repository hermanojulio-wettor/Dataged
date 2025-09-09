<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
/
<head>
<%@ include file="//includes/head.jsp"%>

<!-- Multiple select css -->
<link href="web-files-new/css/bootstrap-select.min.css" rel="stylesheet">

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
							<i class="fa fa-fw fa-inbox"></i> Protocolo vários setores <small>Abertura
								de protocolo</small>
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

						<form class="form-horizontal" method="post" id="form-processo"
							action="sistema?page=protocolo">
							<input type="hidden" name="action" value="cadastrar">

							<p class="breadcrumb-ged">Dados do documento</p>
							<div class="form-group">
								<label class="col-sm-2 control-label">Assunto:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm selectpicker"
										name="assunto" data-live-search="true">
										<option value="">--</option>
										<c:forEach var="assunto" items="${assuntoList}">
											<option value="${assunto.idAssunto}">${assunto.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Nº Documento:</label>
								<div class="col-sm-5">
									<label class="control-label">FORNECIDO APÓS SALVAR O
										CADASTRO</label>
								</div>

								<div class="col-sm-4 checkProcess"
									style="display: none; padding-top: 7px;"></div>

							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Orgão Destino:</label>
								<div class="col-sm-5">
									<input type="text" class="form-control input-sm"
										value="${usuarioSessao.descGrupo}" disabled>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Local Destino:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm selectpicker" multiple="multiple"
										title="Selecione um ou mais setores" name="locDes">
										<option value="">--</option>
										<c:forEach var="slList" items="${setorLocalList}">
											<option value="${slList.idSL}">${slList.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Data abertura:</label>
								<div class="col-sm-2">
									<input type="text" class="form-control input-sm"
										value="${dataHoje}" disabled> <input type="hidden"
										name="dataIni" value="${dataHoje}"> <input
										type="hidden" name="dataFim" value="">
								</div>

								<label class="col-sm-2 control-label">Prioridade:</label>
								<div class="col-sm-2">
									<select class="form-control input-sm" name="prioridade"
										id="prioridade">
										<option value="0">NÃO</option>
										<option value="1">SIM</option>
									</select>
								</div>
							</div>

							<p class="breadcrumb-ged">Dados do Interessado / Envolvido /
								Cliente</p>
							<div class="form-group">
								<label class="col-sm-2 control-label">CNPJ/CPF:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="cpfCnpj" id="cpfCnpj" class="form-control input-sm"
										placeholder="Defina o tipo">
								</div>
								<div class="col-sm-4">
									<a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#consultaRequerente"> <span
										class="glyphicon glyphicon-search"></span> Pesquisar
									</a> <a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#novoRequerente" id="clienteCadAjaxButton"> <span
										class="glyphicon glyphicon-inbox"></span> Novo
									</a>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Nome/RazãoSocial:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="nomeRequerente" name="nome" class="form-control input-sm"
										placeholder="Confirme CPF/CNPJ acima" disabled> <input
										type="hidden" id="nomeRequerenteHidden" name="representante">
								</div>
							</div>

							<br>

							<p class="breadcrumb-ged">Assunto / Observação / Editor de
								Texto</p>

							<br>
							<div class="form-group">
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
									<button class="btn btn-success" type="submit">Cadastrar
										protocolo</button>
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
						<span class="fa fa-inbox"></span> Novo Requerente
					</h4>
				</div>
				<div class="modal-body" id="clienteCadAjax"></div>
			</div>
		</div>

	</div>


	<!-- Multiple select js -->
	<script src="web-files-new/js/bootstrap-select.min.js"></script>

	<%@ include file="//includes/scriptText.jsp"%>


</body>

</html>
