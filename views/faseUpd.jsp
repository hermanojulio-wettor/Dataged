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
							<i class="fa fa-fw fa-inbox"></i> Prazo <small>Atualizar</small>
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

						<form class="form-horizontal" method="post" id="form-fase"
							action="sistema?page=fase">
							<input type="hidden" name="action" value="atualizar">
							<input type="hidden" name="registro" value="${dados.codFase}">

							<p class="breadcrumb-ged">Dados do prazo</p>
							
							<div class="form-group">
								<label class="col-sm-3 control-label">STATUS:</label>
								<div class="col-sm-9">
									<div class="onoffswitch">
										<c:choose>
											<c:when test="${dados.status eq 0}">
												<input type="checkbox" name="status" CHECKED
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
											<c:when test="${dados.status eq 1}">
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
										class="form-control input-sm"
										value="${dados.descricao}">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Quantidade de dias para vencimento:</label>
								<div class="col-sm-1">
									<input type="text" name="qtdeDiasVenc"
										class="form-control input-sm"
										value="${dados.qtdeDiasVenc}">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Quantidade de dias para aviso:</label>
								<div class="col-sm-1">
									<input type="text" name="qtdeDiasAviso"
										class="form-control input-sm"
										value="${dados.qtdeDiasAviso}">
								</div>
							</div>

							<br>

							<p class="breadcrumb-ged">Observação para do prazo</p>
							<textarea name="texto">${dados.obs}</textarea>
							<br>

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-primary btn-sm" type="submit">Atualizar</button>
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

	<%@ include file="//includes/scriptText.jsp"%>

</body>

</html>
