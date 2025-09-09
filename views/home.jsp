<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>



<!-- CHAT SUPORTE -->
<script src="//code.jivosite.com/widget/khmoo6mYrw" async></script>

</head>

<body>



	<!-- <script>
		/* $(document).ready(function() {
			
		}); */

		function set_cookie() {
			
			var now = new Date();
			var exp = new Date(now.getTime() + 30 * 60 * 1000);
			
			var status = '';
			
			document.cookie = 'ExpirationCookieTest=1; expires=' + exp.toUTCString();
			if (document.cookie && document.cookie.indexOf('ExpirationCookieTest=1') != -1) {
				status = 'Cookie successfully set. Expiration in 30 days';
				$('#modalCookie').modal('hide');
			} else {
				status = 'Cookie NOT set. Please make sure your browser is accepting cookies';
			}

			console.log(status);
		}

		function get_cookie() {
			var status = '';
			
			if (document.cookie && document.cookie.indexOf('ExpirationCookieTest=1') != -1) {
				status = 'Cookie is present';
			} else {
				status = 'Cookie is NOT present. It may be expired, or never set';
				$('#modalCookie').modal('show');
			}
			console.log(status);
		}
	</script>


	<div class="modal fade" id="modalCookie" tabindex="-1" role="dialog"
		aria-labelledby="exampleModalLabel" aria-hidden="true">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="exampleModalLabel">Política de
						Cookies</h5>
				</div>
				<div class="modal-body">

					<h4 class="text-justify">Este site armazena dados como cookies
						para habilitar a funcionalidade necessária, incluindo análises,
						segmentação e personalização.</h4>

				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-primary" onclick="set_cookie()">Aceitar</button>
				</div>
			</div>
		</div>
	</div> -->




	<div id="wrapper">

		<%@ include file="//includes/navbar.jsp"%>


		<c:if test="${not empty mensagem}">
			<div class="alerta animated bounceInRight">
				<p class="alerta-fechar text-right">×</p>
				<p class="alerta-mensagem">
					<i class="fa fa-fw fa-check" style="color: #00FF00;"></i>&nbsp&nbsp
					${mensagem}
				</p>
			</div>
		</c:if>


		<div id="page-wrapper">
			<div class="row">
				<div class="col-sm-12">
					<h3 class="page-header">caixa de ferramentas</h3>
				</div>
			</div>
			<div class="row">
			</div>

			<div class="row">
				<div class="col-sm-12">
					<div class="col-sm-12">

						<c:if test="${fn:contains(permissoesPerfil, 42)}">
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 6px 6px; background: #eee0;"
									href="sistema?page=processo&action=protocolarProcesso"> 
									<i
									class="fa fa-user"></i> 
									<p font-size:=15px> Atendimento </p> 
								</a>
							</div>
						</c:if>


						<div class="col-sm-3" style="margin-bottom: 10px;">
							<a href="sistema?page=home&consultaAdministrativa=true"
								class="btn btn-lg btn-default btn-block"
								style="padding: 6px 6px; background: #eee0;"> <i
								class="fa fa-search"></i> 
								<p font-size:=15px> Consulta </p>  
							</a>
						</div>

						<%-- <c:if test="${fn:contains(permissoesPerfil, 40)}"> --%>
						<!-- <div class="col-sm-3" style="margin-bottom: 10px;">
							<a class="btn btn-lg btn-default btn-block"
								style="padding: 20px 10px; background: #eee;" href="#"
								data-toggle="modal" data-target="#modalRequerimento"> <i
								class="fa fa-file-text-o"></i> Requerimento
							</a>
						</div> -->
						<%-- </c:if> --%>


						<c:if test="${fn:contains(permissoesPerfil, 38)}">
							<c:choose>
								<c:when test="${usuarioSessao.orgaoEmpresa==53}">
									<c:set var="link"
										value="sistema?page=processo&action=protocolarProcesso" />
								</c:when>
								<c:otherwise>
									<c:set var="link"
										value="sistema?page=processo&action=cadastrar" />
								</c:otherwise>
							</c:choose>
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 6px 6px; background: #eee0;" href="${link}">
									<i class="fa fa-clipboard"></i> 
									<p font-size:=15px> Ordem de serviço </p> 
								</a>
							</div>
						</c:if>


						<c:if test="${fn:contains(permissoesPerfil, 39)}">
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 6px 6px; background: #eee0;"
									href="sistema?page=upload&action=listarProcessoCliente"> <i
									class="fa fa-upload"></i> 
									<p font-size:=15px> Upload GED </p> 
								</a>
							</div>
						</c:if>


						<c:if test="${fn:contains(permissoesPerfil, 40)}">
							<!-- <div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 20px 10px; background: #eee;"
									href="sistema?page=processo&action=movimentar"> <i
									class="fa fa-folder-open"></i> Movimentação
								</a>
							</div> -->
						</c:if>


						<c:if test="${fn:contains(permissoesPerfil, 41)}">
							<!-- <div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 20px 10px; background: #eee;"
									href="sistema?page=processo&action=listarProcSemArq"> <i
									class="fa fa-search-minus"></i> Doc sem arquivo
								</a>
							</div> -->
						</c:if>


						<c:if test="${fn:contains(permissoesPerfil, 42)}">
							 <div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 6px 6px; background: #eee0;"
									href="sistema?page=protocolo"> <i class="fa fa-gavel"></i>
									<p font-size= 8px> Termos gerais de contrato</p>
								</a>
							</div> 
						</c:if>


						<c:if test="${fn:contains(permissoesPerfil, 43)}">
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 6px 6px; background: #eee0;"
									href="manuais/documentacao.pdf" target="_blank"> <i
									class="fa fa-graduation-cap"></i> 
									<p font-size:=15px> Tutorial </p>
								</a>
							</div>
						</c:if>

						<c:if test="${fn:contains(permissoesPerfil, 86)}">
							<!-- <div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 20px 10px; background: #eee;"
									href="sistema?page=convenio&action=cadastrarConvenioRequerente">
									<i class="fa fa-credit-card"></i> Convênio/Entidade
								</a>
							</div> -->
						</c:if>





						<%-- <c:if test="${fn:contains(permissoesPerfil, 89)}">
							<a href="http://177.19.248.173:8088/dataged2/dashboard.asp?orgao=${usuarioSessao.orgaoEmpresa}&local=${usuarioSessao.local}" target="_blank">
								<div class="col-sm-2 text-center">
									<div class="">
										<i class="fa fa fa-tasks fa-3x"></i>
									</div>
									Dashboard
								</div>
							</a>
						</c:if> --%>


						<c:if test="${usuarioSessao.descGrupo == 'DATAGED'}">
							<!-- <div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 20px 10px; background: #eee;"
									href="https://datastudio.google.com/s/lKWHynQ7Xa8"
									target="_blank"> <i class="fa fa-tasks"></i> Dashboard
								</a>
							</div> -->
						</c:if>


						<c:if test="${fn:contains(permissoesPerfil, 92)}">
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 6px 6px; background: #eee0;"
									href="sistema?page=eventoTarefa&action=cadastrarTarefa"> <i
									class="fa fa-pencil-square-o"></i>
									<p font-size:=15px> Tarefa </p> 
								</a>
							</div>
						</c:if>


						<c:if test="${fn:contains(permissoesPerfil, 92)}">
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 6px 6px; background: #eee0;" href="#"
									data-toggle="modal" data-target=".modal-agenda"
									id="getShowAgendaModal"> <i class="fa fa-calendar"></i>
									<p font-size:=15px> Agenda </p> 
								</a>
							</div>
						</c:if>

						<c:if test="${fn:contains(permissoesPerfil, 42)}">
