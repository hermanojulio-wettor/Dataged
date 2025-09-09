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
								<p class="alerta-mensagem">
									 ${mensagem}
								</p>
							</div>
						</c:if>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							action="sistema?page=consulta">
							<input type="hidden" name="action" value="consultExpurgo">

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
								<label class="col-sm-2 control-label">Por período:</label>
								<div class="col-sm-2">
									<input type="text" id="datepicker1"
										class="form-control input-sm" name="dataIni"
										placeholder="Início DD/MM/AAAA">
								</div>
								<div class="col-sm-2">
									<input type="text" id="datepicker2"
										class="form-control input-sm" name="dataFim"
										placeholder="Fim DD/MM/AAAA">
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

						<p class="breadcrumb-ged">
							Listagem <span class="pull-right">Total de registros:
								${contador}</span>
						</p>

						<c:choose>
							<c:when test="${empty arquivoList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
									Nenhum resultado encontrado para a pesquisa realizada!
								</div>
							</c:when>
							<c:otherwise>


								<table class="table table-striped table-hover">
									<thead>
										<tr>
											<th>Processo</th>
											<th>Data processo</th>
											<th>Arquivo</th>
											<th>Tipo</th>
											<th>Data arquivo</th>
											<th class="col-sm-1 text-center">Páginas</th>
											<th class="col-sm-1 text-center">Ação</th>
										</tr>
									</thead>
									<tbody>

										<c:forEach var="dados" items="${arquivoList}">

											<tr>
												<td><a href="sistema?page=processo&action=visualizar&registro=${dados.numPro}&tramitacao=true&numPro=${dados.numPro}&processo=${dados.processo}&assunto=${dados.codAss}&flag=1">${dados.processo}</a></td>
												<td><fmt:formatDate value="${dados.dataProcesso}"
														type="date" pattern="dd/MM/yyyy HH:mm" /></td>
												<td>${dados.fileName}</td>
												<td>${dados.codTipoDesc}</td>
												<td><fmt:formatDate value="${dados.dataCadastro}"
														type="date" pattern="dd/MM/yyyy HH:mm" /></td>
												<td class="col-sm-1 text-center">${dados.paginas}</td>
												<td class="col-sm-1 text-center">--</td>
											</tr>

										</c:forEach>

									</tbody>
								</table>


								<div class="text-center">

									<b>${vlIni} - ${vlFim} de ${contador} &nbsp&nbsp|&nbsp&nbsp</b>

									<c:if test="${currentPage != 1}">
										<a
											href="sistema?page=consulta&action=${action}&paramPagination=true&pagina=${currentPage - 1}"
											class="btn btn-sm btn-default">Anterior</a>

									</c:if>
									<c:if test="${currentPage lt numberOfPages}">
										<a
											href="sistema?page=consulta&action=${action}&paramPagination=true&pagina=${currentPage + 1}"
											class="btn btn-sm btn-default">Próxima</a>
									</c:if>
								</div>

							</c:otherwise>
						</c:choose>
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
