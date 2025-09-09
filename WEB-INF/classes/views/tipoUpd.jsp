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
							<i class="fa fa-fw fa-inbox"></i> Tipo/Subtipo <small>Atualização</small>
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



					<div class="col-sm-6">

						<form class="form-horizontal" method="post" id="form-tipo"
							action="sistema?page=tipoSubtipo">
							<input type="hidden" name="action" value="atualizarTipo">
							<input type="hidden" name="registro" value="${tipo.idTipo}">

							<p class="breadcrumb-ged">Dados</p>

							<div class="form-group">
								<label class="col-sm-4 control-label">Órgão/Empresa:</label>
								<div class="col-sm-6 text-left">
									<label class="control-label">${tipo.descGrupoTipo}</label>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-4 control-label">STATUS:</label>
								<div class="col-sm-6">
									<div class="onoffswitch">
										<c:choose>
											<c:when test="${tipo.statusTipo eq 1}">
												<input type="checkbox" name="status" CHECKED
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
											<c:when test="${tipo.statusTipo eq 0}">
												<input type="checkbox" name="status"
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
										</c:choose>
										<label class="onoffswitch-label" for="myonoffswitch">
											<span class="onoffswitch-inner"></span> <span
											class="onoffswitch-switch"></span>
										</label>
									</div>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-4 control-label">Código:</label>
								<div class="col-sm-6 text-left">
									<label class="control-label">${tipo.idTipo}</label>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-4 control-label">Descrição Tipo:</label>
								<div class="col-sm-7">
									<input type="text" style='text-transform: uppercase'
										name="descricaoTipo" class="form-control input-sm"
										value="${tipo.descricaoTipo}">
								</div>
							</div>
							
							
							<div class="form-group">
								<label class="col-sm-4 control-label">Dias para expurgo:</label>
								<div class="col-sm-3">
									<input type="number" style='text-transform: uppercase'
										name="expurgo" class="form-control input-sm"
										value="${tipo.expurgo}">
								</div>
							</div>

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Atualizar
										Tipo</button>
								</div>
							</div>

						</form>

					</div>

					<div class="col-sm-6">
						<p class="breadcrumb-ged">SubTipos vinculados</p>
						<table class="table table-striped table-hover">
							<thead>
								<tr>
									<th class="col-sm-1 text-center">CodSubTipo</th>
									<th>SubTipo</th>
									<th class="col-sm-1 text-center">Status</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="dados" items="${subtipo}">
									<tr>
										<th scope="row" class="col-sm-1 text-center">${dados.idSubTipo}</th>
										<td>${dados.descricaoSubTipo}</td>
										<td class="col-sm-1 text-center"><c:choose>
												<c:when test="${dados.statusSubTipo == 0}">
													<span class="label label-danger">Inativo</span>
												</c:when>
												<c:when test="${dados.statusSubTipo == 1}">
													<span class="label label-success">Ativo</span>
												</c:when>
											</c:choose></td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</div>

					<br>

				</div>



			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->


</body>

</html>
