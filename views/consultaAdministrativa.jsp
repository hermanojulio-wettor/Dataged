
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
			<div class="row">
				<div class="col-lg-12">
					<h3 class="page-header">
						<i class="fa fa-fw fa-search"></i> Consultas administrativas
					</h3>
				</div>
			</div>

			<div class="row">
				<c:if test="${not empty mensagem}">
					<div class="alerta animated bounceInRight">
						<p class="alerta-fechar text-right">×</p>
						<p class="alerta-mensagem">
							<i class="fa fa-fw fa-check" style="color: #00FF00;"></i>&nbsp&nbsp
							${mensagem}
						</p>
					</div>
				</c:if>

				<div class="col-md-12">

					
					<p class="breadcrumb-ged">Consultas administrativas</p>
					<br>

					<div class="col-sm-12">

						<!-- Nav tabs -->
						<ul class="nav nav-tabs" role="tablist">
							<c:if test="${fn:contains(permissoesPerfil, 44)}">
								<li role="presentation" class="active"><a href="#processo"
									aria-controls="processo" role="tab" data-toggle="tab">Consulta
										Dataged</a></li>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 45)}">
								<li role="presentation"><a href="#cliente"
									aria-controls="cliente" role="tab" data-toggle="tab">Consulta
										Cliente</a></li>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 46)}">
								<li role="presentation"><a href="#documento"
									aria-controls="documento" role="tab" data-toggle="tab">Consulta
										Arquivos</a></li>
							</c:if>
							<li role="presentation"><a href="#guarda"
								aria-controls="guarda" role="tab" data-toggle="tab">Consulta
									Guarda</a></li>
							<li role="presentation"><a href="#convenio"
								aria-controls="guarda" role="tab" data-toggle="tab">Consulta
									Convênio/Cliente</a></li>
						</ul>

						<!-- Tab panes -->
						<div class="tab-content">

							<c:if test="${fn:contains(permissoesPerfil, 44)}">
								<div role="tabpanel" class="tab-pane fade in active"
									id="processo">
									<br> <br>
									<form class="form-horizontal" method="post"
										action="sistema?page=consulta">
										<input type="hidden" name="action" value="consultarProcesso">

										<div class="form-group">
											<label class="col-sm-2 control-label">Local:</label>
											<div class="col-sm-5">
												<select class="form-control input-sm selectpicker"
													name="locDes" id="prioridade">
													<option value="">--</option>
													<c:forEach var="slList" items="${setorLocalList}">
														<option value="${slList.idSL}">${slList.descricao}</option>
													</c:forEach>
												</select>
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label">Organizador:</label>
											<div class="col-sm-5">
												<select class="form-control input-sm selectpicker"
													name="organizador">
													<option value="">--</option>
													<c:forEach var="list" items="${usuList}">
														<option value="${list.idUsuario}">${list.usuario}</option>
													</c:forEach>
												</select>
											</div>
										</div>


										<div class="form-group">
											<label class="col-sm-2 control-label">Período:</label>
											<div class="col-sm-2">
												<input type="text" id="datepicker1"
													class="form-control input-sm" name="dataIni"
													placeholder="Início DD/MM/AAAA">
											</div>
											<div class="col-sm-2">
												<input type="text" id="datepicker2"
													class="form-control input-sm" name="dataFim"
													placeholder="Fim DD/MM/AAAA">
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label">Assunto:</label>
											<div class="col-sm-5">
												<select class="form-control input-sm selectpicker"
													name="assunto" id="prioridade">
													<option value="">--</option>
													<c:forEach var="assunto" items="${assuntoList}">
														<option value="${assunto.idAssunto}">${assunto.descricao}</option>
													</c:forEach>
												</select>
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label">Documento:</label>
											<div class="col-sm-4">
												<input type="text" name="numeroPro"
													class="form-control input-sm" placeholder="Documento">
											</div>
										</div>



										<div class="form-group">
											<label class="col-sm-2 control-label">Nome:</label>
											<div class="col-sm-4">
												<input type="text" style='text-transform: uppercase'
													id="nomeRequerente" name="requerente"
													class="form-control input-sm"
													placeholder="Selecione o requerente ao lado"
													readonly="readonly">
												<!-- <input type="hidden" id="nomeRequerenteHidden" name="requerente"> -->
											</div>
											<div class="col-sm-2">
												<a class="btn btn-default btn-sm" data-toggle="modal"
													data-target="#consultaRequerente"> <span
													class="glyphicon glyphicon-search"></span> Pesquisar
												</a>
											</div>
										</div>




										<!-- <div class="form-group">
											<label class="col-sm-2 control-label">Requerente:</label>
											<div class="col-sm-6">
												<input type="text" class="form-control input-sm consultbox" name="requerente"
													placeholder="Digite o nome do requerente">
											</div>
										</div>
 -->


										<div class="form-group">
											<label class="col-sm-2 control-label">Conteúdo OBS:</label>
											<div class="col-sm-6">
												<input type="text" name="texto"
													class="form-control input-sm"
													placeholder="Conteúdo da Observação">
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label">Conteúdo OCR:</label>
											<div class="col-sm-6">
												<input type="text" name="textoOcr"
													class="form-control input-sm"
													placeholder="Conteúdo OCR de documento">
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label">Status:</label>
											<div class="col-sm-2">
												<select class="form-control input-sm selectpicker"
													name="status" id="prioridade">
													<option value="99">--Todos--</option>
													<option value="0">Aberto</option>
													<option value="1">Em andamento</option>
													<option value="2">Arquivado</option>
													<!--<option value="9">Arquivo Permanente</option> -->
												</select>
											</div>
										</div>

										<hr>
										<div class="form-group">
											<div class="col-sm-10 col-sm-offset-2">
												<button class="btn btn-primary" type="submit">
													&nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
												</button>
											</div>
										</div>

									</form>

								</div>
							</c:if>

							<c:if test="${fn:contains(permissoesPerfil, 45)}">
								<div role="tabpanel" class="tab-pane fade" id="cliente">

									<form class="form-horizontal" method="post"
										action="sistema?page=cliente">
										<input type="hidden" name="action" value="consultaCompleta">
										<br> <br>

										<div class="form-group">
											<label class="col-sm-2 control-label">Nome:</label>
											<div class="col-sm-6">
												<input type="text" name="pessoa"
													class="form-control input-sm"
													placeholder="Consultar pessoa...">
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label"></label>
											<div class="col-sm-4 inputFile">
												<div class="radio">
													<label> <input type="radio" name="optionsRadios"
														id="radioOabAjax" value="oab"> OAB
													</label> &nbsp; <label> <input type="radio"
														name="optionsRadios" id="radioCpfAjax" value="cpf">
														CPF
													</label> &nbsp; <label> <input type="radio"
														name="optionsRadios" id="radioCnpjAjax" value="cnpj">
														CNPJ
													</label>
												</div>
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label">CPF/CNPJ:</label>
											<div class="col-sm-3">
												<input type="text" style='text-transform: uppercase'
													name="cpfCnpj" id="cpfCnpj" class="form-control input-sm "
													placeholder="Defina o tipo">
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label">E-mail:</label>
											<div class="col-sm-5">
												<input type="text" name="email"
													class="form-control input-sm" placeholder="E-mail">
											</div>
										</div>

										<hr>
										<div class="form-group">
											<div class="col-sm-10 col-sm-offset-2">
												<button class="btn btn-primary" type="submit">
													&nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
												</button>
											</div>
										</div>

									</form>

								</div>
							</c:if>

							<c:if test="${fn:contains(permissoesPerfil, 46)}">
								<div role="tabpanel" class="tab-pane fade" id="documento">

									<form class="form-horizontal" method="post" id="consultaDoc" target="_blank"
										action="sistema?page=consulta">
										<input type="hidden" name="action" value="consultaDocs">
										<br> <br>

										<div class="form-group">
											<label class="col-sm-2 control-label">Período:</label>
											<div class="col-sm-2">
												<input type="text" id="datepicker3"
													class="form-control input-sm data" name="dataIniArq"
													placeholder="Início DD/MM/AAAA">
											</div>
											<div class="col-sm-2">
												<input type="text" id="datepicker4"
													class="form-control input-sm data" name="dataFimArq"
													placeholder="Fim DD/MM/AAAA">
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label">Nome do
												arquivo:</label>
											<div class="col-sm-4">
												<input type="text" name="arquivo"
													class="form-control input-sm" placeholder="Arquivo">
											</div>
										</div>

										<c:choose>
										<c:when test="${usuarioSessao.descNivel == 'ADMINISTRADOR'}">
											<div class="form-group">
												<label class="col-sm-2 control-label">Setor:</label>
												<div class="col-sm-5">
													<select class="form-control input-sm selectpicker"
														name="setorArq" id="setorArq">
														<option value="">--</option>
														<c:forEach var="slList" items="${setorLocalList}">
															<option value="${slList.idSL}">${slList.descricao}</option>
														</c:forEach>
													</select>
												</div>
											</div>
											</c:when>
											<c:otherwise>
												<div class="form-group">
												<label class="col-sm-2 control-label">Setor:</label>
												<div class="col-sm-5">
													<select class="form-control input-sm selectpicker"
														name="setorArq" id="setorArq">
														<option value="">--</option>
														<option value="${usuarioSessao.local}">${usuarioSessao.descLocal}</option>
													</select>
												</div>
											</div>
											</c:otherwise>
										</c:choose>

										<div class="form-group">
											<label class="col-sm-2 control-label">Usuário:</label>
											<div class="col-sm-5">
												<select class="form-control input-sm selectpicker"
													name="usuario">
													<option value="">--</option>
													<c:forEach var="list" items="${usuList}">
														<option value="${list.cpfCnpj}">${list.usuario}</option>
													</c:forEach>
												</select>
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label">OCR:</label>
											<div class="col-sm-6">
												<input type="text" name="ocr" class="form-control input-sm"
													placeholder="Conteúdo do arquivo">
											</div>
										</div>

										<div class="form-group">
											<label class="col-sm-2 control-label">&nbsp</label>
											<div class="col-sm-4">
												<input type="checkbox" name="total"> Somente valores
											</div>
										</div>

										<hr>
										<div class="form-group">
											<div class="col-sm-10 col-sm-offset-2">
												<button class="btn btn-primary" type="submit">
													&nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
												</button>
											</div>
										</div>

									</form>

								</div>
							</c:if>

							<!-- ini guarda -->

							<div role="tabpanel" class="tab-pane fade" id="guarda">
								<br> <br>
								<form class="form-horizontal" method="post"
									action="sistema?page=consulta">
									<input type="hidden" name="action"
										value="consultarProcessoGuarda">

									<div class="form-group">
										<label class="col-sm-2 control-label">Galpão:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm selectpicker"
												name="galpaoGuarda" id="prioridade">
												<option value="">--Selecione--</option>
												<c:forEach var="galpao" items="${galpaoList}">
													<c:choose>
														<c:when test="${usuarioSessao.orgaoEmpresa==49}">
															<c:if test="${galpao.id==4}">
																<option value="${galpao.codigo}" selected="selected">${galpao.descricao}</option>
															</c:if>
															<c:if test="${galpao.id!=4}">
																<option value="${galpao.codigo}">${galpao.descricao}</option>
															</c:if>
														</c:when>
														<c:otherwise>
															<option value="${galpao.codigo}">${galpao.descricao}</option>
														</c:otherwise>
													</c:choose>
												</c:forEach>
											</select>
										</div>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">Rua:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm selectpicker"
												name="ruaGuarda" id="prioridade">
												<option value="">--Selecione--</option>
												<c:forEach var="rua" items="${ruaList}">
													<option value="${rua.codigo}">${rua.descricao}</option>
												</c:forEach>
											</select>
										</div>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">Bloco:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm selectpicker"
												name="blocoGuarda" id="prioridade">
												<option value="">--Selecione--</option>
												<c:forEach var="bloco" items="${blocoList}">
													<option value="${bloco.codigo}">${bloco.descricao}</option>
												</c:forEach>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">Andar:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm selectpicker"
												name="andarGuarda" id="prioridade">
												<option value="">--Selecione--</option>
												<c:forEach var="andar" items="${andarList}">
													<option value="${andar.codigo}">${andar.descricao}</option>
												</c:forEach>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">Pilha/Palete:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm selectpicker"
												name="paleteGuarda" id="prioridade">
												<option value="">--Selecione--</option>
												<c:forEach var="palete" items="${paleteList}">
													<option value="${palete.codigo}">${palete.descricao}</option>
												</c:forEach>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">Caixa:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm selectpicker"
												name="caixaGuarda" id="prioridade">
												<option value="">--Selecione--</option>
												<c:forEach var="caixa" items="${caixaList}">
													<option value="${caixa.codigo}">${caixa.descricao}</option>
												</c:forEach>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">Organizador:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm selectpicker"
												name="organizador">
												<option value="">--Selecione--</option>
												<c:forEach var="list" items="${usuList}">
													<option value="${list.idUsuario}">${list.usuario}</option>
												</c:forEach>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">Status Guarda:</label>
										<div class="col-sm-2">
											<select class="form-control input-sm selectpicker"
												name="statusGuarda" id="prioridade">
												<option value="99" selected="selected">--Selecione--</option>
												<option value="0">Armazenado</option>
												<option value="1">Em cliente</option>
												<option value="2">Digitalizado</option>
												<option value="9">Descartado</option>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">RFID:</label>
										<div class="col-sm-3">
											<input type="text" style='text-transform: uppercase'
												style='text-transform:uppercase' name="rfid"
												class="form-control input-sm" placeholder="rfid">
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">Caixa Física:</label>
										<div class="col-sm-3">
											<input type="number" name="caixaFisica"
												class="form-control input-sm" placeholder="Caixa Física">
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">Imprimir:</label>
										<div class="col-sm-2">
											<select class="form-control input-sm selectpicker"
												name="imprimir" id="prioridade">
												<option value="NAO">NÃO</option>
												<option value="SIM">SIM</option>
											</select>
										</div>
									</div>


									<hr>
									<div class="form-group">
										<div class="col-sm-10 col-sm-offset-2">
											<button class="btn btn-primary" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
											</button>
										</div>
									</div>

								</form>

							</div>

							<!-- fim guarda -->


							<!-- ini convenio -->

							<div role="tabpanel" class="tab-pane fade" id="convenio">
								<br> <br>
								<form class="form-horizontal" method="post"
									action="sistema?page=convenio">
									<input type="hidden" name="action"
										value="listarConsultarConvenioRequerente">


									<div class="form-group">
										<label class="col-sm-3 control-label">Lista de
											convênio:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm selectpicker"
												data-live-search="true" name="convenio">
												<option value="">--</option>
												<c:forEach var="convenio" items="${convenioList}">
													<option value="${convenio.idConvenio}">${convenio.categoria}
														- ${convenio.descConvenio}</option>
												</c:forEach>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-3 control-label">Lista de
											requerente:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm selectpicker"
												data-live-search="true" name="cliente">
												<option value="">--</option>
												<c:forEach var="cliente" items="${clienteList}">
													<option value="${cliente.idCliente}">${cliente.nome}</option>
												</c:forEach>
											</select>
										</div>
									</div>

									<!-- <div class="form-group">
										<label class="col-sm-3 control-label">Data utilização:</label>
										<div class="col-sm-3">
											<input type="text" name="dataUtilizacao" id="datepicker3" class="form-control input-sm"
												placeholder="DD/MM/AAAA">
										</div>
									</div> -->

									<div class="form-group">
										<label class="col-sm-3 control-label">Período
											Contratacao:</label>
										<div class="col-sm-2">
											<input type="text" id="datepicker5"
												class="form-control input-sm" name="dataIniConvContrata"
												placeholder="Início DD/MM/AAAA">
										</div>
										<div class="col-sm-2">
											<input type="text" id="datepicker6"
												class="form-control input-sm" name="dataFimConvContrata"
												placeholder="Fim DD/MM/AAAA">
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-3 control-label">Período
											utilização:</label>
										<div class="col-sm-2">
											<input type="text" id="datepicker7"
												class="form-control input-sm" name="dataIniConvUtiliza"
												placeholder="Início DD/MM/AAAA">
										</div>
										<div class="col-sm-2">
											<input type="text" id="datepicker8"
												class="form-control input-sm" name="dataFimConvUtiliza"
												placeholder="Fim DD/MM/AAAA">
										</div>
									</div>



									<hr>
									<div class="form-group">
										<div class="col-sm-9 col-sm-offset-3">
											<button class="btn btn-primary" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
											</button>
										</div>
									</div>

								</form>

							</div>

							<!-- fim convenio -->









						</div>

					</div>


				</div>
			</div>

			<br> <br>


		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->