<!-- 							<div class="col-sm-3" style="margin-bottom: 10px; pointer-events: none;     opacity: 0.5;"> -->
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 6px 6px; background: #eee0;"
									href="sistema?page=processo&action=protocolarProcessoFluxo"> 
									<i
									class="fa fa-edit"></i> 
									<p font-size:=15px> Fluxo de Documento </p> 
								</a>
							</div>
						</c:if>

						<c:if test="${usuarioSessao.orgaoEmpresaTribunal == 1}">
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a href="sistema?page=home&consultaJurisprudencia=true"
									class="btn btn-lg btn-default btn-block"
									style="padding: 20px 10px; background: #eee0;"> <i
									class="fa fa-search"></i> Consulta jurisprudência
								</a>
							</div>
						</c:if>

						<c:if test="${usuarioSessao.descGrupo == 'DATAGED' && usuarioSessao.nivel == 81}">
							<!-- <div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 20px 10px; background: #eee;"
									href="sistema?page=validate"> <i class="fa fa-file-o"></i>
									Validação PDF
								</a>
							</div> -->
						</c:if>
						
						<%-- <c:if test="${usuarioSessao.descGrupo == 'DATAGED' && usuarioSessao.nivel == 81}">
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 20px 10px; background: #eee;"
									href="sistema?page=printer-friendly"> <i class="fa fa-file-o"></i>
									Versão Impressão PDF
								</a>
							</div>
						</c:if> --%>
						
						<%-- <c:if test="${usuarioSessao.descGrupo == 'DATAGED' && usuarioSessao.nivel == 81}">
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 20px 10px; background: #eee;" target="_blank"
									href="https://demos.lacunasoftware.com/pt/demos/cades-signature-validation"> <i class="fa fa-file-o"></i>
									Validação CAdES
								</a>
							</div>
						</c:if> --%>
						
						<%-- <c:if test="${usuarioSessao.descGrupo == 'DATAGED' && usuarioSessao.nivel == 81}">
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
									style="padding: 20px 10px; background: #eee;" target="_blank"
									href="https://demos.lacunasoftware.com/pt/demos/cades-signature"> <i class="fa fa-file-o"></i>
									Assinatura CAdES
								</a>
							</div>
						</c:if> --%>
						
						<c:if test="${usuarioSessao.descGrupo == 'DATAGED' && usuarioSessao.nivel == 81}">
							<!-- <div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
								   style="padding: 20px 10px; background: #eee;"
								   href="sistema?page=AmpliaCert&action=emitir">
									<i class="fa fa-certificate"></i> Emitir Certificado
								</a>
							</div> -->
						</c:if> 
						
						<c:if test="${usuarioSessao.descGrupo == 'DATAGED' && usuarioSessao.nivel == 81}">
							<div class="col-sm-3" style="margin-bottom: 10px;">
								<a class="btn btn-lg btn-default btn-block"
								   style="padding: 6px 6px; background: #eee0;"
								   href="sistema?page=uploadmassa&action=cadastrar">
									<i class="fa fa-certificate"></i>
									<p font-size:=15px> Procuraçäo </p>  
								</a>
							</div>
						</c:if>
						
							<div class="col-sm-12">
								<h3 class="page-header">Dashboard workflow</h3>
							</div>	
						
					<div class="row">
				<div class="col-sm-12">
					<div class="col-sm-12">

						<div class="col-md-3 col-sm-6 col-xs-12">
							<a
								href="sistema?page=workflow&action=caixaAnalise&tipo=normal&abaNormal=active"
								class="info-box" style="background:#747574;"> <span class="info-box-icon" > <i
									class="fa fa-fw fa-binoculars"></i></span>
								<div class="info-box-content">
									<span class="info-box-number">${caixaAnalise}</span> <span
										class="info-box-text-white">Documentos em análise</span>
								</div>	
							</a>
						</div>
						<div class="col-md-3 col-sm-6 col-xs-12">
							<a href="sistema?page=processo&action=caixaSaida"
								class="info-box" style="background:#1fcf1f;"> <span class="info-box-icon"> <i
									class="fa fa-fw fa-external-link"></i></span>
								<div class="info-box-content">
									<span class="info-box-number">${valorCaixaSaida}</span> <span
										class="info-box-text-white">Documentos concluidos</span>
								</div>
							</a>
						</div>
						<div class="col-md-3 col-sm-6 col-xs-12">
							<a href="sistema?page=workflow&action=itensEnviadosDetalhado"
								class="info-box" style="background:#d11815;"> <span class="info-box-icon"> <i
									class="fa fa-fw fa-share"></i></span>
								<div class="info-box-content">
									<span class="info-box-number">${valorItensEnviados}</span> <span
										class="info-box-text-white">Documentos pendentes</span>
								</div>
							</a>
						</div>
						<div class="col-md-3 col-sm-6 col-xs-12">
							<a href="sistema?page=processo&action=arquivados"
								class="info-box" style="background:#224de6;"> <span class="info-box-icon"> <i
									class="fa fa-fw fa-check-square-o"></i></span>
								<div class="info-box-content">
									<span class="info-box-number">${processoArquivado}</span> <span
										class="info-box-text-white">Documentos arquivados</span>
								</div>
							</a>
						</div>

					</div>
				</div>
			</div>
					</div>
				</div>
			</div>

		<%-- 	<div class="row">
				<div class="col-sm-12">
					<h3 class="page-header">Consulta Dataged</h3>
				</div>
			</div>


			<div class="row">
				<c:if test="${fn:contains(permissoesPerfil, 44)}">
					<form class="form-horizontal" method="post"
						action="sistema?page=consulta">
						<input type="hidden" name="action" value="consultarProcesso">

						<div class="form-group">
							<label class="col-sm-2 control-label">Local:</label>
							<div class="col-sm-5">
								<select class="form-control input-sm selectpicker" name="locDes"
									id="prioridade">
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
										<label class="col-sm-2 control-label">cliente:</label>
										<div class="col-sm-6">
											<input type="text" class="form-control input-sm consultbox" name="requerente"
												placeholder="Digite o nome do requerente">
										</div>
									</div>
