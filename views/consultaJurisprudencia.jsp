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
			<div class="row">
				<div class="col-lg-12">
					<h3 class="page-header">
						<i class="fa fa-fw fa-search"></i> Consultas jurisprudência
					</h3>
				</div>
			</div>

			<div class="row">
				<c:if test="${not empty mensagem}">
					<div class="alerta animated bounceInRight">
						<p class="alerta-fechar text-right">×</p>
						<p class="alerta-mensagem">
							<i class="fa fa-fw fa-check" style="color: #00FF00;"></i>&nbsp&nbsp
							${mensagem}
						</p>
					</div>
				</c:if>

				<div class="col-md-12">


					<p class="breadcrumb-ged">Consulta completa de jurisprudências</p>
					<br>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							action="sistema?page=consulta">
							<input type="hidden" name="action" value="consultarDataged">

							<div class="form-group">
								<label class="col-sm-2 control-label">Conteúdo:</label>
								<div class="col-sm-6">
									<input type="text" name="valor" class="form-control input-sm"
										placeholder="Conteúdo OCR de documento">
								</div>
							</div>

							<hr>
							<div class="form-group">
								<div class="col-sm-10 col-sm-offset-2">
									<button class="btn btn-primary" type="submit">
										&nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
									</button>
								</div>
							</div>

						</form>

					</div>


				</div>
			</div>

			<br> <br>


		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->






</body>

</html>
