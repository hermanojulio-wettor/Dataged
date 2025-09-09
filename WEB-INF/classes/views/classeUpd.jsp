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
							<i class="fa fa-fw fa-inbox"></i> Classe Financeira <small>Atualização</small>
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
							<input type="hidden" name="action" value="atualizar">
							<input type="hidden" name="id" value="${model.id}">

							<p class="breadcrumb-ged">Dados da Classe Financeira</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Descrição:</label>
								<div class="col-sm-5">
									<input type="text" name="descricao" style='text-transform: uppercase'
										class="form-control input-sm" value="${model.descricao}">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Leitura Automática:</label>
								<div class="col-sm-5">
									<div class="onoffswitch">
										<c:choose>
											<c:when test="${model.leitura eq 1}">
												<input type="checkbox" name="status" CHECKED
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
											<c:when test="${model.leitura eq 0}">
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

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Atualizar Classe</button>
								</div>
							</div>

						</form>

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
