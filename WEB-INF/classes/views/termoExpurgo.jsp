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
							<i class="fa fa-fw fa-recycle"></i> Expurgo <small>Consulta
								de expurgo</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">${mensagem}</p>
						</div>
					</c:if>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							action="sistema?page=consulta">
							<input type="hidden" name="action" value="consultaTermoExpurgo">

							<p class="breadcrumb-ged">Dados para consulta</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Por tipo:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="tipo" id="listTipo">
										<option value="">--</option>
										<c:forEach var="dados" items="${listTipo}">
											<option value="${dados.idTipo}">${dados.descricaoTipo}</option>
										</c:forEach>
									</select>
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">Por setor:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="setor">
										<option value="">--</option>
										<c:forEach var="slList" items="${setorLocalList}">
											<option value="${slList.idSL}">${slList.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label"></label>
								<div class="col-sm-4">
									<button class="btn btn-primary" type="submit">Pesquisar
									</button>
								</div>
							</div>



						</form>

						<p class="breadcrumb-ged">Listagem</p>

						<br>
						<div class="col-sm-12">
							<button class="btn btn-primary pull-left"
								onclick="printdiv('content');">
								<i class="fa fa-fw fa-print"></i> Imprimir
							</button>

							<script type="text/javascript">
								function printdiv(printpage) {
									var headstr = "<html><head><title></title></head><body>";
									var footstr = "</body>";
									var newstr = document.all.item(printpage).innerHTML;
									var oldstr = document.body.innerHTML;
									document.body.innerHTML = headstr + newstr
											+ footstr;
									window.print();
									document.body.innerHTML = oldstr;
									return false;
								}
							</script>
						</div>

						<br> <br> <br>


						<div class="col-sm-12" id="content">
							<div style="border: 1px dashed #ccc; padding: 15px 15px;">


								<c:choose>
									<c:when test="${empty arquivoList}">
										<div class="text-center">
											<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
											Nenhum resultado encontrado para a pesquisa realizada!
										</div>
									</c:when>
									<c:otherwise>

										<h3>TERMO DE DESCARTE DE DOCUMENTO</h3>
										<h4>LISTAGEM DE ELIMINAÇÃO DE DOCUMENTOS ADMINISTRATIVOS</h4>
										<p>
											Nº DO TERMO: <b>${numeroTermo}</b>
										</p>
										<p>
											ORGÃO: <b>${empresa}</b>
										</p>
										<p>
											LOCAL: <b>${local}</b>
										</p>

										<hr>
										<table class="table table-striped table-hover">
											<thead>
												<tr>
													<th>Tipo</th>
													<th>QTD Dias</th>
													<th>Data limite</th>
													<th>Processo</th>
													<th>Endereço</th>
												</tr>
											</thead>
											<tbody>
												<c:forEach var="dados" items="${arquivoList}">
													<tr>
														<td>${dados.codTipoDesc}</td>
														<td>${dados.expurgo}</td>
														<td><fmt:formatDate value="${dados.dataLimite}"
																type="date" pattern="dd/MM/yyyy HH:mm" /></td>
														<td>${dados.processo}</td>
														<td>${dados.enderecoGuarda}</td>
													</tr>
												</c:forEach>
											</tbody>
										</table>
									</c:otherwise>
								</c:choose>
							</div>
							<br>

						</div>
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
