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
							<i class="fa fa-fw fa-inbox"></i> Tipo/Subtipo <small>Cadastro
								de Tipo e Subtipo!</small>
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
							<input type="hidden" name="action" value="salvarCadastroTipo">

							<p class="breadcrumb-ged">Dados do cadastro para Tipo</p>

							<div class="form-group">
								<label class="col-sm-4 control-label">Descrição Tipo:</label>
								<div class="col-sm-7">
									<input type="text" style='text-transform: uppercase'
										name="descricaoTipo" class="form-control input-sm"
										placeholder="Descrição Subtipo">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-4 control-label">Dias para expurgo:</label>
								<div class="col-sm-3">
									<input type="number" value="0" style='text-transform: uppercase'
										name="expurgo" class="form-control input-sm"
										placeholder="00">
								</div>
							</div>

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Cadastrar
										Tipo</button>
								</div>
							</div>

						</form>

					</div>

					<div class="col-sm-6">
						<form class="form-horizontal" method="post" id="form-subTipo"
							action="sistema?page=tipoSubtipo">
							<input type="hidden" name="action" value="salvarCadastroSubTipo">

							<p class="breadcrumb-ged">Dados do cadastro para Subtipo</p>

							<div class="form-group">
								<label class="col-sm-4 control-label">Definir Tipo:</label>
								<div class="col-sm-7">
									<select class="form-control input-sm" name="listTipo"
										id="listTipo">
										<option value="">--</option>
										<c:forEach var="dados" items="${listTipo}">
											<option value="${dados.idTipo}">${dados.descricaoTipo}</option>
										</c:forEach>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-4 control-label">Descrição Subtipo:</label>
								<div class="col-sm-7">
									<input type="text" style='text-transform: uppercase'
										name="descricaoSubTipo" class="form-control input-sm"
										placeholder="Descrição Subtipo">
								</div>
							</div>

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Cadastrar
										Subtipo</button>
								</div>
							</div>
						</form>
					</div>

				</div>

				<hr>

				<div class="col-sm-5">
					<p class="breadcrumb-ged">Listagem de Tipos</p>
					<table class="table table-striped table-hover">
						<thead>
							<tr>
								<th class="col-sm-1 text-center">Cod</th>
								<th>Descrição Tipo</th>
								<th class="col-sm-1 text-center">Status</th>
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
							</tr>
						</thead>
						<tbody>

							<c:forEach var="dados" items="${listSubTipo}">
								<tr>
									<th>${dados.descricaoTipo}</th>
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


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->


</body>

</html>
