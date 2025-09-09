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
							<i class="fa fa-fw fa-inbox"></i> Processo <small>Consulte
								e selecione o processo!</small>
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


						<form class="form-horizontal" method="post" action="sistema">

							<c:choose>
								<c:when test="${action == 'upload'}">
									<input type="hidden" name="page" value="upload">
									<input type="hidden" name="action"
										value="listarProcessoCliente">
								</c:when>
								<c:when test="${action == 'movimentar'}">
									<input type="hidden" name="page" value="processo">
									<input type="hidden" name="action" value="movimentar">
								</c:when>
							</c:choose>

							<p class="breadcrumb-ged">Consultar por Processo ou
								Cliente</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Processo: </label>
								<div class="col-sm-5">
									<input type="text" class="form-control" name="processo"
										placeholder="Consultar processo...">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Cliente: </label>
								<div class="col-sm-5">
									<input type="text" class="form-control" name="cliente"
										placeholder="Consultar cliente...">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label"></label>
								<div class="col-sm-4">
									<button class="btn btn-default" type="submit">Pesquisar
									</button>
								</div>
							</div>
						</form>

						<p class="breadcrumb-ged">
							Listagem <span class="pull-right">Total de registros:
								${contador}</span>
						</p>

						<c:choose>
							<c:when test="${empty upList}">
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
											<th>Local</th>
											<th class="col-sm-3">Cliente</th>
											<th>Assunto</th>
											<th class="col-sm-1 text-center">StatusPro</th>
											<th class="col-sm-1 text-center">Data Início</th>
											<th class="col-sm-1 text-center">UP</th>
										</tr>
									</thead>
									<tbody>

										<c:forEach var="dados" items="${upList}">

											<tr>
												<td><a href="sistema?page=processo&action=visualizar&registro=${dados.numPro}&tramitacao=true&numPro=${dados.numPro}&processo=${dados.processo}&assunto=${dados.codAss}&flag=1">${dados.processo}</a></td>
												<td>${dados.local}</td>
												<td>${dados.representante}</td>
												<td>${dados.assunto}</td>

												<td class="col-sm-1 text-center"><c:choose>
														<c:when test="${dados.situacao == 0}">
															<span class="label label-success">Aberto</span>
														</c:when>
														<c:when test="${dados.situacao == 1}">
															<span class="label label-success">Andamento</span>
														</c:when>
														<c:when test="${dados.situacao == 2}">
															<span class="label label-default">Arquivado</span>
														</c:when>
														<c:when test="${dados.situacao == 9}">
															<span class="label label-danger">Arquivo morto</span>
														</c:when>
													</c:choose></td>

												<td class="col-sm-1 text-center">${dados.dataText}</td>

												<td class="col-sm-1 text-center"><c:choose>
														<c:when test="${action == 'upload'}">
															<form class="form-horizontal" method="post"
																action="sistema?page=upload">
																<input type="hidden" name="action"
																	value="processoUpload"> <input type="hidden"
																	name="numPro" value="${dados.numPro}"> <input
																	type="hidden" name="processo" value="${dados.processo}">
																<input type="hidden" name="representante"
																	value="${dados.representante}">
																<button class="btn btn-default btn-xs"
																	data-placement="top" data-hover="tooltip"
																	title="Upload no Processo: ${dados.processo}">
																	<i class="fa fa-inbox"></i>&nbsp Upload
																</button>
															</form>

														</c:when>

														<c:when test="${action =='movimentar'}">
															<form class="form-horizontal" method="post"
																action="sistema?page=processo">
																<input type="hidden" name="action" value="movimentarCad">
																<input type="hidden" name="numPro"
																	value="${dados.numPro}"> <input type="hidden"
																	name="processo" value="${dados.processo}"> <input type="hidden"
																	name="assunto" value="${dados.codAss}"><input
																	type="hidden" name="representante"
																	value="${dados.representante}">
																<button class="btn btn-default btn-xs"
																	data-placement="top" data-hover="tooltip"
																	title="Movimentar processo: ${dados.processo}">
																	<i class="fa fa-inbox"></i>&nbsp Movimentar
																</button>
															</form>
														</c:when>
													</c:choose></td>
											</tr>

										</c:forEach>

									</tbody>
								</table>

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
