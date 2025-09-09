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
	<script type="text/javascript">
    let numPro = ${dadosProc.numPro};
    let noSetorPesquisa = ${noSetorPesquisa};
</script>
	<div id="wrapper">

		<%@ include file="//includes/navbar.jsp"%>

		<div id="page-wrapper">

			<div class="container-fluid">


				<div class="row">
					<div class="col-sm-12">
						<h3 class="page-header">
							<i class="fa fa-fw fa-inbox"></i> <small>Número:</small>
							${dadosProc.numero}
							<c:if
								test="${dadosCliente != null && dadosProc.numPro == dadosCliente.documentoPrincipal}">
                            &nbsp<i class="fa fa-bookmark"></i>
							</c:if>
							<c:choose>
								<c:when test="${not empty despacharProcesso}">
									<%@ include file="acoesDropdown.jsp"%>
								</c:when>
								<c:otherwise>
									<c:if
										test="${not empty despacharProcesso && permissaoDataboxSetor eq 1}">
										<a href="#" id="openDataboxForProccess"
											class="btn btn-success btn-xs pull-right"
											data-value="${dadosProc.numPro}" data-toggle="modal"
											data-target=".databox"> <i class="fa fa-inbox"
											aria-hidden="true"></i> Databox Processo
										</a>
									</c:if>
									<c:if test="${fn:contains(permissoesPerfil, 53)}">
										<a
											href="sistema?page=generatorprocess&numpro=${dadosProc.numPro}&processo=${dadosProc.numero}"
											class="btn btn-default btn-xs pull-right" target="_blank"
											style="margin-right: 10px;"> <i class="fa fa-file-pdf-o"
											aria-hidden="true"></i> Gerar Arquivo do Atendimento
										</a>
									</c:if>
									<c:if test="${fn:contains(permissoesPerfil, 76)}">
										<a
											href="sistema?page=auditoria&action=auditoriaPorProcesso&numPro=${dadosProc.numPro}&processo=${dadosProc.numero}"
											class="btn btn-default btn-xs pull-right"
											style="margin-right: 10px;"> <i class="fa fa-list"
											aria-hidden="true"></i> Auditoria
										</a>
									</c:if>
									<a style="margin-right: 10px;" href='#'
										class="btn btn-default btn-xs pull-right"
										onclick='window.open("sistema?page=processo&action=popup&proc=${dadosProc.numPro}", "_blank", "scrollbars=1,resizable=1,height=300,width=450");'
										title='Pop Up'> <span class="glyphicon glyphicon-barcode"
										aria-hidden="true"></span> Gerar etiqueta de protocolo
									</a>
									<c:if test="${not empty despacharProcesso}">

										<label for="button-submit"
											class="btn btn-default btn-xs pull-right"
											style="margin-right: 10px;" href='#'> <i
											class="fa fa-send" aria-hidden="true"></i> Despachar
										</label>

										<form action="sistema?page=workflow" method="post">
											<input type="hidden" name="action"
												value="despacharVariosSetores"> <input type="hidden"
												name="numPro" value="${numPro}"> <input
												type="hidden" name="idTrami" value="${idTrami}"> <input
												type="hidden" name="sequencial" value="${sequencial}">
											<input type="hidden" name="processo" value="${processo}">
											<input type="hidden" name="assunto"
												value="${dadosProc.descAssunto}"> <input
												type="hidden" name="Cliente" value="${dadosProc.nomeCli}">
											<input type="hidden" name="prioridade" value="${prioridade}">
											<input type="hidden" name="usuario" value="${usuario}">
											<input type="hidden" name="orgao" value="${orgao}"> <input
												type="hidden" name="flag" value="1">

											<button class="btn btn-default btn-xs pull-right"
												type="submit" id="button-submit" style="display: none;">
												<i class="fa fa-send" aria-hidden="true"></i> Despachar
											</button>
										</form>


										<%-- <a style="margin-right: 10px;"
                                        href="
                                                sistema?page=workflow
                                                &action=despacharVariosSetores
                                                &numPro=${numPro}
                                                &idTrami=${idTrami}
                                                &sequencial=${sequencial}
                                                &processo=${processo}
                                                &assunto=${dadosProc.descAssunto}
                                                &requerente=${dadosProc.nomeCli}
                                                &prioridade=${prioridade}
                                                &usuario=${usuario}
                                                &orgao=${orgao}
                                                &flag=1
                                             "
                                        class="btn btn-default btn-xs pull-right">
                                    <i class="fa fa-send" aria-hidden="true"></i> Despachar
                                </a> --%>
									</c:if>
								</c:otherwise>
							</c:choose>
						</h3>
						<h4>
							<small>Assunto:</small> <b>${dadosProc.descAssunto}</b>

							<c:choose>
								<c:when test="${dadosProc.statusPro == 0}">
									<span class="col-xs-1 label label-success pull-right">Aberto</span>
								</c:when>
								<c:when test="${dadosProc.statusPro == 1}">
									<span class="col-xs-1 label label-success pull-right">Andamento</span>
								</c:when>
								<c:when test="${dadosProc.statusPro == 2}">
									<span class="col-xs-1 label label-default pull-right">Arquivado</span>
								</c:when>
								<c:when test="${dadosProc.statusPro == 9}">
									<span class="col-xs-1 label label-danger pull-right">Arquivo
										Permanente</span>
								</c:when>
							</c:choose>
							<c:if test="${dadosProc.prioridade == 1}">
								<span class="col-xs-1 label label-danger pull-right"
									style="margin-right: 10px;">Prioridade</span>
							</c:if>
						</h4>
						<hr>
					</div>
					<div class="col-sm-12"></div>
				</div>


				<div class="row">
					<div class="col-sm-12">
						<c:if test="${not empty mensagem}">
							<div class="alerta animated bounceInRight">
								<p class="alerta-fechar text-right">×</p>
								<p class="alerta-mensagem">
									<i class="fa fa-fw fa-check" style="color: #00FF00;"></i>&nbsp&nbsp
									${mensagem}
								</p>
							</div>
						</c:if>


						<!-- Nav tabs -->
						<ul class="nav nav-tabs" role="tablist">
							<li role="presentation"
								class="<c:if test="${empty activeTab || activeTab == 'processo' }">active</c:if>"><a
								href="#processo" aria-controls="processo" role="tab"
								data-toggle="tab">Dados do Atendimento</a></li>
							<li role="presentation"
								class="<c:if test="${activeTab == 'cliente' }">active</c:if>"><a
								href="#cliente" aria-controls="processo" role="tab"
								data-toggle="tab">Dados do Cliente</a></li>
							<c:if test="${fn:contains(permissoesPerfil, 69)}">
								<li role="presentation"
									class="<c:if test="${activeTab == 'tramitacao' }">active</c:if>"><a
									href="#tramitacao" aria-controls="tramitacao" role="tab"
									data-toggle="tab">Histórico</a></li>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 110)}">
								<li role="presentation"  
									class="<c:if test="${activeTab == 'faseList' }">active</c:if>"><a 
									href="#prazos" aria-controls="faseList" role="tab" 
									data-toggle="tab">Prazos</a></li>
							</c:if>
							<%-- <c:if test="${fn:contains(permissoesPerfil, 70)}">
                        <li role="presentation"><a href="#movimentacao"
                            aria-controls="movimentacao" role="tab" data-toggle="tab">Movimentação</a></li>
                    </c:if> --%>
							<c:if
								test="${fn:contains(permissoesPerfil, 73)  && not empty despacharProcesso}">
								<li role="presentation"
									class="<c:if test="${activeTab == 'movimentar' }">active</c:if>"><a
									href="#movimentar" aria-controls="movimentacao" role="tab"
									data-toggle="tab">Movimentar</a></li>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 71)}">
								<li role="presentation"
									class="<c:if test="${activeTab == 'documentos' }">active</c:if>"><a
									href="#documentos" aria-controls="documentos" role="tab"
									data-toggle="tab">Documentos</a></li>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 72)}">
								<li role="presentation"
									class="<c:if test="${activeTab == 'uploadGed' }">active</c:if>"><a
									href="#uploadGed" aria-controls="uploadGed" role="tab"
									data-toggle="tab">Upload GED</a></li>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 110)}">
								<li role="presentation"
									class="<c:if test="${activeTab == 'os' }">active</c:if>"><a
									href="#os" aria-controls="OS" role="tab" data-toggle="tab">Pesquisa
										de Marcas</a></li>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 110)}">
								<li role="presentation"
									class="<c:if test="${activeTab == 'chat' }">active</c:if>"><a
									href="#chat" aria-controls="gedChatProcesso" role="tab"
									data-toggle="tab">Chat</a></li>
							</c:if>
							<c:if test="${not empty marcaList || dadosCliente != null && dadosCliente.marca != null}">
								<li role="presentation"
									class="<c:if test="${activeTab == 'parecer' }">active</c:if>"><a
									href="#parecer" aria-controls="parecer" role="tab"
									data-toggle="tab">Parecer</a></li>
							</c:if>
							<c:if
								test="${((noSetorPesquisa == false && not empty despacharProcesso  &&  existeParecerLiberado == true) )}">
								<li role="presentation"
									class="<c:if test="${activeTab == 'ordemDeServico' }">active</c:if>"><a
									href="#ordemDeServico" aria-controls="ordemDeServico"
									role="tab" data-toggle="tab">Ordem de Servi&ccedil;o</a></li>
							</c:if>

							<c:if
								test="${((noSetorPesquisa == false && not empty despacharProcesso  && existeParecerLiberado == true))}">
								<li role="presentation"
									class="<c:if test="${activeTab == 'gerarContratos' }">active</c:if>">
									<a href="#gerarContratos" aria-controls="gerarContratos"
									role="tab" data-toggle="tab">Gerar contrato</a>
								</li>
							</c:if>
							<%--                        <c:if test="${fn:contains(permissoesPerfil, 111)}">--%>
							<%--                            <li role="presentation"><a href="#financeiro"--%>
							<%--                                                       aria-controls="Financeiro" role="tab" data-toggle="tab">Financeiro</a>--%>
							<%--                            </li>--%>
							<%--                        </c:if>--%>

							<%--                        <c:if test="${fn:contains(permissoesPerfil, 77)}">--%>
							<%--                            <li role="presentation"><a href="#arquivoMorto"--%>
							<%--                                                       aria-controls="arquivoMorto" role="tab" data-toggle="tab">Arquivo--%>
							<%--                                Morto</a></li>--%>
							<%--                        </c:if>--%>
							<%--                        &lt;%&ndash; <c:if test="${fn:contains(permissoesPerfil, 72)}">--%>
							<%--                        <li role="presentation"><a href="#scanner"--%>
							<%--                                                   aria-controls="scanner" role="tab" data-toggle="tab"--%>
							<%--                                                   id="escaneador">Escanear</a></li>--%>
							<%--                    </c:if> &ndash;%&gt;--%>
							<%--                        <c:if test="${fn:contains(permissoesPerfil, 78)}">--%>
							<%--                            <li role="presentation"><a href="#auditoria"--%>
							<%--                                                       aria-controls="auditoria" role="tab"--%>
							<%--                                                       data-toggle="tab">Auditoria</a></li>--%>
							<%--                        </c:if>--%>
							<%--                        <c:if test="${fn:contains(permissoesPerfil, 79)}">--%>
							<%--                            <li role="presentation"><a href="#processos"--%>
							<%--                                                       aria-controls="processos" role="tab"--%>
							<%--                                                       data-toggle="tab">Processos</a></li>--%>
							<%--                        </c:if>--%>
							<%-- <c:if test="${fn:contains(permissoesPerfil, 76)}">
                                   <li role="presentation"><a href="#arquivoMorto"
                                       aria-controls="arquivoMorto" role="tab" data-toggle="tab">Arquivo
                                           Morto</a></li>
                       </c:if> --%>
						</ul>

						<div class="tab-content">
							<div role="tabpanel"
								class="tab-pane fade <c:if test="${empty activeTab || activeTab == 'processo' }">active  in</c:if>"
								id="processo">
								<%@ include file="processoTabs/processoTabProcesso.jsp"%>
							</div>
							<div role="tabpanel"
								class="tab-pane fade <c:if test="${activeTab == 'cliente' }">active in</c:if>"
								id="cliente">
								<%@ include file="processoTabs/processoTabCliente.jsp"%>
							</div>
							<c:if test="${fn:contains(permissoesPerfil, 69)}">
								<div role="tabpanel"
									class="tab-pane fade <c:if test="${activeTab == 'tramitacao' }">active in</c:if>"
									id="tramitacao">
									<%@ include file="processoTabs/processoTabTramitacao.jsp"%>
								</div>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 71)}">
								<div role="tabpanel"
									class="tab-pane fade <c:if test="${activeTab == 'documentos' }">active in</c:if>"
									id="documentos">
									<%@ include file="processoTabs/processoTabDocumentos.jsp"%>
								</div>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 72)}">
								<div role="tabpanel"
									class="tab-pane fade <c:if test="${activeTab == 'uploadGed' }">active in</c:if>"
									id="uploadGed">
									<%@ include file="processoTabs/processoTabUploadGED.jsp"%>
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

							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 110)}">
								<div role="tabpanel"
									class="tab-pane fade <c:if test="${activeTab == 'chat' }">active in</c:if>"
									id="chat">
									<%@ include file="processoTabs/ProcessoTabChat.jsp"%>
								</div>
							</c:if>
							<div role="tabpanel"
								class="tab-pane fade <c:if test="${activeTab == 'parecer' }">active in</c:if>"
								id="parecer">
								<%@ include file="processoTabs/processoTabParecer.jsp"%>
							</div>
							<c:if test="${fn:contains(permissoesPerfil, 110)}">
								<div role="tabpanel"
									class="tab-pane fade <c:if test="${activeTab == 'os' }">active in</c:if>"
									id="os">
									<%@ include file="processoTabs/processoTabOs.jsp"%>
								</div>
							</c:if>
							<c:if test="${fn:contains(permissoesPerfil, 73)}">
								<div role="tabpanel"
									class="tab-pane fade <c:if test="${activeTab == 'movimentar' }">active in</c:if>"
									id="movimentar">
									<%@ include file="processoTabs/processoTabMovimentar.jsp"%>
								</div>
							</c:if>
							
