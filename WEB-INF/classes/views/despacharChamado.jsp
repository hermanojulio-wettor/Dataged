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

		<nav class="navbar navbar-static-top"> <img
			src="web-files-new/img/login-default.png" width="200"
			style="margin: 20px 30px 0;" /> </nav>

		<div id="page-wrapper2">
			<div class="row">
				<div class="col-lg-12">
					<div class="page-header">
						<h3>
							<i class="fa fa-fw fa-hdd-o"></i> Não validar chamado <a href='#'
								class="btn btn-default btn-sm pull-right"
								onClick="javascript:history.go(-1)" title='Pop Up'>Voltar
								para home</a>
						</h3>
					</div>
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

				<div class="col-sm-12">

					<form class="form-horizontal" method="post"
						action="peticionamentodataged" id="form-despacharProc">
						<input type="hidden" name="action" value="salvarDespacho">
						<input type="hidden" name="numPro" value="${numPro}"> <input
							type="hidden" name="processo" value="${processo}"> <input
							type="hidden" name="assunto" value="${assunto}"> <input
							type="hidden" name="idTrami" value="${idTrami}"> <input
							type="hidden" name="sequencial" value="${sequencial}"> <input
							type="hidden" name="nome" value="${nome}"> <input
							type="hidden" name="cnpj" value="${cnpj}"> <input
							type="hidden" name="email" value="${email}"> <input
							type="hidden" name="setor" value="${setor}">


						<p class="breadcrumb-ged">Observação</p>

						<div class="form-horizontal">
							<div class="form-group">
								<label class="col-sm-2 text-right">Processo:</label> <label
									class="col-sm-10" style="font-size: 25px; margin-top: -10px;">${processo}</label>
							</div>
							<div class="form-group">
								<label class="col-sm-2 text-right">Assunto:</label> <label
									class="col-sm-10">${assunto}</label>
							</div>
							<div class="form-group">
								<label class="col-sm-2 text-right">Requerente:</label> <label
									class="col-sm-10">${requerente}</label>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">Prioridade:</label>
								<div class="col-sm-2">
									<select class="form-control input-sm" name="prioridade"
										id="prioridade">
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

							<div class="form-group">
								<label class="col-sm-2 control-label">Contexto:</label>
								<div class="col-sm-10">
									<textarea name="texto"></textarea>
								</div>
							</div>

							<hr>
							
							<div class="form-group">
								<div class="col-sm-2">&nbsp;</div>
								<div class="col-sm-10">
									<button class="btn btn-success btn-lg" type="submit">
										<i class="fa fa-hdd-o"></i> &nbsp Salvar
									</button>
								</div>
							</div>

						</div>
					</form>


				</div>
				<div class="clearfix"></div>
				<br> <br> <br>

			</div>


			<%@ include file="//includes/scriptText.jsp"%>
		</div>
	</div>

</body>

</html>
