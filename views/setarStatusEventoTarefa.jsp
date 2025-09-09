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
							<i class="fa fa-fw fa-save"></i> ${title}</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->
				<form class="form-horizontal" method="post"
					action="sistema?page=eventoTarefa">
					
					<input type="hidden" name="action" value="atualizarStatusTarefa">
					<input type="hidden" name="registro" value="${idValue}"> 
					<input type="hidden" name="status" value="${statusValue}">
					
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

						<div class="col-sm-12 form-horinzontal">

							<p class="breadcrumb-ged">Informações da tarefa</p>

							<div class="form-group">
								<label class="col-sm-2 text-right">Evento: </label>
								<div class="col-sm-10">
									<b>${evento}&nbsp</b>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 text-right">Título: </label>
								<div class="col-sm-10">
									<b>${titulo}&nbsp</b>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 text-right">Usuário:</label>
								<div class="col-sm-10">
									<b>${usuario}&nbsp</b>
								</div>
							</div>

							
						</div>
					</div>

					<hr>

					<h4 class="col-sm-12">
						${msg}
					</h4>
					
					<div class="col-sm-12">
						<button class="btn btn-primary btn-sm">${textoBotao}</button>
					</div>
				</form>

			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->


</body>

</html>