<%-- 							<c:if test="${((noSetorPesquisa == false && not empty despacharProcesso  && existeParecerLiberado == true))}"> --%>
								<div role="tabpanel"
									class="tab-pane fade <c:if test="${activeTab == 'ordemDeServico' }">active in</c:if>"
									id="ordemDeServico">
									<%@ include file="processoTabs/processoTabProposta.jsp"%>
								</div>
<%-- 							</c:if> --%>
							<c:if
								test="${((noSetorPesquisa == false && not empty despacharProcesso  && existeParecerLiberado == true))}">
								<div role="tabpanel"
									class="tab-pane fade <c:if test="${activeTab == 'gerarContratos' }">active in</c:if>"
									id="gerarContratos">
									<%@ include file="processoTabs/processoTabGerarContratos.jsp"%>
								</div>
							</c:if>
							<%--                        <c:if test="${fn:contains(permissoesPerfil, 111)}">--%>
							<%--                            <div role="tabpanel" class="tab-pane fade" id="financeiro">--%>
							<%--                                <%@ include file="processoTabs/processoTabFinanceiro.jsp" %>--%>
							<%--                            </div>--%>
							<%--                        </c:if>--%>
							<%--                        <c:if test="${fn:contains(permissoesPerfil, 76)}">--%>
							<%--                            <div role="tabpanel" class="tab-pane fade" id="scanner"--%>
							<%--                                 style="display: none;">--%>
							<%--                                <%@ include file="processoTabs/processoTabScanner.jsp" %>--%>
							<%--                            </div>--%>

							<%--                            <div id="mensagemUploadScanner" style="display: none;"--%>
							<%--                                 class="text-center">--%>
							<%--                                <div id="viewReturnScanner"></div>--%>
							<%--                                <br>--%>
							<%--                                <button class="btn btn-default btn-xs" id="voltarUploadScanner">--%>
							<%--                                    <i class="fa fa-angle-double-left "></i> Voltar para UploadGED--%>
							<%--                                </button>--%>
							<%--                                <br> <br>--%>
							<%--                            </div>--%>
							<%--                        </c:if>--%>
							<%--                        <c:if test="${fn:contains(permissoesPerfil, 79)}">--%>
							<%--                            <div role="tabpanel" class="tab-pane fade" id="processos">--%>
							<%--                                <%@ include file="processoTabs/processoTabListProcesso.jsp" %>--%>
							<%--                            </div>--%>
							<%--                        </c:if>--%>
							<c:if test="${fn:contains(permissoesPerfil, 110)}">
								<div role="tabpanel"
									class="tab-pane fade <c:if test="${activeTab == 'prazos' }">active in</c:if>"
									id="prazos">
