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
							<i class="fa fa-fw fa-inbox"></i> Movimentar <small>processo</small>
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

					<c:if test="${not empty erro}">
						<div class="col-lg-12">
							<div class="alert alert-danger alert-dismissable" id="newCall">
								<button type="button" class="close" data-dismiss="alert"
									aria-hidden="true">×</button>
								<i class="fa fa-times"></i> ${erro}
							</div>
						</div>
					</c:if>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							action="sistema?page=tramita">
							<input type="hidden" name="action" value="movimentarHome">
							<input type="hidden" name="registro" value="${idProcesso}">
							<input type="hidden" name="processo" value="${processo}">
							<input type="hidden" name="assunto" value="${assunto}">
							<input type="hidden" name="representante"
								value="${representante}"> <br>
							<p class="breadcrumb-ged">Dados do Processo</p>

							<div class="form-horizontal">
								<div class="form-group">
									<label class="col-sm-3 text-right">Processo: </label>
									<div class="col-sm-5">${processo}&nbsp</div>
								</div>
								<div class="form-group">
									<label class="col-sm-3 text-right">Representante: </label>
									<div class="col-sm-5">${representante}&nbsp</div>
								</div>

								<p class="breadcrumb-ged">Situação / Observação / Editor de
									Texto</p>
								<br>
								<div class="form-group">
									<label class="col-sm-2 control-label">Modelos prontos:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="modelos"
											id="modelos">
											<option value="">--</option>
											<c:forEach var="modelos" items="${listModelo}">
												<option value="${modelos.id}">${modelos.descricao}</option>
											</c:forEach>
										</select>
									</div>
									<div class="col-sm-4">
										<a class="btn btn-default btn-sm" id="selectModelo" data-value="${idProcesso}"> <span
											class="glyphicon glyphicon-copy"></span> Selecionar
										</a>
									</div>
								</div>
								<br>
								<div id="loadModelo">
									<textarea name="texto"><body>${texto}</body></textarea>
								</div>
								<br>

								<p class="breadcrumb-ged">Responsável pelo movimento</p>
								<div class="form-group">
									<label class="col-sm-3 text-right">Responsável: </label>
									<div class="col-sm-5">
										<b>${usuarioSessao.usuario}&nbsp</b>
									</div>
								</div>
								<hr>
								<button class="btn btn-primary">
									<i class="fa fa-inbox "></i> Salvar movimentação
								</button>
							</div>
						</form>


					</div>
					<div class="clearfix"></div>
					<br>
					<br>
					<br>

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
