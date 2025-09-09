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
							<i class="fa fa-fw fa-inbox"></i> Usuário <small>Atualização Local/Setor</small>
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

						<form class="form-horizontal" method="post" id="form-usuario"
							action="sistema?page=usuario">
							<input type="hidden" name="action" value="atualizarOutrosLocais"> <input
								type="hidden" name="registro" value="${dados.idUsuario}">
								<input type="hidden" name="grupo" value="${dados.orgaoEmpresa}">

							<p class="breadcrumb-ged">Dados cadastrais</p>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Usuário:</label>
								<div class="col-sm-5">
									<input type="text" name="usuario" class="form-control input-sm"
										value="${dados.usuario}" disabled="disabled">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" name="email" class="form-control input-sm"
										value="${dados.email}" disabled="disabled">
								</div>
							</div>
							
							<p class="breadcrumb-ged">Mudança de Setor/Local</p>
															
										<div class="form-group">
											<label class="col-sm-2 control-label">Unidade/Local:</label>
											<div class="col-sm-4">
												<select class="form-control input-sm" name="outrosLocais" id="outrosLocais">												
													<c:forEach var="lcl" items="${local}">
													
														<c:choose>	
												
															<c:when test='${fn:contains(lclPermitidos.locaisPermitidos,lcl.local)}'>
															  	<option value="${lcl.local}">${lcl.descLocal}</option>
															</c:when>														
												
														</c:choose>
													
														
													</c:forEach>
													<option value="${dados.local}">${dados.descLocal}</option>
												</select>
											</div>
										</div>				

							<hr>
							<div class="form-group">
								<div class="col-sm-2"></div>
								<div class="col-sm-10">
									<button class="btn btn-success" type="submit">Atualizar</button>
								</div>
							</div>

							<br>

						</form>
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
