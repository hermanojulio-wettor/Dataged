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
							<i class="fa fa-fw fa-inbox"></i> Processo <small>Listagem
								de processos encontrados</small> 
								
								
								<!-- <a href="sistema?page=consulta&actionconsultarProcesso&imprimirExportar=true" class="btn btn-default btn-xs pull-right" style="margin-left: 10px;">Imprimir/Exportar</a>
								 -->
								<!-- <a
								href="sistema?page=processo&action=listar"
								class="btn btn-default btn-xs pull-right"
								style="margin-left: 10px;">Atualizar </a> <a href="#"
								class="btn btn-default btn-xs pull-right" id="btnExport"
								style="margin-left: 10px;">Exportar pra XLS</a> <a href="#"
								class="btn btn-default btn-xs pull-right"
								onclick="printDiv('content')"> Imprimir </a> -->

						</h3>
					</div>
				</div>
				<!-- /.row -->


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

					<div class="col-sm-12" id="content">

						<p class="breadcrumb-ged">
							Listagem de <b>${ dadosList.size()}</b> documentos encontrados
						</p>


						<br>


						<c:choose>
							<c:when test="${empty dadosList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
									Nenhum resultado encontrado para a pesquisa realizada!
								</div>
							</c:when>
							<c:otherwise>

								<table class="table" id="tblExport" style="display: none;">
									<thead>
										<tr>
											<th>Documento</th>
											<th>Prazo SLA</th>
											<th>Requerente</th>
											<th>Assunto</th>
											<th class="col-sm-1 text-center">Abertura</th>
											<th class="col-sm-1 text-center">Recebido</th>
											<th class="col-sm-1 text-center">Dias</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach items="${dadosList}" var="dados" varStatus="i">
											<tr style="background: ${cor}; font-weight: normal;">
												<td>${dados.numero}</td>

												<td>${dados.nomeCli}</td>
												<td>${dados.descAssunto}</td>
												<td class="col-sm-1 text-center">${dados.dataTextIni}</td>
												<td class="col-sm-2 text-center"><fmt:formatDate
														value="${dados.dataRec}" type="date"
														pattern="dd/MM/yyyy HH:mm" /></td>
												<td class="text-center">${dados.dias}</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>

								<table class="table">
									<thead>
										<tr>
											<th>Documento</th>
											<th>Prazo SLA</th>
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


											<tr style="background: ${cor}; font-weight: normal;">
												<td><input type="checkbox" name="loteCheck"
													value="${dados.numPro},${dados.numero},${dados.prioridade},${dados.idGedTramita},${dados.sequencial},${dados.flagTrami}"
													id="abrirLote-${i.count}" style="display: none;"> 
													
													<c:if
														test="${dados.prioridade == 1}">
														<span class="fa fa-star" style="color: #f0ad4e;"></span>
													</c:if> 
													
													
													<%-- <c:choose>
														<c:when test="${dados.slaId == 1}">
															<span class="label label-danger">${dados.slaHs}h -
																${dados.slaDesc}</span>&nbsp;
														</c:when>
														<c:when test="${dados.slaId == 2}">
															<span class="label label-warning">${dados.slaHs}h
																- ${dados.slaDesc}</span>&nbsp;
														</c:when>
														<c:when test="${dados.slaId == 3}">
															<span class="label label-primary">${dados.slaHs}h
																- ${dados.slaDesc}</span>&nbsp;
														</c:when>
														<c:when test="${dados.slaId == 4}">
															<span class="label label-default">A definir -
																${dados.slaDesc}</span>&nbsp;
														</c:when>
													</c:choose> --%> 
													
													
													<label for="button-submit-${dados.numPro}"
													style="color: #337ab7; font-weight: 900; cursor: pointer;">
														${dados.numero} </label>

													<form action="sistema?page=processo" method="post">
														<input type="hidden" name="action" value="visualizar">
														<input type="hidden" name="numPro" value="${dados.numPro}">
														<input type="hidden" name="tramitacao" value="true">
														<input type="hidden" name="registro"
															value="${dados.numPro}"> <input type="hidden"
															name="processo" value="${dados.numero}"> <input
															type="hidden" name="requerente" value="${dados.nomeCli}">
														<input type="hidden" name="assunto"
															value="${dados.descAssunto}"> <input
															type="hidden" name="idTrami"
															value="${dados.idGedTramita}"> <input
															type="hidden" name="flag" value="1">
														<button class="btn btn-default btn-xs" type="submit"
															id="button-submit-${dados.numPro}" style="display: none;">
															${dados.numero}</button>
													</form></td>
													
												<td>
													<span id="prazo-${dados.numPro}"></span>&nbsp;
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
															<li style="display: none;">
																<form action="#" method="post">
																	<!-- FORMS FILHOS NÃO FUNCIONAM SE NAO TIVER ESSE FORM NULL -->
																	<button type="submit">...</button>
																</form>
															</li>

															<c:if test="${fn:contains(permissoesPerfil, 51)}">
																<li>
																	<form action="sistema?page=processo" method="post">
																		<input type="hidden" name="action" value="visualizar">

																		<input type="hidden" name="tramitacao" value="true">
																		<input type="hidden" name="registro"
																			value="${dados.numPro}"> <input type="hidden"
																			name="numPro" value="${dados.numPro}"> <input
																			type="hidden" name="processo" value="${dados.numero}">
																		<input type="hidden" name="assunto"
																			value="${dados.codAss}"> <input type="hidden"
																			name="idTrami" value="${dados.idGedTramita}">
																		<input type="hidden" name="requerente"
																			value="${dados.nomeCli}"> <input
																			type="hidden" name="prioridade"
																			value="${dados.prioridade}"> <input
																			type="hidden" name="sequencial"
																			value="${dados.sequencial}"> <input
																			type="hidden" name="flag" value="1">

																		<button
																			class="btn btn-default btn-sm btn-block btn-menu"
																			type="submit" data-placement="top"
																			data-hover="tooltip"
																			title="Visualizar e Movimentar esse processo: ${dados.numero}">
																			<i class="fa fa-eye"></i>&nbsp Visualizar
																			documentação
																		</button>
																	</form>
																</li>
															</c:if>


															<c:if test="${fn:contains(permissoesPerfil, 80)}">
																<li>
																	<form action="sistema?page=processo" method="post">
																		<input type="hidden" name="action" value="editar">
																		<input type="hidden" name="registro"
																			value="${dados.numPro}">
																		<button
																			class="btn btn-default btn-sm btn-block btn-menu"
																			type="submit" data-placement="top"
																			data-hover="tooltip"
																			title="Editar informações do processo">
																			<i class="fa fa-pencil-square-o"></i> Editar processo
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
													<c:choose>
														<c:when test="${dados.slaId == 1}">
															<span class="label label-danger">${dados.slaHs}h -
																${dados.slaDesc}</span>&nbsp;
														</c:when>
														<c:when test="${dados.slaId == 2}">
															<span class="label label-warning">${dados.slaHs}h
																- ${dados.slaDesc}</span>&nbsp;
														</c:when>
														<c:when test="${dados.slaId == 3}">
															<span class="label label-primary">${dados.slaHs}h
																- ${dados.slaDesc}</span>&nbsp;
														</c:when>
														<c:when test="${dados.slaId == 4}">
															<span class="label label-default">A definir -
																${dados.slaDesc}</span>&nbsp;
														</c:when>
													</c:choose>
													De:
														${dados.locTramiDesc} &nbsp;-&nbsp; <fmt:formatDate
															value="${dados.dataTrami}" type="date"
															pattern="dd/MM/yyyy HH:mm" /> &nbsp|&nbsp Enviado por:
														${dados.usuTrami} &nbsp|&nbsp 
														
														Para: ${dados.locRecDesc} 
														
														<c:if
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
													<button id="showObs-${dados.numPro}" class="btn btn-xs btn-default pull-right" style="margin-left: 10px; display: block;">Mostrar observação</button>
													<button id="hideObs-${dados.numPro}" class="btn btn-xs btn-default pull-right" style="margin-left: 10px; display: none;">Esconder observação</button>
												</td>
											</tr>
											<script>
											$(document).ready(function() {
												$('#showObs-${dados.numPro}').click(function() {
													$("#viewObs-${dados.numPro}").fadeIn();
													$("#hideObs-${dados.numPro}").fadeIn();
													$("#showObs-${dados.numPro}").hide();
												});
												$('#hideObs-${dados.numPro}').click(function() {
													$("#viewObs-${dados.numPro}").hide();
													$("#hideObs-${dados.numPro}").hide();
													$("#showObs-${dados.numPro}").fadeIn();
												});
											});
											</script>
											<script type="text/javascript">
												if (${dados.slaHs>0}){
													var today = Date.now();
													var inicio = new Date("${dados.dataRec}");
													document.getElementById("prazo-${dados.numPro}").innerHTML = (${dados.slaHs}-(today-inicio)/36e5).toFixed(0) + "h";
												} else {
													document.getElementById("prazo-${dados.numPro}").innerHTML = "";
												}
											</script>
											<tr style="background: ${cor}; font-weight: ${negrito}; display: none;" id="viewObs-${dados.numPro}">
												<td colspan="7">
												<div class="col-sm-12" style="border: 1px #ccc dashed; padding: 15px 15px; background: #fff;">
													${dados.obs}
												</div>
												</td>
											</tr>

										</c:forEach>
									</tbody>
								</table>


								<%-- <div class="text-center">

			<b>${vlIni} - ${vlFim} de ${contador} &nbsp&nbsp|&nbsp&nbsp</b>

			<c:if test="${currentPage != 1}">
				<a
					href="sistema?page=workflow&action=${action}&tipo=${tipo}&abaNormal=${abaNormal}&abaAssunto=${abaAssunto}&abaFase=${abaFase}&abaUsuario=${abaUsuario}&abaLocal=${abaLocal}&paramPagination=true&pagina=${currentPage - 1}"
					class="btn btn-sm btn-default">Anterior</a>

			</c:if>
			<c:if test="${currentPage lt numberOfPages}">
				<a
					href="sistema?page=workflow&action=${action}&tipo=${tipo}&abaNormal=${abaNormal}&abaAssunto=${abaAssunto}&abaFase=${abaFase}&abaUsuario=${abaUsuario}&abaLocal=${abaLocal}&paramPagination=true&pagina=${currentPage + 1}"
					class="btn btn-sm btn-default">Próxima</a>
			</c:if>
		</div> --%>

							</c:otherwise>
						</c:choose>





						<hr>
						<br> <br>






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