<!-- 									<div class="breadcrumb-ged clearfix">Histórico de prazos</div> -->

<!-- 									<div id="listaHistoricoFase"> -->
										<%@ include file="processoHistoricoFase.jsp"%>
<!-- 									</div> -->

								</div>
							</c:if>
						</div>
						<!--Close Tab panes content-->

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
					<h4 class="modal-title">Visualizar OBS</h4>
				</div>
				<div class="modal-body">
					<div id="conteudoPdf" class="col-sm-12"></div>
					<%-- <div class="col-sm-12">
                <div style="border: dashed 1px #ccc; padding: 15px 15px; display: flow-root;margin-bottom: 15px;">
                    <img src="web-files-new/img/logomarcas/${usuarioSessao.logotipo}"
                        class="pull-left home-logo" style="margin-top: 8px;" /> <br>
                    <div class="col-sm-12">
                        <hr>
                    </div>
                    <div id="conteudoPdf" class="col-sm-12"></div>
                    <div class="col-sm-12" style="display: flow-root;">
                        <hr>
                    </div>
                </div>
            </div> --%>
				</div>
				<div class="modal-footer" style="display: flow-root;">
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
				<%@ include file="sendEmailProcesso.jsp"%>
			</div>
		</div>
	</div>
	<div class="modal fade sendAssinar" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<%@ include file="sendMailAssinar.jsp"%>
			</div>
		</div>
	</div>
	<div class="modal fade sendAssinarSeloExterno" tabindex="-1"
		role="dialog" aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<%-- <%@ include file="setarSeloExterno.jsp" %> --%>
				<%@ include file="chooseSendType.jsp"%>
			</div>
		</div>
	</div>
	<div class="modal fade sendAssinarSelo" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<%@ include file="setarSeloArquivo.jsp"%>
			</div>
		</div>
	</div>
	<div class="modal fade" id="modalJuntada" tabindex="-1" role="dialog"
		aria-labelledby="myModalLabel">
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
					<div id="infoJuntadaDesativar"></div>
					<div id="returnAjaxJuntadaDesativar" style="display: none;"></div>
				</div>

				<div class="modal-footer">
					<button type="button" class="btn btn-default pull-left"
						data-dismiss="modal">Fechar</button>
					<button type="button" class="btn btn-primary"
						id="desativarJuntadaNew">Confirmar</button>
				</div>
			</div>
		</div>
	</div>
	<div class="modal fade assinador" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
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
	<div class="modal fade databox" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						Databox do documento número: <b id="retornoDataboxNumero"></b>
					</h4>
				</div>
				<div class="modal-body">

					<div id="retornoDatabox">databox</div>

				</div>

			</div>
		</div>
	</div>
	<div class="modal fade listEmailSelo" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<%@ include file="listaEmailSelo.jsp"%>
			</div>
		</div>
	</div>
	<div class="modal fade codigoBarra" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Código de Barras</h4>
				</div>
				<div class="modal-body">
					<div id="codigoDeBarras" class="col-sm-12"></div>
				</div>
				<div class="modal-footer" style="display: flow-root;">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>
	<div class="modal fade" id="novoProcessos" tabindex="-1" role="dialog"
		aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<span class="fa fa-inbox"></span> Consulta Integrada de processo
					</h4>
				</div>
				<div class="modal-body" id="sociosCadAjax">
					<form class="form-horizontal" method="post" id="form-consultaIn">
						<div class="form-group">
							<label class="col-sm-2 control-label">Processo:</label>
							<div class="col-sm-10" id="Processo">
								<input type="text" name="processo" class="form-control input-sm">
							</div>
						</div>
						<div class="form-group">
							<label class="col-sm-2 control-label">Deposito:</label>
							<div class="col-sm-10" id="deposito">
								<input type="text" name="deposito" class="form-control input-sm">
							</div>
						</div>
						<div class="form-group">
							<label class="col-sm-2 control-label">CFE:</label>
							<div class="col-sm-10" id="cfe">
								<input type="text" name="cfe" class="form-control input-sm">
							</div>
						</div>
						<div class="form-group">
							<label class="col-sm-2 control-label">Procurador:</label>
							<div class="col-sm-10" id="procurador">
								<input type="text" name="procurador"
									class="form-control input-sm">
							</div>
						</div>

						<p class="breadcrumb-ged">Classes</p>

						<div>
							<table class="table" style="display: nome;" id="tabelaPro">
								<thead>
									<tr>
										<th>Codigo</th>
										<th>Especificação</th>
										<th>Marca</th>
									</tr>
								</thead>
								<tbody id="classes" class='borderless'></tbody>
							</table>
						</div>
						<br>

						<p class="breadcrumb-ged">Titulares</p>

						<div>
							<table class="table" style="display: nome;" id="tabelaPro">
								<thead>
									<tr>
										<th>Nome</th>
									</tr>
								</thead>
								<tbody id="titulares" class='borderless'></tbody>
							</table>
						</div>
						<br>

						<p class="breadcrumb-ged">Despacho</p>

						<div>
							<table class="table" style="display: nome;" id="tabelaPro">
								<thead>
									<tr>
										<th>R.P.I</th>
										<th>Data</th>
										<th>Descrição</th>
										<th>Complemento</th>
									</tr>
								</thead>
								<tbody id="despacho" class='borderless'></tbody>
							</table>
						</div>
						<br>

						<div id="msgReturn" style="display: none;"></div>
					</form>
				</div>
			</div>
		</div>
	</div>
	<div class="modal fade" id="acompanhamentoONLINE" tabindex="-1"
		role="dialog" aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Acompanhamento ONLINE</h4>
				</div>
				<div class="modal-body">
					<div class="col-sm-12">
						<h3>
							Movimentações processo: <b id="value_numero_juridico"></b>
						</h3>
						<br>

						<script type="text/javascript">
                        $(document).on('click', '#getAcompanhamento', function () {

                            $("#value_numero_juridico").text($("#numero_juridico").val());

                            //$token = 'Bearer eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1bmlxdWVfbmFtZSI6ImFsYW5AZGF0YWdlZC5jb20iLCJqdGkiOiJjYmEzMWM4YThjYTk0MmQ2OTk5M2JmNDM2NzI0YTE3MiIsImlkVXN1YXJpb0FjZXNzbyI6Ijg1MTgzIiwiaWRQZXNzb2EiOiI5Nzk2NyIsIm5vbWUiOiJEQVRBR0VEIElORk9STcOBVElDQSBMVERBIiwiZW1haWwiOiJhbGFuQGRhdGFnZWQuY29tIiwibG9naW4iOiJhbGFuQGRhdGFnZWQuY29tIiwiYXRpdm8iOiJ0cnVlIiwiaWRUaXBvVXN1YXJpbyI6Ii0yIiwiZGF0YUhvcmFVbHRBY2Vzc28iOiIyNi8xMC8yMDIxIDE2OjI2OjA5IiwicmVmcmVzaFRva2VuIjoiOTQzNzA1OTM0NTc0NDM5ZjllMDM4MWM2YjRjZjY2M2YiLCJpZFVzdWFyaW9DbGllbnRlIjoiODUxODMiLCJpZENsaWVudGUiOiI3NTg1NyIsImlkUGFyY2Vpcm8iOiItMSIsImlkUHJvZHV0b0FkdmlzZSI6Ii0zIiwibmJmIjoxNjM1Mjc2NTA5LCJleHAiOjE2NjY2NjY4MDAsImlhdCI6MTYzNTI3NjUwOSwiaXNzIjoiQWR2aXNlSXNzdWVyIiwiYXVkIjoiQWR2aXNlQXVkaWVuY2UifQ.ZndLzeeKt5fz6vcFf0kHuiCl3G_YyzaiVK4p6SGykuqzCHTqZhCEOjQraYq2wY-bJmQk_KxcWUbBpredJqk1kWwH5KYka_1BFMEn5EBPLeUr_nn-0FuYKS3bavakWaONKL5wLv7-O4PEB4EOGIGOeeJWmy-O9j-TmHMH0bheorMvIhHrXgNghtGVJ2XRdJHh8YmtO4KUDzN86WrlKZqkbBSD8gHA_VYeIihC2BdVH9_Jj6-YeCwKQg9GSQbgvFKy8jPqt47P68DExGTE6nTlgmfHkFwLFcV0vuJF94UhAAe_PMSD6eaRB3fGam-SUcR-75D5H8RwXdboXn_ySi3tDw';
                            $token = 'Bearer eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1bmlxdWVfbmFtZSI6ImFsYW5AZGF0YWdlZC5jb20iLCJqdGkiOiJkMzM3ZjY5NDYwZTc0NWVmOGQxNmZkNWRmOWE3YmM3ZCIsImlkVXN1YXJpb0FjZXNzbyI6Ijg1MTgzIiwiaWRQZXNzb2EiOiI5Nzk2NyIsIm5vbWUiOiJEQVRBR0VEIElORk9STcOBVElDQSBMVERBIC0iLCJlbWFpbCI6ImFsYW5AZGF0YWdlZC5jb20iLCJsb2dpbiI6ImFsYW5AZGF0YWdlZC5jb20iLCJhdGl2byI6InRydWUiLCJpZFRpcG9Vc3VhcmlvIjoiLTIiLCJkYXRhSG9yYVVsdEFjZXNzbyI6IjI5LzA4LzIwMjMgMTE6MjA6NDkiLCJyZWZyZXNoVG9rZW4iOiJjMTNjNmZiM2EwYmY0MGNlODBlNWVkZmMxOGI1MjdiOCIsImlkVXN1YXJpb0NsaWVudGUiOiI4NTE4MyIsImlkQ2xpZW50ZSI6Ijc1ODU3IiwiaWRQYXJjZWlybyI6Ii0xIiwiZmxVc3VhcmlvQWRtaW5pc3RyYWRvciI6InRydWUiLCJpZFByb2R1dG9BZHZpc2UiOiItMyIsIm5iZiI6MTcwNDgwNTczOCwiZXhwIjoxNzMyNTAzNjAwLCJpYXQiOjE3MDQ4MDU3MzgsImlzcyI6IkFkdmlzZUlzc3VlciIsImF1ZCI6IkFkdmlzZUF1ZGllbmNlIn0.EcvwUZuhbVJxIe7kiu5W6ppZobEyOQAtti1dS593H-oc_xLZqBGcfMrwEDMyq7vVH3KLuQc-zFYOyzeM1VDSUzPydtZfMj0Vg-LegqzS5sAQPxHKIR3alYgfQ4sOPnCWvQQ9AJ-iZrTyYE_WqXLiomA2iYjTtyeGyUBgIUFjK52vRhgfOHnAYxsbmB2-O779k1KDYFbTXx9u5ApUKTF06zfH3iHCMxdnE70tErQETi2XkWlndAkjIG5JeVilq6FJ17cKXh4xdf9BRwdPiL7kOVAFEBv-THsjQFngrtm5X4fs7o84Gd-8W1TM_dDZ_jrBqoNbo8sAG1BYgPdTmX8dRQ';

                            $varNumber = $("#numero_juridico").val();
                            $numberReplaced = $varNumber.replaceAll('.', '').replaceAll('-', '').replaceAll(' ', '');

                            $.ajax({
                                type: "GET",
                                headers: {
                                    Authorization: $token
                                },
                                url: "https://api.advise.com.br/core/v1/processos-clientes/andamentos",
                                data: {
                                    NumeroProcesso: $numberReplaced,
                                    campos: '*'
                                },
                                error: function (err) {
                                    $("#retornoAcompanhamento").html("Não foi possível localizar o processo.");
                                },
                                success: function (dados) {

                                    if (dados.itens.length == 0) {

                                        $.ajax({
                                            type: "POST",
                                            dataType: "json",
                                            contentType: "application/json; charset=utf-8",
                                            headers: {
                                                Authorization: $token
                                            },
                                            url: "https://api.advise.com.br/core/v1/processos-clientes",
                                            data: JSON.stringify(
                                                {
                                                    itens: [{
                                                        processos: [{
                                                            numeroProcesso: $numberReplaced,
                                                            FlNumUnicaCNJ: true
                                                        }]
                                                    }]
                                                }
                                            ),
                                            success: function (result) {
                                                $("#retornoAcompanhamento").html("Processo vinculado, aguardando atualização dos dados");
                                            },
                                            error: function (err) {
                                                $("#retornoAcompanhamento").html("Não foi possível localizar o processo.");
                                            }
                                        });

                                    } else {

                                        $.each(dados.itens, function (i, item) {// ITENS
                                            $.each(item.fontes, function (i, fonte) { //FONTES
                                                $("#retornoAcompanhamento").append("<p class='breadcrumb-ged'>Andamentos da fonte: <br> <b>--&nbsp;&nbsp;" + fonte.nomeFontePesquisa + "</b></p>");
                                                $.each(fonte.andamentos, function (i, andamento) {//ANDAMENTOS
                                                    var dataFormatada = moment(andamento.dataHoraAndProcesso).format('MM/DD/YYYY HH:mm');
                                                    $("#retornoAcompanhamento").append("<p><b>" + dataFormatada + "&nbsp;&nbsp;|&nbsp;&nbsp;</b>" + andamento.descricaoAndProcesso + "</p><hr>");
                                                });

                                            });
                                        });

                                    }
                                }
                            });
                        });
                    </script>


						<div id="retornoAcompanhamento"></div>

						<br>


					</div>
				</div>
				<div class="modal-footer" style="display: flow-root;">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>


	<!-- TESTANDO SCRIPTS -->

	<script>
    document.getElementById("ncl").addEventListener("change", function (event) {
        document.getElementById("story").value = document.getElementById("ncl").value;
        if (document.getElementById("ncl").value == op00) {
            let select = document.queryselector('ncl');
            let value = select.options[selectIndex].value;

            getElementById("ghost") = selectById("story");

        }

    });