-->


						<div class="form-group">
							<label class="col-sm-2 control-label">Conteúdo OBS:</label>
							<div class="col-sm-6">
								<input type="text" name="texto" class="form-control input-sm"
									placeholder="Conteúdo da Observação">
							</div>
						</div>

						<div class="form-group">
							<label class="col-sm-2 control-label">Conteúdo OCR:</label>
							<div class="col-sm-6">
								<input type="text" name="textoOcr" class="form-control input-sm"
									placeholder="Conteúdo OCR de documento">
							</div>
						</div>



						<div class="form-group">
							<label class="col-sm-2 control-label">Status:</label>
							<div class="col-sm-2">
								<select class="form-control input-sm selectpicker" name="status"
									id="prioridade">
									<option value="99">--Todos--</option>
									<option value="0">Aberto</option>
									<option value="2">Arquivado</option>
									<option value="1">Em andamento</option>
									<!--<option value="9">Arquivo Permanente</option> -->
								</select>
							</div>
						</div>

						<hr>


						<div class="form-group">
							<div class="col-sm-2"></div>
							<div class="col-sm-10">
								<label class="container" style="font-weight: normal;">Consultar
									no modo de impressão ou exportação <input type="checkbox"
									name="imprimirExportar"> <span class="checkmark"></span>
								</label>
							</div>
						</div>

						<div class="form-group">
							<div class="col-sm-10 col-sm-offset-2">
								<button class="btn btn-primary" type="submit">
									&nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
								</button>
							</div>
						</div>

					</form>
				</c:if>
			</div> --%>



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
						<i class="fa fa-search"></i> Consulta cliente/entidade
					</h4>
				</div>
				<div class="modal-body form-horizontal">

					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								id="nomeClienteConsult" name="clienteModal"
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

	<div class="modal fade" id="imagemInformação" tabindex="-1"
		role="dialog" aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document" style="width:1000px">
			<div class="modal-content">
				<div class="modal-body form-horizontal">
					<img src="web-files-new/img/info-Tecnica.jpg" width="100%">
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
											<th>Cliente/Entidade</th>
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
