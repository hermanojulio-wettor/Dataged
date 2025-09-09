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
							<i class="fa fa-fw fa-search-minus"></i> Processo <small>Listagem
								de processo sem arquivo</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

					<div class="col-sm-12">

						<p class="breadcrumb-ged">Processo encontrados: <b>${quantidade}</b></p>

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
											<th>Processo</th>
											<th>Assunto</th>
											<th>Data</th>
											<th class="col-sm-1 text-center">Ação</th>
										</tr>
									</thead>
									<tbody>

										<c:forEach var="dados" items="${dadosList}">

											<tr>
												<td><a href="sistema?page=processo&action=visualizar&registro=${dados.numPro}&tramitacao=true&numPro=${dados.numPro}&processo=${dados.numero}&assunto=${dados.codAss}&flag=1">${dados.numero}</a></td>
												<td>${dados.descAssunto}</td>
												<td>${dados.dataTextIni}</td>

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
