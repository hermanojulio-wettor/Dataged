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

		<nav class="navbar navbar-static-top"> <img
			src="web-files-new/img/login-default.png" width="200"
			style="margin: 20px 30px 0;" /> </nav>

		<div id="page-wrapper2">
			<div class="row">


				<c:if test="${not empty mensagem}">
					<div class="alerta animated bounceInRight">
						<p class="alerta-fechar text-right">×</p>
						<p class="alerta-mensagem">${mensagem}</p>
					</div>
				</c:if>


				<div class="col-lg-12">
					<div class="page-header">
						<h3>
							<i class="fa fa-fw fa-file-text-o"></i> Chamados Técnicos <a
								href='#' class="btn btn-default btn-sm pull-right"
								onClick="javascript:history.go(-1)" title='Pop Up'>Voltar
								para home</a>
						</h3>
					</div>
				</div>
			</div>

			<div class="row">
				<div class="col-lg-12">



					<c:choose>
						<c:when test="${empty dadosList}">
							<div class="text-center">
								<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
								Nenhum chamado encontrado
							</div>
						</c:when>
						<c:otherwise>

							<table class="table">
								<thead>
									<tr>
										<th>Chamado</th>
										<th>Requerente</th>
										<th>Assunto</th>
										<th class="col-sm-1 text-center">Abertura</th>
										<th class="col-sm-1 text-center">Recebido</th>
										<th class="col-sm-1 text-center">Dias</th>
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

										<c:choose>
											<c:when test="${dados.flagTrami == 0}">
												<c:set var='negrito' value='bold' />
											</c:when>
											<c:otherwise>
												<c:set var='negrito' value='normal' />
											</c:otherwise>
										</c:choose>

										<tr style="background: ${cor}; font-weight: ${negrito};">
											<td>
											
												<c:choose>
													<c:when test="${dados.slaId == 1}">
														<span class="label label-danger">${dados.slaHs}h - ${dados.slaDesc}</span>&nbsp;
													</c:when>
													<c:when test="${dados.slaId == 2}">
														<span class="label label-warning">${dados.slaHs}h - ${dados.slaDesc}</span>&nbsp;
													</c:when>
													<c:when test="${dados.slaId == 3}">
														<span class="label label-primary">${dados.slaHs}h - ${dados.slaDesc}</span>&nbsp;
													</c:when>
													<c:when test="${dados.slaId == 4}">
														<span class="label label-default">A definir - ${dados.slaDesc}</span>&nbsp;
													</c:when>
												</c:choose> 
												
												<c:choose>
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
														<span class="label label-danger">Arquivo Permanente</span>
													</c:when>
												</c:choose> 
												
												<input type="checkbox" name="loteCheck"
												value="${dados.numPro},${dados.numero},${dados.prioridade},${dados.idGedTramita},${dados.sequencial},${dados.flagTrami}"
												id="abrirLote-${i.count}" style="display: none;"> 
												<c:if
													test="${dados.prioridade == 1}">
													<span class="fa fa-star" style="color: #f0ad4e;"></span>
												</c:if> 
												<b style="color: #337ab7; font-weight: 900; margin-left: 5px;">${dados.numero}</b>

											</td>

											<td>${dados.nomeCli}</td>
											<td>${dados.descAssunto}</td>
											<td class="col-sm-1 text-center">${dados.dataTextIni}</td>
											<td class="col-sm-2 text-center"><fmt:formatDate
													value="${dados.dataRec}" type="date"
													pattern="dd/MM/yyyy HH:mm" /></td>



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
															<form action="peticionamentodataged" method="post">
																<input type="hidden" name="action"
																	value="visualizarProcessoOnline"> <input
																	type="hidden" name="registro" value="${dados.numPro}">
																<input type="hidden" name="tramitacao" value="true">
																<input type="hidden" name="numPro"
																	value="${dados.numPro}"> <input type="hidden"
																	name="processo" value="${dados.numero}"> <input
																	type="hidden" name="assunto" value="${dados.codAss}">
																<input type="hidden" name="idTrami"
																	value="${dados.idGedTramita}"> <input
																	type="hidden" name="flag" value="${dados.flagTrami}">
																<input type="hidden" name="setor" value="${setor}">
																<input type="hidden" name="localTrami" value="${dados.locTrami}">
																<button
																	class="btn btn-default btn-sm btn-block btn-menu"
																	type="submit" data-placement="top" data-hover="tooltip"
																	title="Visualizar processo: ${dados.numero}">
																	<i class="fa fa-eye"></i>&nbsp Visualizar chamado
																</button>
															</form>
														</li>

														<c:if test="${dados.statusPro != 2 && dados.locTrami == 390}">


															<li>
																<form action="peticionamentodataged" method="post">
																	<input type="hidden" name="action"
																		value="arquivarChamado"> <input type="hidden"
																		name="numPro" value="${dados.numPro}"> <input
																		type="hidden" name="processo" value="${dados.numero}">
																	<input type="hidden" name="assunto"
																		value="${dados.codAss}"> <input type="hidden"
																		name="idTrami" value="${dados.idGedTramita}">
																	<input type="hidden" name="flag"
																		value="${dados.flagTrami}"> <input
																		type="hidden" name="nome" value="${nome}"> <input
																		type="hidden" name="cnpj" value="${cnpj}"> <input
																		type="hidden" name="email" value="${email}"> <input
																		type="hidden" name="setor" value="${setor}">


																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip"
																		title="Validar e arquivar esse chamado ${dados.numero}">
																		<i class="fa fa-thumbs-o-up"></i>&nbsp Validar chamado	
																	</button>
																</form>
															</li>
															<li>
																<form action="peticionamentodataged" method="post">
																	<input type="hidden" name="action" value="despachar">
																	<input type="hidden" name="numPro"
																		value="${dados.numPro}"> <input type="hidden"
																		name="processo" value="${dados.numero}"> <input
																		type="hidden" name="assunto"
																		value="${dados.descAssunto}"> <input
																		type="hidden" name="requerente"
																		value="${dados.nomeCli}"> <input type="hidden"
																		name="prioridade" value="${dados.prioridade}">
																	<input type="hidden" name="idTrami"
																		value="${dados.idGedTramita}"> <input
																		type="hidden" name="sequencial"
																		value="${dados.sequencial}"> <input
																		type="hidden" name="flag" value="${dados.flagTrami}">

																	<input type="hidden" name="nome" value="${nome}">
																	<input type="hidden" name="cnpj" value="${cnpj}">
																	<input type="hidden" name="email" value="${email}">
																	<input type="hidden" name="setor" value="${setor}">

																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip"
																		title="Despachar esse processo: ${dados.numero}">
																		<i class="fa fa-thumbs-o-down"></i>&nbsp Não validar
																		chamado
																	</button>
																</form>
															</li>

														</c:if>
													</ul>
												</div>

											</td>
										</tr>

										<tr style="background: ${cor}; font-weight: ${negrito};">
											<td colspan="5"><small>
													Requerente: ${dados.emailRes} &nbsp;|&nbsp;
													Último local:
													${dados.locTramiDesc} &nbsp;-&nbsp; <fmt:formatDate
														value="${dados.dataTrami}" type="date"
														pattern="dd/MM/yyyy HH:mm" /> &nbsp|&nbsp Enviado por:
													${dados.usuTrami} &nbsp|&nbsp <c:if
														test="${dados.codFase > 0}">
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
																&nbsp;
																Prazo: ${dados.descricaoFase} &nbsp;&nbsp;
																Aviso: ${dados.dataAviso} &nbsp;&nbsp;
																Vencimento: ${dados.dataVenc} &nbsp;&nbsp;									
															</c:if>
											</small></td>
											<td colspan="2" class="col-sm-1 text-center">
												<button id="showObs-${dados.numPro}"
													class="btn btn-xs btn-default pull-right"
													style="margin-left: 10px; display: block;">Mostrar
													observação</button>
												<button id="hideObs-${dados.numPro}"
													class="btn btn-xs btn-default pull-right"
													style="margin-left: 10px; display: none;">Esconder
													observação</button>
											</td>
										</tr>
										<script>
											$(document)
													.ready(
															function() {
																$(
																		'#showObs-${dados.numPro}')
																		.click(
																				function() {
																					$(
																							"#viewObs-${dados.numPro}")
																							.fadeIn();
																					$(
																							"#hideObs-${dados.numPro}")
																							.fadeIn();
																					$(
																							"#showObs-${dados.numPro}")
																							.hide();
																				});
																$(
																		'#hideObs-${dados.numPro}')
																		.click(
																				function() {
																					$(
																							"#viewObs-${dados.numPro}")
																							.hide();
																					$(
																							"#hideObs-${dados.numPro}")
																							.hide();
																					$(
																							"#showObs-${dados.numPro}")
																							.fadeIn();
																				});
															});
										</script>

										<tr
											style="background: ${cor}; font-weight: ${negrito}; display: none;"
											id="viewObs-${dados.numPro}">
											<td colspan="7">
												<div class="col-sm-12"
													style="border: 1px #ccc dashed; padding: 15px 15px; background: #fff;">
													${dados.obs}</div>
											</td>
										</tr>

									</c:forEach>
								</tbody>
							</table>


						</c:otherwise>
					</c:choose>





				</div>
			</div>

			<br> <br>


		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->


</body>

</html>
