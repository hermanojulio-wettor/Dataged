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
							<i class="fa fa-fw fa-inbox"></i> Classe Financeira <small>Cadastro</small>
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

						<form class="form-horizontal" method="post" id="form-assunto" action="sistema?page=classeFinanceiro">
							<input type="hidden" name="action" value="salvarCadastro">

							<p class="breadcrumb-ged">Dados do cadastro</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Descrição:</label>
								<div class="col-sm-5">
									<input type="text" name="descricao" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="Classe">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Leitura
									Obrigatória:</label>
								<div class="col-sm-5">
									<div class="onoffswitch">
										<input type="checkbox" name="status" CHECKED
											class="onoffswitch-checkbox" id="myonoffswitch"> <label
											class="onoffswitch-label" for="myonoffswitch"> <span
											class="onoffswitch-inner"></span> <span
											class="onoffswitch-switch"></span>
										</label>
									</div>
								</div>
							</div>

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Cadastrar Classe</button>
								</div>
							</div>

						</form>

						<p class="breadcrumb-ged">Listagem das Classes Cadastradas</p>
						<table class="table table-striped table-hover">
							<thead>
								<tr>
									<th>Descrição</th>
									<th class="col-sm-1 text-center">Leitura Automática</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="dados" items="${dadosList}">
									<tr>
										<td>${dados.descricao}</td>
										<td class="col-sm-1 text-center">
										<c:choose>
												<c:when test="${dados.leitura == 1}">
													<p class="label label-success">Ativo</p>
												</c:when>
												<c:when test="${dados.leitura == 0}">
													<p class="label label-danger">Inativo</p>
												</c:when>
										</c:choose>
										</td>
									</tr>
								</c:forEach>
							</tbody>
						</table>

						<hr>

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
