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
							<i class="fa fa-fw fa-inbox"></i> Convênio/Requerente <small>Listagem</small>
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


						<p class="breadcrumb-ged">Listagem</p>
						<table class="table table-striped table-hover">
							<thead>
								<tr>
									<th class="col-sm-1 text-center">#</th>
									<th>Categoria/Convênio</th>
									<th>Requerente</th>
									<th>Utilização</th>
									<th>Contratação</th>
									<th class="col-sm-1 text-center">Ação</th>
								</tr>
							</thead>
							<tbody>

								<c:forEach var="dados" items="${dadosList}">
									<tr>
										<td class="col-sm-1 text-center">${dados.idConvenio}</td>
										<td>${dados.categoria} / ${dados.descConvenio}</td>
										<td>${dados.descRequerente}</td>
										<td>
											<fmt:formatDate value="${dados.dataContrato}" pattern="dd/MM/yyyy"/>
										</td>
										<td>
											<fmt:formatDate value="${dados.dataUtilizacao}" pattern="dd/MM/yyyy"/>
										</td>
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
													<%-- <c:if test="${fn:contains(permissoesPerfil, 77)}"> --%>
														<li>
															<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
															data-hover="tooltip" title="Visualizar" data-toggle="modal"
															data-target="#modal-visualizar-modelo" data-obs="${dados.obs}" id="observacaoConvenio">
															<i class="fa fa-eye"></i> Visualizar
														</button>
														</li>
													<%-- </c:if> --%>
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
	
	
	
	<!-- Small modal -->
	<div id="modal-visualizar-modelo" class="modal fade" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">Obervação</h4>
				</div>
				<div class="modal-body" id="conteudoOBS"></div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

</body>

</html>
