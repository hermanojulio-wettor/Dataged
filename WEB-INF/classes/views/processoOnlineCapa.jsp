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
	
		<%@ include file="//includes/navbar-processoOnline.jsp"%>

		<div id="page-wrapper2">

			<div class="container-fluid">


				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<i class="fa fa-fw fa-inbox"></i> ${dadosProc.descAssunto}:<small><b>${dadosProc.numero}</b>
							</small>
							
							<div class="pull-right">
								<form action="sistema?page=generatorprocess" method="post">
									<input type="hidden" name="numpro" value="${dadosProc.numPro}"> 
									<input type="hidden" name="processo" value="${dadosProc.numero}">
									<c:if test="${fn:contains(permissoesPerfil, 53)}">
										<button class="btn btn-default btn-xs" type="submit">
											<i class="fa fa-file-pdf-o" aria-hidden="true"></i> Gerar Processo
										</button>
									</c:if>
								</form>
							</div>
							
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

					<c:if test="${not empty erro}">
						<div class="col-lg-12">
							<div class="alert alert-danger alert-dismissable" id="newCall">
								<button type="button" class="close" data-dismiss="alert"
									aria-hidden="true">×</button>
								<i class="fa fa-times"></i> ${erro}
							</div>
						</div>
					</c:if>

					<div class="col-sm-12">

						<!-- <ol class="breadcrumb">
							<li><a href="sistema?page=home">Home</a></li>
							<li><a href="sistema?page=processo&action=cadastrar">Novo
									Processo</a></li>
							<li><a href="sistema?page=processo&action=listar">Listar
									Processos</a></li>
						</ol> -->

						<!-- Nav tabs -->
						<ul class="nav nav-tabs" role="tablist">
							
							<li role="presentation" class="active"><a href="#processo"
								aria-controls="processo" role="tab" data-toggle="tab">Dados
									do Documento</a></li>
																		
							<c:if test="${fn:contains(permissoesPerfil, 69)}">
								<li role="presentation"><a href="#tramitacao" aria-controls="tramitacao" role="tab"
									data-toggle="tab">Tramitação</a></li>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 70)}">
								<li role="presentation"><a href="#movimentacao" aria-controls="movimentacao" role="tab"
									data-toggle="tab">Movimentação</a></li>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 71)}">
								<li role="presentation"><a href="#documentos" aria-controls="documentos" role="tab"
									data-toggle="tab">Documentos</a></li>
							</c:if>
							
							<c:if test="${fn:contains(permissoesPerfil, 72)}">
								<li role="presentation"><a href="#uploadGed" aria-controls="uploadGed" role="tab"
									data-toggle="tab">Upload GED</a></li>
							</c:if>					
						</ul>

						<!-- Tab panes -->
						<div class="tab-content">

							<div role="tabpanel" class="tab-pane fade in active"
								id="processo">
								<br>
								<p class="breadcrumb-ged">Informações Gerais</p>

								<div class="container-fluid">


									<label class="col-xs-2 text-right">Protocolo:</label>
									<p class="col-xs-1">${dadosProc.numPro}${dadosProc.anoPro}&nbsp</p>

									<label class="col-xs-5 text-right">Data de Cadastro:</label>
									<p class="col-xs-0">
										<fmt:formatDate value="${dadosProc.dataCadastro}" type="date"
											pattern="dd/MM/yyyy HH:mm" />
									</p>
									
									<label class="col-xs-2 text-right">Número:</label>
									<p class="col-xs-10">${dadosProc.numero}&nbsp</p>										
									
									<c:choose>
									    <c:when test="${usuarioSessao.orgaoEmpresa==53}">
									    	
									    	<label class="col-xs-2 text-right">Ordem de Compra:</label>
									<p class="col-xs-10">${dadosProc.ordemCompra}&nbsp</p>									    
									       
									    </c:when>								    
									    
									</c:choose>


									<label class="col-xs-2 text-right">Assunto:</label>
									<p class="col-xs-10">${dadosProc.descAssunto}&nbsp</p>
									<label class="col-xs-2 text-right">Orgão:</label>
									<p class="col-xs-10">${dadosProc.orgaoDestDesc}&nbsp</p>
									<label class="col-xs-2 text-right">Local destino:</label>
									<p class="col-xs-10">${dadosProc.localDestDesc}&nbsp</p>									
									
									<label class="col-xs-2 text-right">Local Origem:</label>
									<p class="col-xs-10">${dadosProc.localRespDesc}&nbsp</p>
									
									<label class="col-xs-2 text-right">Responsável:</label>
									<p class="col-xs-10">${dadosProc.emailRes}&nbsp</p>


									<label class="col-xs-2 text-right">Data Início:</label> <label
										class="col-xs-1 text-left">${dadosProc.dataTextIni}&nbsp</label>
									<label class="col-xs-2 text-right">Data Fim:</label> <label
										class="col-xs-1 text-left">${dadosProc.dataTextFim}&nbsp</label>
									<label class="col-xs-2 text-right">StatusPro:</label>
									<c:choose>
										<c:when test="${dadosProc.statusPro == 0}">
											<p class="col-xs-1 label label-success">Aberto</p>
										</c:when>
										<c:when test="${dadosProc.statusPro == 1}">
											<p class="col-xs-1 label label-success">Andamento</p>
										</c:when>
										<c:when test="${dadosProc.statusPro == 2}">
											<span class="col-xs-1 label label-default">Arquivado</span>
										</c:when>
										<c:when test="${dadosProc.statusPro == 9}">
											<span class="col-xs-2 label label-danger">Arquivo
												Permanente</span>
										</c:when>
									</c:choose>

									

								</div>
								
								<br>
								<c:if test="${not empty juntadaList}">
									<p class="breadcrumb-ged" id="cabecalhoListJuntada">
										Juntada
										<button class="btn btn-default btn-xs" id="juntadaList"
											data-value="${dadosProc.numPro}">
											<i class="fa fa-refresh "></i> Atualizar
										</button>
										<%-- <span class="pull-right">Total de registros: ${contador}</span> --%>
									</p>
									<div id="listaJuntada">
										<%@ include file="processoListAjaxJuntada.jsp"%>
									</div>
									<br />
								</c:if>

								<div class="breadcrumb-ged clearfix">Dados do Cliente</div>
								<div class="container-fluid">
									<label class="col-sm-2 text-right">CPF/OAB:</label>
									<p class="col-sm-10">${dadosProc.codReq}&nbsp</p>
									<label class="col-sm-2 text-right">Nome:</label>
									<p class="col-sm-10">${dadosProc.nomeCli}&nbsp</p>
									<%-- <label class="col-sm-2 text-right">Razão Social:</label>
									<p class="col-sm-10">${dadosProc.razaoSocial}&nbsp</p> --%>
								</div>						
								


								<div class="breadcrumb-ged clearfix">Observação
									</div>
								<div class="container-fluid">
									<!-- <label class="col-sm-2 text-right">Obs.:</label> -->

									<%-- <div class="col-sm-10">${dadosProc.obs}&nbsp</div> --%>

									<label class="col-sm-1 text-right"></label>

									<div class="col-sm-10">${dadosProc.obs}&nbsp</div>
								</div>

							</div>


							<c:if test="${fn:contains(permissoesPerfil, 69)}">
								<div role="tabpanel" class="tab-pane fade" id="tramitacao">
	
									<br>
									<div class="breadcrumb-ged clearfix">
										Listagem das Tramitações
										<button class="btn btn-default btn-xs" id="atualizarTramitacao"
											data-value="${dadosProc.numPro}"
											data-number="${dadosProc.numero}"
											data-process="${dadosProc.numPro}">
											<i class="fa fa-refresh "></i> Atualizar
										</button>
									</div>
	
									<div id="listaTramitacao">
										<%@ include file="processoOnlineListAjaxTramitacao.jsp"%>
									</div>
	
								</div>
							</c:if>

							<c:if test="${fn:contains(permissoesPerfil, 70)}">
								<div role="tabpanel" class="tab-pane fade" id="movimentacao">
	
									<br>
									<div class="breadcrumb-ged clearfix">
										Listagem das Movimentações &nbsp|&nbsp
										<button class="btn btn-default btn-xs"
											id="atualizarMovimentacao" data-value="${dadosProc.numPro}"
											data-number="${dadosProc.numero}"
											data-process="${dadosProc.numPro}">
											<i class="fa fa-refresh "></i> Atualizar
										</button>									
									</div>
	
									<div id="listaMovimentacao">
										<%@ include file="processoOnlineListAjaxMovimentacao.jsp"%>
									</div>
	
								</div>
							</c:if>
							
							<c:if test="${fn:contains(permissoesPerfil, 71)}">
								<div role="tabpanel" class="tab-pane fade" id="documentos">
	
									<div id="visualizarDoc" style="display: none;">
										<br> Arquivo: <b class="nomeArquivo"></b>
										<button class="btn btn-default btn-xs pull-right"
											id="voltarListaArq">
											<i class="fa fa-angle-double-left "></i> Voltar para lista
										</button>
										<hr>
										<div id="viewArq" class="text-center"></div>
									</div>
	
									<br>
									<p class="breadcrumb-ged" id="cabecalhoList">
										Listagem &nbsp|&nbsp									
										<button class="btn btn-default btn-xs" id="numProListOnline"
											data-value="${dadosProc.numPro}">
											<i class="fa fa-refresh "></i> Atualizar
										</button>
										<%-- <button class="btn btn-default btn-xs" id="desativarDocAll"
											data-value="${dadosProc.numPro}">
											<i class="fa fa-fw fa-ban"></i> Desativar Todos
										</button> --%>
										<span class="pull-right">Total de registros: ${contador}</span>
									</p>
									<div id="listaDeDocs">
										<%@ include file="processoOnlineListAjaxArquivos.jsp"%>
									</div>
	
								</div>
							</c:if>


							<c:if test="${fn:contains(permissoesPerfil, 72)}">
							<div role="tabpanel" class="tab-pane fade" id="uploadGed">

								<br>


								
										<div id="dadosUp">
											<form class="form-horizontal" id="fazerUpload" method="post"
												action="sistema?page=upload&action=salvarArquivo&proc=${dadosProc.numPro}"
												enctype="multipart/form-data">

												<p class="breadcrumb-ged">Dados do Processo</p>

												<div class="form-group">
													<label class="col-sm-3 text-right">Processo: </label>
													<div class="col-sm-5">${dadosProc.numero}&nbsp</div>
												</div>
												<div class="form-group">
													<label class="col-sm-3 text-right">Representante: </label>
													<div class="col-sm-5">${dadosProc.nomeCli}&nbsp</div>
												</div>

												<p class="breadcrumb-ged">Arquivo para upload</p>

												<div class="form-group">
													<label class="col-sm-3 text-right">Responsável: </label>
													<div class="col-sm-5">
														<b>${usuarioSessao.usuario}&nbsp</b>
													</div>
												</div>

												<div class="form-group">
													<label class="col-sm-3 control-label">Tipo
														documento:</label>
													<div class="col-sm-5">
														<select class="form-control input-sm" name="tipoDoc"
															id="selectSubtipo" required>
															<option value="">--</option>
															<c:forEach var="tipo" items="${listTipo}">
																<option value="${tipo.idTipo}">${tipo.descricaoTipo}</option>
															</c:forEach>
														</select>
													</div>
												</div>

												<div class="form-group">
													<label class="col-sm-3 control-label">Subtipo
														documento:</label>
													<div class="col-sm-5">
														<select class="form-control input-sm" name="subTipoDoc"
															id="subtipos">
															<option>--</option>
														</select>
													</div>
												</div>

												<div class="form-group">
													<label class="col-sm-3 control-label"> <span
														class="glyphicon glyphicon-paperclip"></span> Anexar:
													</label>
													<div class="col-sm-6 inputFile">
														<input type="file" name="arquivo" multiple required>
													</div>
												</div>
												<div class="form-group">
													<label class="col-sm-3 control-label"></label>
													<div class="col-sm-6 col-xs-9">
														<button class="btn btn-success btn-sm"
															id="fazerUploadButton">Fazer upload</button>
													</div>
												</div>
											</form>
										</div>

										<div id="mensagemUpload" style="display: none;"
											class="text-center">
											<div id="viewReturn"></div>
											<br>
											<button class="btn btn-default btn-xs" id="voltarUpload">
												<i class="fa fa-angle-double-left "></i> Voltar para
												UploadGED
											</button>
											<br> <br>
										</div>								

							</div>
							</c:if>
						</div>
						<br> <br>

					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

	<!-- Modal -->
	<div class="modal fade tempPdf" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Visualizar PDF</h4>
				</div>
				<div class="modal-body" id="conteudoPdf"></div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>
	<div class="modal fade assinador" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Assinador digital</h4>
				</div>
				<div class="modal-body">

					<div id="assinadorIframe"></div>
				</div>

				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

	<div class="modal fade" id="modalConfirmDesativar" tabindex="-1"
		role="dialog" aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">Confirmação</h4>
				</div>
				<div class="modal-body">
					<div id="infoTramiDesativar"></div>
					<div id="returnAjaxTramiDesativar" style="display: none;"></div>
				</div>

				<div class="modal-footer">
					<button type="button" class="btn btn-default pull-left"
						data-dismiss="modal">Fechar</button>
					<button type="button" class="btn btn-primary" id="desativar">Confirmar</button>
				</div>
			</div>
		</div>
	</div>

	<div class="modal fade" id="modalConfirmAtivar" tabindex="-1"
		role="dialog" aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">Confirmação</h4>
				</div>
				<div class="modal-body">
					<div id="infoTramiAtivar"></div>
					<div id="returnAjaxTramiAtivar" style="display: none;"></div>
				</div>

				<div class="modal-footer">
					<button type="button" class="btn btn-default pull-left"
						data-dismiss="modal">Fechar</button>
					<button type="button" class="btn btn-primary" id="ativar">Confirmar</button>
				</div>
			</div>
		</div>
	</div>

	<div class="modal fade sendMail" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Enviar email do processo:
						${dadosProc.numero}</h4>
				</div>
				<div class="modal-body">
					<div id="returnSendMail" class="text-center" style="display: none"></div>
					<div id="corpoEmail">
						<div id="conteudoMail"></div>
						<p class="breadcrumb-ged">Mensagem</p>
						<textarea name="texto" id="textoEmailAjax"><body><body></textarea>
					</div>
				</div>

				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

	<script src="web-files-new/js/scriptsProcesso.js"></script>
	
	<%@ include file="//includes/scriptText.jsp"%>


</body>

</html>

