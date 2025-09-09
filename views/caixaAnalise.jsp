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
							<i class="fa fa-fw fa-binoculars"></i> Caixa de análise 
							
							<a href="sistema?page=workflow&action=controleFase" target="_blank">
								<button class="btn btn-default btn-xs pull-right" type="button">Controle
									de Prazo</button>
							</a>
							&nbsp;&nbsp; 
							<a href="#" id="abrirBtnDespacho" style="margin-right: 10px;"
									class="btn btn-default btn-xs pull-right">Distribuição Automática</a>		&nbsp;&nbsp; 
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight" id="mensagemDisplay">
							<p class="alerta-fechar text-right" 
							onclick="document.getElementById('mensagemDisplay').style.display = 'none'">×</p>
							<p class="alerta-mensagem">
								 ${mensagem}
							</p>
						</div>
					</c:if>

					<div class="col-sm-12">


						<form class="form-horizontal" method="post"
							action="sistema?page=workflow">
							<input type="hidden" name="action" value="consultar">

							<p class="breadcrumb-ged">Consulta</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta"
											placeholder="Processo / Cliente"> <span
											class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>

								<div class="col-sm-4 pull-right text-right">
									<a href="sistema?page=workflow&action=caixaAnalise&tipo=normal&abaNormal=active"><button
											class="btn btn-default" type="button">Atualizar</button> </a>
								</div>
							</div>
						</form>

						<hr>

						<!-- Nav tabs -->
						<ul class="nav nav-tabs" role="tablist">
							<li role="presentation" class="${abaNormal}"><a href="#normal"
								aria-controls="normal" role="tab" data-toggle="tab">Listagem
									Normal</a></li>
							<li role="presentation" class="${abaAssunto}"><a href="#assunto"
								aria-controls="assunto" role="tab" data-toggle="tab">Listagem
									por Assunto</a></li>
							<%-- <li role="presentation" class="${abaFase}"><a href="#fase" aria-controls="fase"
								role="tab" data-toggle="tab">Listagem por Fase</a></li> --%>
								
							<li role="presentation" class="${abaUsuario}"><a href="#usuario" aria-controls="usuario"
								role="tab" data-toggle="tab">Listagem por Usuário</a></li>
								
							<li role="presentation" class="${abaLocal}"><a href="#local" aria-controls="local"
								role="tab" data-toggle="tab">Listagem por Local de Envio</a></li>
							
							<li role="presentation" class="${abaLocal}"><a href="#naolidos"
								aria-controls="naolidos" role="tab" data-toggle="tab">Itens Não Lidos</a></li>

							<c:if test="${fn:contains(permissoesPerfil, 71) && usuarioSessao.orgaoEmpresa==109}">
								<li role="presentation"><a href="#financeiro"
									aria-controls="financeiro" role="tab" data-toggle="tab">Financeiro</a></li>
							</c:if>
						</ul>

						<!-- Tab panes -->
						<div class="tab-content">
							
							
							<div role="tabpanel" class="tab-pane fade in active" id="normal">
								<br>
								<c:choose>
										<c:when test="${usuarioSessao.orgaoEmpresa==53}">
											<%@ include file="caixaAnaliseTipoNormal2.jsp"%>
										</c:when>										
										<c:otherwise>
											<%@ include file="caixaAnaliseTipoNormal.jsp"%>
										</c:otherwise>
									</c:choose>
								
							</div>

							<div role="tabpanel" class="tab-pane fade" id="assunto">
								<%@ include file="caixaAnaliseTipoAssunto.jsp"%>
							</div>

							<%-- <div role="tabpanel" class="tab-pane fade" id="fase">
								<%@ include file="caixaAnaliseTipoFase.jsp"%>
							</div> --%>
							
							<div role="tabpanel" class="tab-pane fade" id="usuario">
								<%@ include file="caixaAnaliseTipoUsuario.jsp"%>
							</div>
							
							<div role="tabpanel" class="tab-pane fade" id="local">
								<%@ include file="caixaAnaliseTipoLocal.jsp"%>
							</div>
							
							<div role="tabpanel" class="tab-pane fade" id="naolidos">
								<%@ include file="caixaAnaliseNaoLidos.jsp"%>
							</div>
							
							<c:if test="${fn:contains(permissoesPerfil, 71) && usuarioSessao.orgaoEmpresa==109}">
                            <div role="tabpanel" class="tab-pane fade" id="financeiro">
                            
                            <form action="sistema?page=Inlite?action=filtrar" method="post"
										id="consultaFinanceiro">
										<div class="form-group">
											<label class="col-sm-2 control-label">Filtrar
												arquivos:</label>
											<div class="col-sm-2">
												<input type="date" id="datepicker1"
													class="form-control input-sm" name="dataIni"
													placeholder="Início DD/MM/AAAA">
											</div>
											<div class="col-sm-2">
												<input type="date" id="datepicker2"
													class="form-control input-sm" name="dataFim"
													placeholder="Fim DD/MM/AAAA">
											</div>
											<div class="col-sm-2">
												<select class="form-control input-sm" name="assunto"
													id="assunto">
													<option value="">--</option>
													<c:forEach var="assunto" items="${assuntoList}">
														<option value="${assunto.idAssunto}">${assunto.descricao}</option>
													</c:forEach>
												</select>
											</div>
											<div class="col-sm-1">
												<button class="btn btn-primary" type="submit">Filtrar</button>
											</div>
										</div>
									</form>

                                <br><p>
                                <div class="breadcrumb-ged clearfix">Financeiro
                                <button class="btn btn-default btn-xs" id="refreshFinanceiro">
                                        <i class="fa fa-refresh "></i> Atualizar
                                    </button>
								</div>
                                <div id="listaFinanceiro">
                                    <%@ include file="listaFinanceiro.jsp" %>
                                </div>

                            </div>
                            <script type="text/javascript">
                            $("#consultaFinanceiro").submit(function(e) {

                                e.preventDefault(); // avoid to execute the actual submit of the form.

                                var form = $(this);
                                var url = form.attr('action');
                                
                                $.ajax({
                                       type: "POST",
                                       url: url,
                                       data: form.serialize(), // serializes the form's elements.
                                       success: function(data)
                                       {
                                    	   document.getElementById("listaFinanceiro").innerHTML=(data); 
                                       }
                                     });
                            });
                            $(document).on('click', '#refreshFinanceiro', function() {
               					$.ajax({
               						url : 'sistema?page=Inlite?action=filtrar',
               						type : 'post',
               						success : function(data) {
               							document.getElementById("listaFinanceiro").innerHTML=(data); 
               						}
               					});
               				});
               			 $(document).on('click', '#sendUpdateDate', function() {
               					$.ajax({
               						url : 'sistema?page=Inlite?action=alterarData',
               						type : 'post',
               						data : $('form#financeiroForm').serialize(),
               						success : function(data) {
               							alert(data);
               						}
               					});
               				});
                            </script>
								<script language="JavaScript">
									function toggleFinance(source) {
										checkboxes = document
												.getElementsByName('financeiroCheck');
										for (var i = 0, n = checkboxes.length; i < n; i++) {
											checkboxes[i].checked = source.checked;
										}
									}
								</script>
							</c:if>
							
						</div>

						<br>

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
					<h4 class="modal-title">Última tramitação</h4>
				</div>
				<div class="modal-body">
					<div class="col-sm-12">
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
					</div>
				</div>
				<div class="modal-footer" style="display: flow-root;">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>
	
	
	<!-- Modal -->
	<div class="modal fade processoObs" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel" style="z-index:1042">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Obervação do processo</h4>
				</div>
				<div class="modal-body">
					<div class="col-sm-12">
						<div style="border: dashed 1px #ccc; padding: 15px 15px; display: flow-root;margin-bottom: 15px;">
							<img src="web-files-new/img/logomarcas/${usuarioSessao.logotipo}"
								class="pull-left home-logo" style="margin-top: 8px;" /> <br>
							<div class="col-sm-12">
								<hr>
							</div>
							<div id="conteudoObs" class="col-sm-12"></div>
							<div class="col-sm-12" style="display: flow-root;">
								<hr>
							</div>
						</div>
					</div>
				</div>
				<div class="modal-footer" style="display: flow-root;">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>
	
	<div class="modal fade sendMail" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content" id="conteudoMail"></div>
		</div>
	</div>

	<div class="modal fade listaTrami" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel" style="z-index:1041">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Tramitações do processo</h4>
				</div>
				<div class="modal-body">
					<div class="col-sm-12">
						<div style="border: dashed 1px #ccc; padding: 15px 15px; display: flow-root;margin-bottom: 15px;">
							<img src="web-files-new/img/logomarcas/${usuarioSessao.logotipo}"
								class="pull-left home-logo" style="margin-top: 8px;" /> <br>
							<div class="col-sm-12">
								<hr>
							</div>
							<div id="conteudoListaTrami" class="col-sm-12"></div>
							<div class="col-sm-12" style="display: flow-root;">
								<hr>
							</div>
						</div>
					</div>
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

</body>

</html>
