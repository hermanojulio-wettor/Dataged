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
							<i class="fa fa-fw fa-inbox"></i> Arquivo <small>Consulte
								o arquivo!</small>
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


							<input type="hidden" name="page" value="upload"> <input
								type="hidden" name="action" value="listArquivosLocalizados">



							<p class="breadcrumb-ged">Consultar por Processo, Cliente
								Guarda ou Caixa Física</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Guarda: </label>
								<div class="col-sm-5">
									<input type="text" class="form-control" name="guardaEspaco"
										placeholder="Consultar guarda..." autofocus>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Caixa Física:</label>
								<div class="col-sm-3">
									<input type="number" name="caixaFisica" class="form-control input-sm" placeholder="Caixa Física">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Processo: </label>
								<div class="col-sm-5">
									<input type="text" class="form-control" name="processo"
										placeholder="Consultar processo...">
								</div>
							</div>
							
							<div class="form-group">
										<label class="col-sm-2 control-label">Usuário:</label>
										<div class="col-sm-5">
											<select class="form-control input-sm" name="usuario">
												<option value="">--</option>
												<c:forEach var="list" items="${usuList}">
													<option value="${list.email}">${list.usuario}</option>
												</c:forEach>
											</select>
										</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Data Abertura:</label>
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
								<label class="col-sm-2 control-label">Data de Cadastro:</label>
								<div class="col-sm-2">
									<input type="text" id="datepicker3"
										class="form-control input-sm" name="dataIniCad"
										placeholder="Início DD/MM/AAAA">
								</div>
								<div class="col-sm-2">
									<input type="text" id="datepicker4"
										class="form-control input-sm" name="dataFimCad"
										placeholder="Fim DD/MM/AAAA">
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">Cliente: </label>
								<div class="col-sm-5">
									<input type="text" class="form-control" name="cliente"
										placeholder="Consultar Cliente...">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Status Guarda:</label>
								<div class="col-sm-2">
									<select class="form-control input-sm" name="statusGuarda"
										id="prioridade">
										<option value="99">--Selecione--</option>
										<option value="0">Armazenado</option>
										<option value="1">Em cliente</option>
										<option value="9">Descartado</option>
									</select>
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
											<th>Usuário</th>
											<th class="col-sm-3">Cliente</th>
											<th>Tipo</th>
											<th class="col-sm-1 text-center">StatusPro</th>
											<th class="col-sm-1 text-center">StatusGuarda</th>											
											<th class="col-sm-1 text-center">Data Início</th>
											<th class="col-sm-1 text-center">Ação</th>
										</tr>
									</thead>
									<tbody>

										<c:forEach var="dados" items="${upList}">

											<tr>
												<td>${dados.processo}</td>
												<td>${dados.local}</td>
												<td>${dados.usuario}</td>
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
															<span class="label label-danger">Arquivo
																Permanente</span>
														</c:when>
													</c:choose></td>
													
												<td class="col-sm-1 text-center"><c:choose>
														<c:when test="${dados.statusGuarda == 0}">
															<span class="label label-success">Armazenado</span>
														</c:when>
														<c:when test="${dados.statusGuarda == 1}">
															<span class="label label-success">Em cliente</span>
														</c:when>
														<c:when test="${dados.statusGuarda == 9}">
															<span class="label label-default">Descartado</span>
														</c:when>														
													</c:choose></td>	

												<td class="col-sm-1 text-center">${dados.dataText}</td>

												<td class="col-sm-1 text-center">

													<div class="btn-group">
														<button type="button"
															class="btn btn-default btn-xs dropdown-toggle"
															data-toggle="dropdown">
															&nbsp<i class="fa fa-bars"></i>&nbsp
														</button>
														<ul class="dropdown-menu">
															<li>
																<form action="sistema?page=processo" method="post">
																	<input type="hidden" name="action" value="visualizar">
																	<input type="hidden" name="registro"
																		value="${dados.numPro}">
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip"
																		title="Visualizar e Movimentar esse processo: ${dados.processo}">
																		<i class="fa fa-eye"></i> Visualizar/Movimentar
																	</button>
																</form>
															</li>

															<c:choose>
																<c:when
																	test="${usuarioSessao.descNivel == 'ADMINISTRADOR' or usuarioSessao.descNivel == 'USUÁRIO CADASTRO'}">
																	<li>
																		<form action="sistema?page=processo" method="post">
																			<input type="hidden" name="action" value="editar">
																			<input type="hidden" name="registro"
																				value="${dados.numPro}">
																			<button
																				class="btn btn-default btn-sm btn-block btn-menu"
																				type="submit" data-placement="top"
																				data-hover="tooltip" title="Editar">
																				<i class="fa fa-pencil-square-o"></i> Editar
																			</button>
																		</form>
																	</li>
																</c:when>
															</c:choose>

														</ul>
													</div>

												</td>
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
