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
							<i class="fa fa-fw fa-bell"></i> Alertas e prioridades <small>Listagem</small>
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
							action="sistema?page=workflow">
							<input type="hidden" name="action"
								value="alertasPrioridadesConsultar">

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
									<a href="sistema?page=workflow&action=alertasPrioridades"><button
											class="btn btn-default" type="button">Atualizar</button> </a>
								</div>
							</div>
						</form>

						<hr>

						<p class="breadcrumb-ged">Listagem</p>

						<c:choose>
							<c:when test="${empty dadosList}">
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
											<th>Cliente</th>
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
												<td class="text-center"><c:if
														test="${dados.prioridade == 1}">
														<span class="fa fa-star" style="color: #f0ad4e;"></span>
													</c:if><a href="sistema?page=processo&action=visualizar&registro=${dados.numPro}&tramitacao=true&numPro=${dados.numPro}&processo=${dados.numero}&assunto=${dados.codAss}&idTrami=${dados.idGedTramita}&flag=${dados.flagTrami}">${dados.numero}</a></td>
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
																<form action="sistema?page=workflow" method="post">
																	<input type="hidden" name="action" value="despachar">
																	<input type="hidden" name="numPro"
																		value="${dados.numPro}"> <input type="hidden"
																		name="processo" value="${dados.numero}"> <input
																		type="hidden" name="prioridade"
																		value="${dados.prioridade}"> <input
																		type="hidden" name="idTrami"
																		value="${dados.idGedTramita}"> <input
																		type="hidden" name="sequencial"
																		value="${dados.sequencial}"> <input
																		type="hidden" name="flag" value="${dados.flagTrami}">
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip"
																		title="Despachar esse processo: ${dados.numero}">
																		<i class="fa fa-send"></i>&nbsp Despachar
																	</button>
																</form>
															</li>
															<li>
																<form action="sistema?page=workflow" method="post">
																	<input type="hidden" name="action" value="arquivar">
																	<input type="hidden" name="numPro"
																		value="${dados.numPro}"> <input type="hidden"
																		name="processo" value="${dados.numero}"> <input
																		type="hidden" name="idTrami"
																		value="${dados.idGedTramita}"> <input
																		type="hidden" name="flag" value="${dados.flagTrami}">
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip"
																		title="Arquivar esse processo: ${dados.numero}">
																		<i class="fa fa-hdd-o"></i>&nbsp Arquivar
																	</button>
																</form>
															</li>
															<li>
																<form action="sistema?page=workflow" method="post">
																	<input type="hidden" name="action"
																		value="arquivarPermanente"> <input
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
																		title="Arquivar permanente esse processo: ${dados.numero}">
																		<i class="fa fa-exclamation-circle"></i>&nbsp Enviar
																		Arquivo Permanente
																	</button>
																</form>
															</li>
															<li>
																<form action="sistema?page=fase" method="post">
																	<input type="hidden" name="action" value="setarFase">
																	<input type="hidden" name="numPro"
																		value="${dados.numPro}"> <input type="hidden"
																		name="processo" value="${dados.numero}"> <input
																		type="hidden" name="idTrami"
																		value="${dados.idGedTramita}"> <input
																		type="hidden" name="sequencial"
																		value="${dados.sequencial}"> <input
																		type="hidden" name="flag" value="${dados.flagTrami}">
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip"
																		title="Despachar esse processo: ${dados.numero}">
																		<i class="fa fa-bullhorn"></i>&nbsp Prazo
																	</button>
																</form>
															</li>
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
									&nbspFase: ${dados.descricaoFase} &nbsp&nbsp
									Aviso: ${dados.dataAviso} &nbsp&nbsp
									Vencimento: ${dados.dataVenc} &nbsp&nbsp									
								</c:if>
												</small></td>
												<td colspan="1" class="col-sm-1 text-center">
													<button class="btn btn-default btn-xs" type="submit"
														data-placement="top" data-number="${dados.numero}"
														data-process="${dados.numPro}"
														data-value="${dados.idGedTramita}" data-hover="tooltip"
														title="Observação em PDF do processo: ${dados.numero}"
														data-toggle="modal" data-target=".tempPdf" id="tempPdf">
														<i class="fa fa-file-pdf-o"></i> Obs
													</button>
												</td>
											</tr>

										</c:forEach>
									</tbody>
								</table>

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


</body>

</html>
