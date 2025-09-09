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
							<i class="fa fa-fw fa-inbox"></i> Setor/Local <small>Listagem de Setor/Local</small>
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

						<form class="form-horizontal" method="post" action="sistema?page=setorLocal">
							<input type="hidden" name="action" value="consulta">

							<p class="breadcrumb-ged">Consultar</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta"
											placeholder="Setor/Local/Sigla "> <span class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>

								<div class="col-sm-4 pull-right text-right">
									<a href="sistema?page=setorLocal&action=listar"><button class="btn btn-default"
											type="button">Listar todos</button> </a>
								</div>
							</div>
						</form>

						<p class="breadcrumb-ged">Listagem</p>
						<table class="table table-striped table-hover">
							<thead>
								<tr>
									<th>Descrição Local</th>
									<th>Sigla</th>
									<th>Local superior</th>
									<th>Nível</th>
									<th>Nº Doc Fluxo</th>
									<th>MB</th>
									<th class="col-sm-1 text-center">Ver</th>
									<th class="col-sm-1 text-center">Status</th>
									<th class="col-sm-1 text-center">Ação</th>
								</tr>
							</thead>
							<tbody>

								<c:forEach var="dados" items="${dadosList}">
									<tr>
										<td>${dados.descricao}</td>
										<td>${dados.sigla}</td>
										<td>${dados.localSuperDesc}</td>
										<td>${dados.nivel}</td>
										<td>${dados.numDocFlux}</td>
										<td>${dados.tamDoc}</td>
										<td class="text-center"><c:choose>
												<c:when test="${dados.visualizacao == 1}">
													<p class="label label-success">Todos setores</p>
												</c:when>
												<c:when test="${dados.visualizacao == 0}">
													<p class="label label-default">Somente setor</p>
												</c:when>
											</c:choose></td>
										<td class="col-sm-1 text-center"><c:choose>
												<c:when test="${dados.status == 1}">
													<p class="label label-success">Ativo</p>
												</c:when>
												<c:when test="${dados.status == 0}">
													<p class="label label-danger">Inativo</p>
												</c:when>
											</c:choose></td>

										<td class="col-sm-1 text-center">

											<div class="btn-group">
												<button type="button" class="btn btn-default btn-xs dropdown-toggle"
													data-toggle="dropdown">
													&nbsp<i class="fa fa-bars"></i>&nbsp
												</button>
												<ul class="dropdown-menu">
													<li>
														<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
															data-hover="tooltip" title="Visualizar" data-toggle="modal"
															data-target="#modal-visualizar-${dados.idSL}">
															<i class="fa fa-eye"></i> Visualizar
														</button>
													</li>

													<c:if test="${fn:contains(permissoesPerfil, 82)}">
														<li>
															<form action="sistema?page=setorLocal" method="post">
																<input type="hidden" name="action" value="editar"> <input type="hidden"
																	name="registro" value="${dados.idSL}">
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

									<!-- Modal -->
									<div class="modal fade" id="modal-visualizar-${dados.idSL}" tabindex="-1" role="dialog"
										aria-labelledby="myModalLabel">
										<div class="modal-dialog" role="document">
											<div class="modal-content">
												<div class="modal-header">
													<button type="button" class="close" data-dismiss="modal" aria-label="Close">
														<span aria-hidden="true">&times;</span>
													</button>
													<h4 class="modal-title" id="myModalLabel">Visualização</h4>
												</div>
												<div class="modal-body">
													<p class="breadcrumb-ged">Informações do Setor/Local</p>

													<label class="col-xs-3 text-right">Descrição:</label>
													<p class="col-xs-9">${dados.descricao}</p>

													<label class="col-xs-3 text-right">Sigla:</label>
													<p class="col-xs-9">${dados.sigla}</p>

													<label class="col-xs-3 text-right">Orgão:</label>
													<p class="col-xs-9">${dados.orgaoDesc}</p>

													<label class="col-xs-3 text-right">Local Superior:</label>
													<p class="col-xs-9">${dados.localSuperDesc}</p>

													<label class="col-xs-3 text-right">Nível:</label>
													<p class="col-xs-9">${dados.nivel}</p>

													<label class="col-xs-3 text-right">Fluxo:</label>
													<p class="col-xs-9">${dados.numDocFlux}</p>

													<label class="col-xs-3 text-right">Tamanho:</label>
													<p class="col-xs-9">${dados.tamDoc}</p>

													<label class="col-xs-3 text-right">Visualização:</label>
													<p class="col-xs-9">
														<c:choose>
															<c:when test="${dados.visualizacao == 1}">Todos setores</c:when>
															<c:when test="${dados.visualizacao == 0}">Somente setor</c:when>
														</c:choose>
													</p>

													<label class="col-xs-3 text-right">Responsavel:</label>
													<p class="col-xs-9">${dados.responsavelDesc}&nbsp</p>

													<label class="col-xs-3 text-right">Data de cadastro:</label>
													<p class="col-xs-9">
														<fmt:formatDate value="${dados.dataCadastro}" type="date" pattern="MM/dd/yyyy HH:mm" />
													</p>

													<label class="col-xs-3 text-right">Status:</label>
													<c:choose>
														<c:when test="${dados.status == 1}">
															<p class="col-xs-3 label label-success">Ativo</p>
														</c:when>
														<c:when test="${dados.status == 0}">
															<p class="col-xs-3 label label-danger">Inativo</p>
														</c:when>
													</c:choose>

												</div>
												<div class="modal-footer" style="clear: both;">
													<button type="button" class="btn btn-default btn-sm" data-dismiss="modal">Fechar</button>
												</div>
											</div>
										</div>
									</div>

								</c:forEach>

							</tbody>
						</table>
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
