<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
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
							<i class="fa fa-fw fa-inbox"></i> Processo <small>Listagem de processo!</small>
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


						<form class="form-horizontal" method="post" action="sistema?page=processo">
							<input type="hidden" name="action" value="consultarSimples">

							<p class="breadcrumb-ged">Consulta simples</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta"
											placeholder="Consultar processo"> <span class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>

								<div class="col-sm-4 pull-right text-right">
								<c:if test="${verTodos == true}">
									<a href="sistema?page=processo&action=listar" class="btn btn-default">Listar todos </a>
								</c:if> 
								<a href="sistema?page=consulta?action=null" class="btn btn-default">Consulta completa</a>
								</div>
							</div>
						</form>

						<p class="breadcrumb-ged">
							Listagem &nbsp|&nbsp <a href="sistema?page=processo&action=listar"
								class="btn btn-default btn-xs">Atualizar </a> <span class="pull-right">Total de
								registros: ${contador}</span>
							<button class="btn btn-default btn-xs" type="button"
								onclick="javascript: window.self.print();">
								<i class="fa fa-file-pdf-o" aria-hidden="true"></i> Imprimir
							</button>
						</p>

						<c:choose>
							<c:when test="${empty dadosList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br> Nenhum resultado
									encontrado para a pesquisa realizada!
								</div>
							</c:when>
							<c:otherwise>


								<div id="print" class="conteudo col-sm-12">
								<table class="table table-striped table-hover">
									<thead>
										<tr>
											<th>Documento</th>
											<th class="text-left">Prazo SLA</th>
											<th>Requerente</th>
											<th>Assunto</th>
											<th class="col-sm-1 text-center">StatusPro</th>
											<th class="col-sm-1 text-center">Data Início</th>
											<th class="col-sm-1 text-center">Ação</th>
										</tr>
									</thead>
									<tbody>

										<c:forEach var="dados" items="${dadosList}">

											<tr>
													<%-- <td><a href="sistema?page=processo&action=visualizar&registro=${dados.numPro}&tramitacao=true&numPro=${dados.numPro}&processo=${dados.numero}&assunto=${dados.codAss}&flag=1">${dados.numero}</a></td> --%>
												<td><a href="sistema?page=processo&action=visualizar&registro=${dados.numPro}&tramitacao=true&numPro=${dados.numPro}&processo=${dados.numero}&assunto=${dados.codAss}&flag=1">${dados.numero}</a>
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
													<c:otherwise>
														&nbsp
													</c:otherwise>
												</c:choose> 
												</td>
												<td class="text-left"><span id="prazo-${dados.numPro}"></span>&nbsp;</td>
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
															<span class="label label-danger">Arquivo Permanente</span>
														</c:when>
													</c:choose></td>

												<td class="col-sm-1 text-center">${dados.dataTextIni}</td>

												<td class="col-sm-1 text-center">

													<div class="btn-group">
														<button type="button" class="btn btn-default btn-xs dropdown-toggle"
															data-toggle="dropdown">
															&nbsp<i class="fa fa-bars"></i>&nbsp
														</button>
														<ul class="dropdown-menu">
															<li>
																<form action="sistema?page=processo" method="post">
																	<input type="hidden" name="action" value="visualizar"> <input type="hidden"
																		name="registro" value="${dados.numPro}">
																	<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
																		data-placement="top" data-hover="tooltip"
																		title="Visualizar e Movimentar esse processo: ${dados.numero}">
																		<i class="fa fa-eye"></i> Visualizar/Movimentar
																	</button>
																</form>
															</li>

															<c:if test="${fn:contains(permissoesPerfil, 80)}">
																<li>
																	<form action="sistema?page=processo" method="post">
																		<input type="hidden" name="action" value="editar"> <input type="hidden"
																			name="registro" value="${dados.numPro}">
																		<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
																			data-placement="top" data-hover="tooltip" title="Editar">
																			<i class="fa fa-pencil-square-o"></i> Editar
																		</button>
																	</form>
																</li>
															</c:if>
														</ul>
													</div>

												</td>

											</tr>
											<script type="text/javascript">
												if (${dados.slaHs>0} && ${dados.dataRec != null}){
													var today = Date.now();
													var inicio = new Date("${dados.dataRec}");
													document.getElementById("prazo-${dados.numPro}").innerHTML = (${dados.slaHs}-(today-inicio)/36e5).toFixed(0) + "h";
												} else {
													document.getElementById("prazo-${dados.numPro}").innerHTML = "";
												}
											</script>

										</c:forEach>

									</tbody>
								</table>
								</div>

								<div class="text-center">

									<b>${vlIni} - ${vlFim} de ${contador} &nbsp&nbsp|&nbsp&nbsp</b>

									<c:if test="${currentPage != 1}">
										<a
											href="sistema?page=${page}&action=${action}&paramPagination=true&pagina=${currentPage - 1}"
											class="btn btn-sm btn-default">Anterior</a>

									</c:if>
									<c:if test="${currentPage lt numberOfPages}">
										<a
											href="sistema?page=${page}&action=${action}&paramPagination=true&pagina=${currentPage + 1}"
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
	
	<script src="web-files-new/js/scriptsProcesso.js"></script>
	<script>
		function cont() {
			var conteudo = document.getElementById('print').innerHTML, tela_impressao = window
					.open('about:blank');							
			tela_impressao.document.write(conteudo);
			tela_impressao.window.print();
			tela_impressao.window.close();
		}
	</script>

</body>

</html>
