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
							<i class="fa fa-fw fa-ban"></i>Arquivos Permanentes <small>
								Listagem</small>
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


						<form class="form-horizontal" method="post"
							action="sistema?page=processo">
							<input type="hidden" name="action"
								value="arquivadosPermanenteConsulta">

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
									<a href="sistema?page=processo&action=arquivadosPermanente"><button
											class="btn btn-default" type="button">Atualizar</button> </a>
								</div>
							</div>
						</form>

						<hr>

						<div class="breadcrumb-ged">
							<form method="post" action="sistema?page=processo">
								<input type="hidden" name="action" value="listar" /> Listagem
								<button class="btn btn-default btn-xs pull-right" type="submit">
									<i class="fa fa-check "></i> Listar processos abertos
								</button>
							</form>
						</div>


						<c:choose>
							<c:when test="${empty dadosList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
									Nenhum resultado encontrado para a pesquisa realizada!
								</div>
							</c:when>
							<c:otherwise>


								<table class="table table-striped table-hover">
									<thead>
										<tr>
											<th>Documento</th>
											<th>Requerente</th>
											<th>Tipo</th>
											<th class="col-sm-1 text-center">StatusPro</th>
											<th class="col-sm-1 text-center">Data Início</th>
											<th class="col-sm-1 text-center">Ação</th>
										</tr>
									</thead>
									<tbody class='borderless'>
										<c:forEach items="${dadosList}" var="dados" varStatus="i">
											<c:choose>
												<c:when test="${i.count % 2 == 0}">
													<c:set var='cor' value='#EEEEEE' />
												</c:when>
												<c:otherwise>
													<c:set var='cor' value='#FFFFFF' />
												</c:otherwise>
											</c:choose>
											<tr style="background: ${cor}; font-weight: ${negrito};">
												<td><a href="sistema?page=processo&action=visualizar&registro=${dados.numPro}&tramitacao=true&numPro=${dados.numPro}&processo=${dados.numero}&assunto=${dados.codAss}&flag=1">${dados.numero}</a></td>
												<td>${dados.nomeCli}</td>
												<td>${dados.descAssunto}</td>

												<td class="col-sm-1 text-center"><c:choose>
														<c:when test="${dados.statusPro == 0}">
															<span class="label label-success">Aberto</span>
														</c:when>
														<c:when test="${dados.statusPro == 1}">
															<span class="label label-success">Andamento</span>
														</c:when>
														<c:when test="${dados.statusPro == 2}">
															<span class="label label-default">Arquivado</span>
														</c:when>
														<c:when test="${dados.statusPro == 9}">
															<span class="label label-danger">Arquivo
																Permanente</span>
														</c:when>
													</c:choose></td>

												<td class="col-sm-1 text-center">${dados.dataTextIni}</td>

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
																		value="${dados.numPro}">
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip"
																		title="Visualizar e Movimentar esse processo: ${dados.numero}">
																		<i class="fa fa-eye"></i> Visualizar/Movimentar
																	</button>
																</form>
															</li>
															
																	<li>
																		<form action="sistema?page=workflow" method="post">
																			<input type="hidden" name="action"
																				value="ativarProcesso"> <input type="hidden"
																				name="numPro" value="${dados.numPro}"> <input
																				type="hidden" name="processo"
																				value="${dados.numero}">
																			<button
																				class="btn btn-default btn-sm btn-block btn-menu"
																				type="submit" data-placement="top"
																				data-hover="tooltip"
																				title="Ativar processo: ${dados.numero}">
																				<i class="fa fa-check"></i>&nbsp Reabrir processo
																			</button>
																		</form>
																	</li>															
															
															
															<c:choose>
																<c:when
																	test="${usuarioSessao.descNivel == 'ADMINISTRADOR'}">
																	<li>
																		<form action="sistema?page=processo" method="post">
																			<input type="hidden" name="action" value="editar">
																			<input type="hidden" name="registro"
																				value="${dados.numPro}">
																			<button
																				class="btn btn-default btn-sm btn-block btn-menu"
																				type="submit" data-placement="top"
																				data-hover="tooltip" title="Editar">
																				<i class="fa fa-pencil-square-o"></i> Editar
																			</button>
																		</form>
																	</li>
																</c:when>
															</c:choose>
														</ul>
													</div>

												</td>

											</tr>
											<tr style="background: ${cor}; font-weight: ${negrito};">
												<td colspan="4"></td>
												<td colspan="2" class="text-right">
													<script>
													$(document).ready(function() {
														$(document).on('click', '#tempPdf-${dados.numPro}', function() {
															$varNumber = $(this).data('number');
															$varProcess = $(this).data('process');
															$varValue = $(this).data('value');		
															$.ajax({
																url : 'ajax',
																data : {
																	openTempPdfTrami : $varValue,
																	process : $varProcess,
																	number : $varNumber,
																},
																success : function(dados) {
																	$('#conteudoPdf').html(dados);
																}
															}); 

														});
														
														
														$(document).on('click', '#tempObs-${dados.numPro}', function() {
															$varProcess = $(this).data('process');
															$.ajax({
																url : 'ajax',
																data : {
																	obsByProccess : $varProcess,
																},
																success : function(dados) {
																	$('#conteudoObs').html(dados);
																}
															});
															
															
															$('#conteudoObs').html($(this).data('value'));
														});
													});
													</script>
													<button class="btn btn-default btn-xs" type="button"
														data-placement="top" data-number="${dados.numero}"
														data-process="${dados.numPro}"
														data-value="${dados.idtrami}" data-hover="tooltip"
														title="Tramitação do processo: ${dados.numero}"
														data-toggle="modal" data-target=".tempPdf" id="tempPdf-${dados.numPro}">
														<i class="fa fa-file-o"></i> Trami.
													</button>
													<button class="btn btn-default btn-xs" type="button"
														data-placement="top" 
														data-process="${dados.numPro}"
														data-hover="tooltip"
														title="Observação do processo: ${dados.numero}"
														data-toggle="modal" data-target=".processoObs" id="tempObs-${dados.numPro}">
														<i class="fa fa-file-o"></i> Obs.
													</button>
												</td>
											</tr>

										</c:forEach>

									</tbody>
								</table>
								
								<div class="text-center">

									<b>${vlIni} - ${vlFim} de ${contador} &nbsp&nbsp|&nbsp&nbsp</b>

									<c:if test="${currentPage != 1}">
										<a
											href="sistema?page=processo&action=${action}&paramPagination=true&pagina=${currentPage - 1}"
											class="btn btn-sm btn-default">Anterior</a>

									</c:if>
									<c:if test="${currentPage lt numberOfPages}">
										<a
											href="sistema?page=processo&action=${action}&paramPagination=true&pagina=${currentPage + 1}"
											class="btn btn-sm btn-default">Próxima</a>
									</c:if>
								</div>

							</c:otherwise>
						</c:choose>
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
		aria-labelledby="myLargeModalLabel">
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

</body>

</html>
