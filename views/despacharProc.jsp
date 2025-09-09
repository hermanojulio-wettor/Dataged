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
							<i class="fa fa-fw fa-send"></i> Despachar <small>processo: <b>${processo}</b>
								&nbsp|&nbsp Usuário: <b>${usuario}</b></small>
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

						<form class="form-horizontal" method="post" action="sistema?page=workflow"
							id="form-despacharProc">
							<input type="hidden" name="action" value="salvarDespacho"> <input type="hidden"
								name="numPro" value="${numPro}"> <input type="hidden" name="processo"
								value="${processo}"> <input type="hidden" name="assunto" value="${assunto}">
							<input type="hidden" name="idTrami" value="${idTrami}"> <input type="hidden"
								name="sequencial" value="${sequencial}">

							<p class="breadcrumb-ged">Dados do processo</p>
							<div class="form-horizontal">
								<div class="form-group">
									<label class="col-sm-3 control-label">Processo:</label>
									<label class="col-sm-5">${processo}</label>
								</div>
								<div class="form-group">
									<label class="col-sm-3 control-label">Assunto:</label>
									<label class="col-sm-5">${assunto}</label>
								</div>
								<div class="form-group">
									<label class="col-sm-3 control-label">Requerente:</label>
									<label class="col-sm-5">${requerente}</label>
								</div>
							
							</div>
							
							
							
							<p class="breadcrumb-ged">Dados para despacho</p>

							<div class="form-horizontal">

								<div class="form-group">
									<label class="col-sm-3 control-label">Local Destino:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="locDes">
											<option value="">--</option>
											<c:forEach var="slList" items="${setorLocalList}">
												<option value="${slList.idSL}">${slList.descricao}</option>
											</c:forEach>
										</select>
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-3 control-label">Prioridade:</label>
									<div class="col-sm-2">
										<select class="form-control input-sm" name="prioridade" id="prioridade">
											<c:choose>
												<c:when test="${prioridade eq 0}">
													<option value="0">NÃO</option>
												</c:when>
												<c:when test="${prioridade eq 1}">
													<option value="1">SIM</option>
												</c:when>
											</c:choose>

											<option value="0">--</option>
											<option value="0">NÃO</option>
											<option value="1">SIM</option>
										</select>
									</div>
								</div>

								<hr>
								<div class="form-group">
									<label class="col-sm-2 control-label">Modelos prontos:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm" name="modelos" id="modelos">
											<option value="">--</option>
											<c:forEach var="modelos" items="${listModelo}">
												<option value="${modelos.id}">${modelos.descricao}</option>
											</c:forEach>
										</select>
									</div>
									<div class="col-sm-4">
										<a class="btn btn-default btn-sm" id="selectModelo"> <span
											class="glyphicon glyphicon-copy"></span> Selecionar
										</a>
									</div>
								</div>
								<br>
								<div id="loadModelo">
									<textarea name="texto"><body>${texto}</body></textarea>
								</div>
								<br>

								<hr>
								<button class="btn btn-primary" type="submit">
									<i class="fa fa-send"></i> &nbsp Despachar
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

	<%@ include file="//includes/scriptText.jsp"%>


</body>

</html>