</script>
	<script>
    document.getElementById("voltarListaArq").addEventListener("click", function () {
        var audio = document.getElementById('audioPlayer');
        var video = document.getElementById('videoPlayer');
        if (audio !== null) {
            audio.pause();
        }
        if (video !== null)
            video.pause();
    }
    })

</script>
	<script src="web-files-new/js/scriptsScanner.js"></script>
	<script src="web-files-new/js/scriptsProcesso.js"></script>
	<script>
    $(document).on('click', '#listarEmailSelo', function () {
        $varName = $(this).data('name');
        $varProc = $(this).data('proc');
        $varFile = $(this).data('file');
        $.ajax({
            url: 'ajax',
            data: {
                emailSelos: $varFile,
                processoSelos: $varProc
            },
            success: function (dados) {
                $("#ajaxEmailSelo").html(dados);
            }
        });
    });

    function sleep(ms) {
        return new Promise(resolve => setTimeout(resolve, ms));
    }

    $(function () {
        $('#selectSubtipoScan').on('click', function () {
            var Status = $(this).val();
            $.ajax({
                url: 'ajax',
                data: {
                    subtipo: $('#selectSubtipoScan').val()
                },
                success: function (dados) {
                    $('#subtiposScan').html(dados);
                }
            });
        });
    });

    $(document).on('click', '#sendMailProcArq', function () {
        $varCaminho = $(this).data('caminho');
        $varFile = $(this).data('file');
        document.getElementById("caminhoEmailSign").value = $varCaminho;
        document.getElementById("fileEmailSign").value = $varFile;
    });

    $(document).on('click', '#sendAssinarSelo', function () {
        document.getElementById("dataProcesso").value = $(this).data('processo');
        document.getElementById("dataFile").value = $(this).data('file');
    });

    $(document).on('click', '#sendAssinarSeloExterno', function () {
        $varCaminho = $(this).data('caminho');
        $varCaminhoSms = $(this).data('caminhosms');
        $varFile = $(this).data('file');
        $varValue = $(this).data('value');
        document.getElementById("caminhoEmailSign").value = $varCaminho;
        document.getElementById("fileEmailSign").value = $varFile
        document.getElementById("textoSms").value = $varCaminhoSms;
        document.getElementById("whatsappLink").value = $varCaminhoSms;
        document.getElementById("idArqSms").value = $varValue;
        document.getElementById("idArqWhatsapp").value = $varValue;
    });

    $(document).on('click', '#codigoBarras', function () {
        $loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Carregando...</b>";
        $varFile = $(this).data('file');
        $idArq = $(this).data('idarq');
        $proc = $(this).data('proc');
        $('#codigoDeBarras').html($loading);
        $.ajax({
            type: "POST",
            url: 'Inlite',
            data: {
                file: $varFile,
                idArq: $idArq,
                numPro: $proc,
                action: 'verificarpdf',

            },
            success: function (dados) {
                if (dados != "") {
                    $('#codigoDeBarras').html(dados);
                } else {
                    $('#codigoDeBarras').html("Não foi encontrado código de barras no documento");
                }
            }
        });
    });

    $("#consultaFinanceiro").submit(function (e) {

        e.preventDefault(); // avoid to execute the actual submit of the form.

        var form = $(this);
        var url = form.attr('action');

        $.ajax({
            type: "POST",
            url: url,
            data: form.serialize(), // serializes the form's elements.
            success: function (data) {
                document.getElementById("listaFinanceiro").innerHTML = (data);
            }
        });
    });

    $(document).on('click', '#refreshFinanceiro', function () {
        $.ajax({
            url: 'sistema?page=Inlite?action=filtrar&numPro=${dadosProc.numPro}',
            type: 'post',
            success: function (data) {
                document.getElementById("listaFinanceiro").innerHTML = (data);
            }
        });
    });

    $(document).ready(function () {
        var scanstatus = 0;
        $loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Carregando...</b>";
        $("#escaneador").click(async function (event) {
            if (scanstatus === 0) {
                $("#mensagemUploadScanner").fadeIn();
                $("#viewReturnScanner").html($loading);
                await sleep(2000);
                $.getScript('Resources/dynamsoft.webtwain.initiate.js', function () {
                    $.getScript('Resources/dynamsoft.webtwain.config.js', function () {
                        $("#mensagemUploadScanner").fadeOut();
                        $("#viewReturn").hide();
                        $("#scanner").show();
                        scanstatus = 1;
                    });
                });
            }
        });
        $('.number').mask('##########', {reverse: true});
        $('.date').mask("00/00/0000", {placeholder: "__/__/____"});
        $('.money').mask('###.###.##0,00', {reverse: true});
        $('#valor').mask('###.###.##0,00', {reverse: true});
        $('#modalValorProposta').mask('###.###.##0,00', {reverse: true});
        $('#valorMarcaProposta').mask('###.###.##0,00', {reverse: true});
        $('#numParecerImport').mask('0000/0000', {placeholder: "____/____"});
        // $('#modalValor').mask('#.##0,00', {reverse: true});
        $("#formRegistraFacil").submit();
    });