<%-- 	<c:if test="${not empty eventos}">
		<script type="text/javascript">
			$(window).on('load', function() {
				$('.modal-agenda').modal('show');
				$.ajax({
					url : 'ajax',
					data : {
						getAgendaPage : true
					},
					success : function(dados) {
						$('#agendaShow').show();
						setTimeout(function() {
							$('#agendaShow').html(dados);
						}, 500);
					}
				});
			});
		</script>
	</c:if> --%>



	<script>
		$(document).on('click', '#getShowAgendaModal', function() {
			$.ajax({
				url : 'ajax',
				data : {
					getAgendaPage : true
				},
				success : function(dados) {
					$('#agendaShow').show();
					setTimeout(function() {
						$('#agendaShow').html(dados);
					}, 500);
				}
			});
		});
	</script>
	<div class="modal fade modal-agenda" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">Agenda</h4>
				</div>
				<div class="modal-body">
					<div id="agendaShow" style="display: none;"></div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
				</div>

			</div>
		</div>
	</div>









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








	<!-- Large modal -->

	<c:if test="${not empty alertaList}">

		<script type="text/javascript">
			$(window).on('load', function() {
				 $('.bs-example-modal-lg').modal('show');
			});
		</script>


		<div class="modal fade bs-example-modal-lg" tabindex="-1"
			role="dialog" aria-labelledby="myLargeModalLabel">
			<div class="modal-dialog modal-lg" role="document">
				<div class="modal-content">
					<div class="modal-header">
						<button type="button" class="close" data-dismiss="modal"
							aria-label="Close">
							<span aria-hidden="true">&times;</span>
						</button>
						<h4 class="modal-title" id="myModalLabel">Alertas e
							prioridades</h4>
					</div>
					<div class="modal-body">



						<p class="breadcrumb-ged">Listagem</p>

						<c:choose>
							<c:when test="${empty alertaList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
									Nenhum resultado encontrado para a pesquisa realizada!
								</div>
							</c:when>
							<c:otherwise>

								<table class="table">
									<thead>
										<tr>
											<th>Documento</th>
											<th>Requerente</th>
											<th>Assunto</th>
											<th class="col-sm-1 text-center">Abertura</th>
											<th class="col-sm-1 text-center">Recebido</th>
											<th class="col-sm-1 text-center">Dias</th>
											<th class="col-sm-1 text-center">Ação</th>
										</tr>
									</thead>
									<tbody class='borderless'>
										<c:forEach items="${alertaList}" var="dados" varStatus="i">
											<c:choose>
												<c:when test="${i.count % 2 == 0}">
													<c:set var='cor' value='#EEEEEE' />
												</c:when>
												<c:otherwise>
													<c:set var='cor' value='#FFFFFF' />
												</c:otherwise>
											</c:choose>

											<c:choose>
												<c:when test="${dados.flagTrami == 0}">
													<c:set var='negrito' value='bold' />
												</c:when>
												<c:otherwise>
													<c:set var='negrito' value='normal' />
												</c:otherwise>
											</c:choose>

											<tr style="background: ${cor}; font-weight: ${negrito};">
												<td><c:if test="${dados.prioridade == 1}">
														<span class="fa fa-star" style="color: #f0ad4e;"></span>
													</c:if>${dados.numero}</td>
												<td>${dados.nomeCli}</td>
												<td>${dados.descAssunto}</td>
												<td class="col-sm-1 text-center">${dados.dataTextIni}</td>
												<td class="col-sm-2 text-center"><fmt:formatDate
														value="${dados.dataRec}" type="date"
														pattern="dd/MM/yyyy HH:mm" /></td>
												</td>
												<td class="text-center">${dados.dias}</td>
												<td class="col-sm-1 text-center">
													<div class="btn-group">
														<button type="button"
															class="btn btn-default btn-xs dropdown-toggle"
															data-toggle="dropdown">
															&nbsp<i class="fa fa-bars"></i>&nbsp
														</button>
														<ul class="dropdown-menu">

															<li>
																<form action="sistema?page=processo" method="post">
																	<input type="hidden" name="action" value="visualizar">
																	<input type="hidden" name="registro"
																		value="${dados.numPro}"> <input type="hidden"
																		name="tramitacao" value="true"> <input
																		type="hidden" name="numPro" value="${dados.numPro}">
																	<input type="hidden" name="processo"
																		value="${dados.numero}"> <input type="hidden"
																		name="idTrami" value="${dados.idGedTramita}">
																	<input type="hidden" name="flag"
																		value="${dados.flagTrami}">
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip"
																		title="Visualizar e Movimentar esse processo: ${dados.numero}">
																		<i class="fa fa-eye"></i>&nbsp Documentação Eletrônica
																	</button>
																</form>
															</li>

														</ul>
													</div>

												</td>
											</tr>

											<tr style="background: ${cor}; font-weight: ${negrito};">
												<td colspan="6"><small>Último local:
														${dados.locTramiDesc} &nbsp-&nbsp <fmt:formatDate
															value="${dados.dataTrami}" type="date"
															pattern="dd/MM/yyyy HH:mm" /> &nbsp|&nbsp Enviado por:
														${dados.usuTrami} &nbsp|&nbsp <c:if
															test="${not empty dados.dataAviso}">
															<c:choose>
																<c:when
																	test="${dados.qtdeDiasCorridos >= dados.qtdeDiasAviso && dados.qtdeDiasCorridos < dados.qtdeDiasVenc}">
																	<i class="fa fa-flag fa-lg" style="color: #f0ad4e;"></i>
																</c:when>
																<c:when
																	test="${dados.qtdeDiasCorridos >= dados.qtdeDiasVenc}">
																	<i class="fa fa-flag fa-lg" style="color: #d9534f;"></i>
																</c:when>
																<c:otherwise>
																	<i class="fa fa-flag fa-lg" style="color: #5cb85c;"></i>
																</c:otherwise>
															</c:choose>
																	&nbspFase: ${dados.descricaoFase} &nbsp&nbsp
																	Aviso: ${dados.dataAviso} &nbsp&nbsp
																	Vencimento: ${dados.dataVenc} &nbsp&nbsp									
															</c:if>

												</small></td>
												<td colspan="1" class="col-sm-1 text-center">&nbsp;</td>
											</tr>

										</c:forEach>
									</tbody>
								</table>

							</c:otherwise>
						</c:choose>





























					</div>
					<div class="modal-footer">
						<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
					</div>
				</div>
			</div>
		</div>

	</c:if>













	<div class="modal fade" tabindex="-1" role="dialog"
		id="modalRequerimento">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Tipo de requerimento</h4>
				</div>
				<div class="modal-body">

					<p>&nbsp</p>

					<div class="col-sm-6 text-center">
						<a
							href="sistema?page=processo&action=requerimentoProcesso&requerimentoAutorizacao=true"
							type="button" class="btn btn-primary btn-block">Com
							autorização</a> <br> <a id="example-popover-2" tabindex="0"
							title="Tipos de requerimento com autorização" role="button"
							data-trigger="focus" data-placement="bottom">Mais detalhes</a>

						<div class="text-left" id="popover_content_wrapper"
							style="display: none;">
							<p>- Convers&atilde;o de 1/3 de f&eacute;rias em
								pec&uacute;nia;</p>
							<p>- Antecipa&ccedil;&atilde;o / Posterga&ccedil;&atilde;o
								(Reprograma&ccedil;&atilde;o) de f&eacute;rias;</p>
							<p>- Antecipa&ccedil;&atilde;o de 1&deg; parcela da
								gratifica&ccedil;&atilde;o natalina (13&deg; sal&aacute;rio).</p>
						</div>
					</div>
					<div class="col-sm-6 text-center">
						<a
							href="sistema?page=processo&action=requerimentoProcesso&requerimentoAutorizacao=false"
							type="button" class="btn btn-primary btn-block">Sem
							autorização</a>
					</div>

					<p>&nbsp</p>

				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
				</div>
			</div>
			<!-- /.modal-content -->
		</div>
		<!-- /.modal-dialog -->
	</div>



</body>

</html>
