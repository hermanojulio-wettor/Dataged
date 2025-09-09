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
							<i class="fa fa-fw fa-inbox"></i> Prazo <small>Listagem</small>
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

						<form class="form-horizontal" method="post" action="sistema?page=fase">
							<input type="hidden" name="action" value="consultar">

							<p class="breadcrumb-ged">Consulta</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta" placeholder="Descrição">
										<span class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>

								<div class="col-sm-4 pull-right text-right">
									<a href="sistema?page=fase&action=listar"><button class="btn btn-default" type="button">Listar
											todos</button> </a>
								</div>
							</div>
						</form>

						<p class="breadcrumb-ged">Listagem</p>
						<table class="table table-striped table-hover">
							<thead>
								<tr>
									<th>Descrição prazo</th>
									<th>Dias para vencimento</th>
									<th>Dias para aviso</th>
									<th>Observação</th>
									<th class="col-sm-1 text-center">Status</th>
									<th class="col-sm-1 text-center">Ação</th>
								</tr>
							</thead>
							<tbody>

								<c:forEach var="dados" items="${dadosList}">
									<tr>
										<td>${dados.descricao}</td>
										<td>${dados.qtdeDiasVenc}</td>
										<td>${dados.qtdeDiasAviso}</td>
										<td class="col-sm-3">${dados.obs}</td>

										<td class="col-sm-1 text-center"><c:choose>
												<c:when test="${dados.status == 0}">
													<p class="label label-success">Ativo</p>
												</c:when>
												<c:when test="${dados.status == 1}">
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
													<c:if test="${fn:contains(permissoesPerfil, 78)}">
														<li>
															<form action="sistema?page=fase" method="post">
																<input type="hidden" name="action" value="editar"> <input type="hidden"
																	name="registro" value="${dados.codFase}">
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
