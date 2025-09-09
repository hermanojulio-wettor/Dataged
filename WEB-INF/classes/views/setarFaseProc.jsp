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
							<i class="fa fa-fw fa-bullhorn"></i> Prazo <small>para o
								processo: ${processo}</small>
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
							action="sistema?page=fase" id="form-fase">
							<input type="hidden" name="action" value="salvarFase"> <input
								type="hidden" name="numPro" value="${numPro}"> <input
								type="hidden" name="processo" value="${processo}">
							<p class="breadcrumb-ged">Dados</p>

							<div class="form-horizontal">
								<div class="form-group">
									<label class="col-sm-2 text-right">Processo: </label>
									<div class="col-sm-5">${processo}&nbsp</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 text-right">Responsável: </label>
									<div class="col-sm-5">${usuario}&nbsp</div>
								</div>

								<div class="form-group">
									<label class="col-sm-2 control-label">Prazos:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="fase">
											<c:if test="${not empty codigoFase}">
												<option value="${codigoFase}">${descricaoFase}</option>
											</c:if>
											<option value="0">--</option>
											<c:forEach var="fases" items="${faseList}">
												<option value="${fases.codFase}">${fases.descricao}</option>
											</c:forEach>
										</select>
									</div>
								</div>
								<hr>
								<button class="btn btn-primary" type="submit">
									<i class="fa fa-bullhorn"></i> &nbsp Setar Prazo
								</button>
							</div>
						</form>


					</div>
					<div class="clearfix"></div>
					<br> <br> <br>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->


</body>

</html>
