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
							<i class="fa fa-fw fa-inbox"></i> Guarda <small>listagem
								dos espaços</small>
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

						<table>
							<tr>

								<td>
									<form class="form-horizontal" id="form-guarda" method="post"
										action="sistema?page=guarda">
										<input type="hidden" name="action" value="listarGalpao">
										<button class="btn btn-default" type="submit">
											&nbsp; <i class="fa fa-search"></i>&nbsp; Galpão
										</button>
									</form>
								</td>

								<td>
									<form class="form-horizontal" id="form-guarda" method="post"
										action="sistema?page=guarda">
										<input type="hidden" name="action" value="listarRua">
										<button class="btn btn-default" type="submit">
											&nbsp; <i class="fa fa-search"></i>&nbsp; Rua
										</button>
									</form>
								</td>

								<td>
									<form class="form-horizontal" id="form-guarda" method="post"
										action="sistema?page=guarda">
										<input type="hidden" name="action" value="listarBloco">
										<button class="btn btn-default" type="submit">
											&nbsp; <i class="fa fa-search"></i>&nbsp; Bloco
										</button>
									</form>
								</td>

								<td>
									<form class="form-horizontal" id="form-guarda" method="post"
										action="sistema?page=guarda">
										<input type="hidden" name="action" value="listarAndar">
										<button class="btn btn-default" type="submit">
											&nbsp; <i class="fa fa-search"></i>&nbsp; Andar
										</button>
									</form>
								</td>

								<td>
									<form class="form-horizontal" id="form-guarda" method="post"
										action="sistema?page=guarda">
										<input type="hidden" name="action" value="listarPalete">
										<button class="btn btn-default" type="submit">
											&nbsp; <i class="fa fa-search"></i>&nbsp; Pilha/Palete
										</button>
									</form>
								</td>

								<td>
									<form class="form-horizontal" id="form-guarda" method="post"
										action="sistema?page=guarda">
										<input type="hidden" name="action" value="listarCaixa">
										<button class="btn btn-default" type="submit">
											&nbsp; <i class="fa fa-search"></i>&nbsp; Caixa
										</button>
									</form>
								</td>
							</tr>
						</table>
						<br />
						<p class="breadcrumb-ged">
							Listagem dos espaços - <b>${tipoGuarda}</b><span
								class="pull-right">Total de registros: ${contador}</span>
						</p>
						<form class="form-horizontal" method="post"
							action="sistema?page=guarda">
							<input type="hidden" name="action" value="consultar${tipoGuarda}">

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta"
											placeholder="Código / Descrição"> <span
											class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>

								<%-- <div class="col-sm-4 pull-right text-right">
									<a href="sistema?page=guarda&action=listar${tipoGuarda}"><button
											class="btn btn-default" type="button">Listar todos</button> </a>
								</div> --%>
							</div>
						</form>
						<c:choose>
							<c:when test="${empty guardaList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
									Nenhum resultado encontrado para a pesquisa realizada!
								</div>
							</c:when>
							<c:otherwise>
								<table class="table table-striped table-hover">
									<thead>
										<tr>
											<th>Código</th>
											<th>Descrição</th>
											<th>Quantidade</th>
											<th class="col-sm-1 text-center">Status</th>
											<th class="col-sm-2 text-center">Data cadastro</th>
											<th class="col-sm-1 text-center">Ação</th>
										</tr>
									</thead>

									<tbody>

										<c:forEach var="dados" items="${guardaList}">
											<tr>
												<td>${dados.codigo}</td>
												<td>${dados.descricao}</td>
												<td>${dados.quantidade}</td>

												<td class="col-sm-1 text-center"><c:choose>
														<c:when test="${dados.status == 0}">
															<span class="label label-danger">Inativo</span>
														</c:when>
														<c:when test="${dados.status == 1}">
															<span class="label label-success">Ativo</span>
														</c:when>
													</c:choose></td>

												<td class="col-sm-2 text-center"><fmt:formatDate
														value="${dados.dataCadastro}" type="date"
														pattern="dd/MM/yyyy HH:mm" /></td>
												<td class="col-sm-1 text-center">

													<div class="btn-group">
														<button type="button"
															class="btn btn-default btn-xs dropdown-toggle"
															data-toggle="dropdown">
															&nbsp<i class="fa fa-bars"></i>&nbsp
														</button>
														<ul class="dropdown-menu">
															<li>
																<button
																	class="btn btn-default btn-sm btn-block btn-menu"
																	data-placement="top" data-hover="tooltip"
																	title="Visualizar" data-toggle="modal"
																	data-target="#modal-visualizar-${dados.codigo}">
																	<i class="fa fa-eye"></i> Visualizar
																</button>
															</li>
															<li>
																<form action="sistema?page=guarda" method="post">
																	<input type="hidden" name="action"
																		value="editar${tipoGuarda}"> <input
																		type="hidden" name="registro" value="${dados.id}">
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip" title="Editar">
																		<i class="fa fa-pencil-square-o"></i> Editar
																	</button>
																</form>
															</li>
															<li>
																<form action="sistema?page=upload" method="post">

																	<input type="hidden" name="action" value="guardaImg">
																	<input type="hidden" name="registro"
																				value="${dados.id}">
																	<input type="hidden" name="codigoGuarda"
																		value="${dados.codigo}"> <input type="hidden"
																		name="origem" value="guarda${tipoGuarda}"> <input
																		type="hidden" name="descricao"
																		value="${dados.descricao}">

																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip" title="Inseri ou mudar Imagem">
																		<i class="fa fa-file-image-o"></i> Imagem
																	</button>
																</form>
															</li>
														</ul>
													</div>

												</td>
											</tr>

											<!-- Modal -->
											<div class="modal fade" id="modal-visualizar-${dados.codigo}"
												tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
												<div class="modal-dialog" role="document">
													<div class="modal-content">
														<div class="modal-header">
															<button type="button" class="close" data-dismiss="modal"
																aria-label="Close">
																<span aria-hidden="true">&times;</span>
															</button>
															<h4 class="modal-title" id="myModalLabel">Visualizar</h4>
														</div>
														<div class="modal-body">
															<p class="breadcrumb-ged">${tipoGuarda}- Informações</p>



															<label class="col-xs-3 text-right">Código:</label>
															<p class="col-xs-9">${dados.codigo}&nbsp</p>

															<label class="col-xs-3 text-right">Descrição:</label>
															<p class="col-xs-9">${dados.descricao}&nbsp</p>

															<label class="col-xs-3 text-right">Quantidade:</label>
															<p class="col-xs-9">${dados.quantidade}&nbsp</p>

															<label class="col-xs-3 text-right">Data de
																cadastro:</label>
															<p class="col-xs-9">
																<fmt:formatDate value="${dados.dataCadastro}"
																	type="date" pattern="MM/dd/yyyy HH:mm" />
															</p>

															<label class="col-xs-3 text-right">Status:</label>
															<c:choose>
																<c:when test="${dados.status == 1}">
																	<p class="col-xs-3 label label-success">Ativo</p>
																</c:when>
																<c:when test="${dados.status == 0}">
																	<p class="col-xs-3 label label-danger">Inativo</p>
																</c:when>
															</c:choose>

															<hr class="col-xs-11">
															<label class="col-xs-3 text-right">Imagem:</label>
															<div class="col-xs-9 text-left">
																<c:choose>
																	<c:when
																		
																		test="${dados.imagem != '' && dados.imagem != null}">

																		<a target="_blank"
																			href="${caminho}${dados.imagem}">
																			<button class="btn btn-default btn-sm">
																				<i class="fa fa-eye"></i> Visualizar
																			</button>
																		</a>
																		
																		
																	</c:when>
																	<c:otherwise>
																		<p>Não cadastrada ainda</p>
																	</c:otherwise>
																</c:choose>
															</div>
															<hr class="col-xs-11">
															<br>




														</div>
														<div class="modal-footer" style="clear: both;">
															<button type="button" class="btn btn-default btn-sm"
																data-dismiss="modal">Fechar</button>
														</div>
													</div>
												</div>
											</div>

										</c:forEach>

									</tbody>
								</table>
							</c:otherwise>
						</c:choose>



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
