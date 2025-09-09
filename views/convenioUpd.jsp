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
							<i class="fa fa-fw fa-inbox"></i> Convênio <small>Atualização</small>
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

						<form class="form-horizontal" method="post" id="form-assunto"
							action="sistema?page=convenio">
							<input type="hidden" name="action" value="atualizar"> <input
								type="hidden" name="registro" value="${dados.idConvenio}">

							<p class="breadcrumb-ged">Dados do cadastro</p>

							<div class="form-group">
								<label class="col-sm-3 control-label">STATUS:</label>
								<div class="col-sm-9">
									<div class="onoffswitch">
										<c:choose>
											<c:when test="${dados.status eq 1}">
												<input type="checkbox" name="status" CHECKED
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
											<c:when test="${dados.status eq 0}">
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
								<label class="col-sm-3 control-label">Descrição:</label>
								<div class="col-sm-5">
									<input type="text" name="descricao"
										style='text-transform: uppercase'
										class="form-control input-sm" value="${dados.descConvenio}">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Telefone:</label>
								<div class="col-sm-5">
									<input type="text" name="telefone" style='text-transform: uppercase'
										class="form-control input-sm" value="${dados.telefone}">
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-3 control-label">Lista de categorias:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="categoria">
										<option value="${dados.categoria}">${dados.categoria}</option>
										<option value="">--</option>
										<option value="Saúde">Saúde</option>
										<option value="Educação">Educação</option>
										<option value="Comércio">Comércio</option>
										<option value="Serviços">Serviços</option>
										<option value="Turismo">Turismo</option>
										<option value="Gastronomia">Gastronomia</option>
										<option value="Lazer">Lazer</option>
									</select>
								</div>
							</div>

	


							<hr>
							<div class="form-group">
								<div class="col-sm-5 col-sm-offset-3">
									<button class="btn btn-success btn-sm" type="submit">Atualizar
										Convênio</button>
								</div>
							</div>

						</form>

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
