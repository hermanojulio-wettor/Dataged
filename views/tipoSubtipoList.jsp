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
							<i class="fa fa-fw fa-inbox"></i> Tipo/Subtipo <small>Listagem de Tipo e SubTipos!</small>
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

						<form class="form-horizontal" method="post" action="sistema?page=tipoSubtipo">
							<input type="hidden" name="action" value="consultar">

							<p class="breadcrumb-ged">Consulta</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta" placeholder="Tipo / Subtipo">
										<span class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>

								<div class="col-sm-4 pull-right text-right">
									<a href="sistema?page=tipoSubtipo&action=listar"><button class="btn btn-default"
											type="button">Listar todos</button> </a>
								</div>
							</div>
						</form>

						<hr>

						<div class="col-sm-5">
							<p class="breadcrumb-ged">Listagem de Tipos</p>
							<table class="table table-striped table-hover">
								<thead>
									<tr>
										<th class="col-sm-1 text-center">Cod</th>
										<th>Descrição Tipo</th>
										<th class="col-sm-1 text-center">Status</th>
										<th class="col-sm-1 text-center">Ação</th>
									</tr>
								</thead>
								<tbody>

									<c:forEach var="dados" items="${listTipo}">
										<tr>
											<th scope="row" class="col-sm-1 text-center">${dados.idTipo}</th>
											<td>${dados.descricaoTipo}</td>
											<td class="col-sm-1 text-center"><c:choose>
													<c:when test="${dados.statusTipo == 0}">
														<span class="label label-danger">Inativo</span>
													</c:when>
													<c:when test="${dados.statusTipo == 1}">
														<span class="label label-success">Ativo</span>
													</c:when>
												</c:choose></td>
											<td class="col-sm-1 text-center">
												<div class="btn-group">
													<button type="button" class="btn btn-default btn-xs dropdown-toggle"
														data-toggle="dropdown">
														&nbsp<i class="fa fa-bars"></i>&nbsp
													</button>
													<ul class="dropdown-menu">
														<c:if test="${fn:contains(permissoesPerfil, 83)}">
															<li>
																<form action="sistema?page=tipoSubtipo" method="post">
																	<input type="hidden" name="action" value="editarTipo"> <input type="hidden"
																		name="registro" value="${dados.idTipo}">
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
									</c:forEach>

								</tbody>
							</table>
						</div>

						<div class="col-sm-7">
							<p class="breadcrumb-ged">Listagem de SubTipos</p>

							<table class="table table-striped table-hover">
								<thead>
									<tr>
										<th>Tipo</th>
										<th class="col-sm-1 text-center">CodSubTipo</th>
										<th>SubTipo</th>
										<th class="col-sm-1 text-center">Status</th>
										<th class="col-sm-1 text-center">Ação</th>
									</tr>
								</thead>
								<tbody>

									<c:forEach var="dadosSub" items="${listSubTipo}">
										<tr>
											<td>${dadosSub.descricaoTipo}</td>
											<th scope="row" class="col-sm-1 text-center">${dadosSub.idSubTipo}</th>
											<td>${dadosSub.descricaoSubTipo}</td>
											<td class="col-sm-1 text-center"><c:choose>
													<c:when test="${dadosSub.statusSubTipo == 0}">
														<span class="label label-danger">Inativo</span>
													</c:when>
													<c:when test="${dadosSub.statusSubTipo == 1}">
														<span class="label label-success">Ativo</span>
													</c:when>
												</c:choose></td>
											<td class="col-sm-1 text-center">
												<div class="btn-group">
													<button type="button" class="btn btn-default btn-xs dropdown-toggle"
														data-toggle="dropdown">
														&nbsp<i class="fa fa-bars"></i>&nbsp
													</button>
													<ul class="dropdown-menu">
														<c:if test="${fn:contains(permissoesPerfil, 84)}">
														<li>
															<form action="sistema?page=tipoSubtipo" method="post">
																<input type="hidden" name="action" value="editarSubTipo"> <input
																	type="hidden" name="registro" value="${dadosSub.idSubTipo}">
																<c:choose>
																	<c:when test="${dadosSub.statusTipoBySubtipo == 0}">
																		<span class="label label-primary">Desativado</span>
																	</c:when>
																	<c:when test="${dadosSub.statusTipoBySubtipo == 1}">
																		<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
																			data-placement="top" data-hover="tooltip" title="Editar">
																			<i class="fa fa-pencil-square-o"></i> Editar
																		</button>
																	</c:when>
																</c:choose>
															</form>
														</li>
														</c:if>
													</ul>
												</div>
											</td>
										</tr>

									</c:forEach>

								</tbody>
							</table>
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


</body>

</html>