</script>
	<script>
	$(document).ready(function() {
	    // Verifica o flag no localStorage
	    var selecionarAbaChat = localStorage.getItem("selecionarAbaChat");
	    console.log("Flag aba chat: " + selecionarAbaChat);
	    
	    // Limpa o flag imediatamente após ler
	    localStorage.removeItem("selecionarAbaChat");
	    
	    // Mostra a aba conforme o flag
	    if(selecionarAbaChat === 'true') {
	        $('a[href="#chat"]').tab('show');
	        
	        // Opcional: Scroll para a seção do chat
	        $('html, body').animate({
	            scrollTop: $("#chat").offset().top - 20
	        }, 500);
	    } else {
	        // Mostra aba padrão (processo) apenas se não for definido
	        $('a[href="#processo"]').tab('show');
	    }
	});
	
    function imgError() {
        var img = document.getElementById('imageViewer');
        img.style.visibility = 'hidden';
        var err = document.getElementById('imgErrMsg');
        err.style.visibility = 'visible';
    }

    function cont() {
        var conteudo = document.getElementById('print').innerHTML, tela_impressao = window
            .open('about:blank');
        tela_impressao.document.write(conteudo);
        tela_impressao.window.print();
        tela_impressao.window.close();
    }

    function scan() {
        document.getElementById('escanear').submit();
    }
</script>

	<script>
    document.getElementById('cep').onchange = function () {
        var cep = document.getElementById('cep').value;
        cep = cep.replace('-', "");
        cep = cep.replace('.', "");
        fetch('https://viacep.com.br/ws/' + cep + '/json/')
            .then(function (response) {
                return response.json();
            })
            .then(function (jsonResponse) {
                document.getElementById('bairro').value = jsonResponse.bairro;
                document.getElementById('endereco').value = jsonResponse.logradouro;
                document.getElementById('cidade').value = jsonResponse.localidade;
                document.getElementById('estado').value = jsonResponse.uf;
                console.log(jsonResponse)
            });
    };
</script>

	<%@ include file="//includes/scriptText.jsp"%>
</body>

</html>

