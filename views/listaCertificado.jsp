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
							<i class="fa fa-fw fa-external-link"></i>Emissão de Certificado<small>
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
							action="sistema?page=AmpliaCert">
							<input type="hidden" name="action" value="listaConsulta">

							<p class="breadcrumb-ged">Consulta</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta"
											placeholder="Nome"> <span
											class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>

								<div class="col-sm-4 pull-right text-right">
									<a href="sistema?page=AmpliaCert&action=listar"><button
											class="btn btn-default" type="button">Atualizar</button> </a>
								</div>
							</div>
						</form>

						<hr>


						<c:choose>
							<c:when test="${empty dadosList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
									Nenhuma solicitação de certificado gerada!
								</div>
							</c:when>
							<c:otherwise>


								<table class="table table-striped table-hover">
									<thead>
										<tr>
											<th>Cliente</th>
											<th>Status</th>
											<th class="col-sm-1 text-center">Data Emissão</th>
											<th class="col-sm-1 text-center">Data validade</th>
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
												<td>${dados.alias}</td>
												<td class="col-sm-1 text-center">
													<c:choose>
														<c:when test="${dados.status == 'Issued'}">
															<span class="label label-success">Emitido</span>
														</c:when>
														<c:when test="${dados.status == 'Pending'}">
															<span class="label label-warning">Pendente</span>
														</c:when>
														<c:when test="${dados.status == 'Revogado'}">
															<span class="label label-danger">Revogado</span>
														</c:when>
														<c:when test="${dados.status == 'Cancelado'}">
															<span class="label label-default">Cancelado</span>
														</c:when>
														<c:otherwise>
															<span class="label label-default">${dados.status}</span>
														</c:otherwise>
													</c:choose>
												</td>
												<td class="col-sm-1 text-center">${dados.dataEmissaoText}</td>
												<td class="col-sm-1 text-center">${dados.dataExpText}</td>

												<td class="col-sm-1 text-center">

													<div class="btn-group">
														<button type="button"
															class="btn btn-default btn-xs dropdown-toggle"
															data-toggle="dropdown">
															&nbsp<i class="fa fa-bars"></i>&nbsp
														</button>

														<ul class="dropdown-menu">
															<c:choose>
																<c:when test="${dados.status == 'Issued'}">
																	<li>
																		<form action="sistema?page=AmpliaCert" method="post">
																			<input type="hidden" name="action"
																				   value="revogarCert">
																			<input type="hidden" name="orderID"
																				   value="${dados.orderID}">
																			<button
																					class="btn btn-default btn-sm btn-block btn-menu"
																					type="submit" data-placement="top"
																					data-hover="tooltip"
																					title="Revogar certificado">
																				<i class="fa fa-times"></i>&nbsp Revogar Certificado
																			</button>
																		</form>
																	</li>
																</c:when>
																<c:when test="${dados.status == 'Pending'}">
																	<li>
																		<form action="sistema?page=AmpliaCert" method="post">
																			<input type="hidden" name="action" value="cancelarSoli">
																			<input type="hidden" name="orderID"
																				   value="${dados.orderID}">
																			<button
																					class="btn btn-default btn-sm btn-block btn-menu"
																					type="submit" data-placement="top"
																					data-hover="tooltip"
																					title="Cancelar a emissão do certificado">
																				<i class="fa fa-ban"></i>&nbsp Cancelar Solicitação
																			</button>
																		</form>
																	</li>
																</c:when>
																<c:otherwise>
																	<span class="label label-default">${dados.status}</span>
																</c:otherwise>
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
<!-- Modal -->


</body>

</html>
