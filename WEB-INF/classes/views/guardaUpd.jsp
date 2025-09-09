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
							<i class="fa fa-fw fa-inbox"></i> Guarda <small>Editar</small>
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

						<form class="form-horizontal" method="post"
							id="form-arquivoFisico" action="sistema?page=guarda">
							<input type="hidden" name="action" value="atualizar${tipoGuarda}">
							<input type="hidden" name="registro" value="${dados.id}">

							<p class="breadcrumb-ged">Dados do(a) - ${tipoGuarda}</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Código:</label>
								<div class="col-sm-3">
									<input type="text" name="codigo"
										style='text-transform: uppercase'
										class="form-control input-sm" value="${dados.codigo}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Descrição:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="descricao" class="form-control input-sm"
										value="${dados.descricao}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Quantidade:</label>
								<div class="col-sm-2">
									<input type="text" style='text-transform: uppercase'
										name="quantidade" class="form-control input-sm"
										value="${dados.quantidade}">
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">STATUS:</label>
								<div class="col-sm-10">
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


							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Atualizar
										Guarda</button>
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
