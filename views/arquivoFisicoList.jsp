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
							<i class="fa fa-fw fa-inbox"></i> Arquivo Físico <small>Listagem</small>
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

						<ol class="breadcrumb">
							<li><a href="sistema?page=arquivoFisico&action=cadastrar">Cadastrar arquivo físico</a></li>
						</ol>

						<form class="form-horizontal" method="post"
							action="sistema?page=arquivoFisico">
							<input type="hidden" name="action" value="consultar">

							<p class="breadcrumb-ged">Consulta simples</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta"
											placeholder="Caixa / Documentos / Ocorrência" autofocus> <span
											class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>

								<div class="col-sm-4 pull-right text-right">
									<a href="sistema?page=arquivoFisico&action=listar"><button
											class="btn btn-default" type="button">Listar todos</button> </a>
								</div>
							</div>
						</form>

						<p class="breadcrumb-ged">Listagem</p>

						<c:choose>
							<c:when test="${empty dadosList}">
								<div class="text-center">
									<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
									Nenhum resultado encontrado para a pesquisa realizada!
								</div>
							</c:when>
							<c:otherwise>



								<table class="table table-striped table-hover">
									<thead>
										<tr>
											<th>Caixa</th>
											<th>Documento</th>
											<th>Rua</th>
											<th>Organizador</th>
											<th>Quantidade</th>
											<th>Pilha/Palete</th>
											<th>Andar</th>
											<th>Bloco</th>
											<th class="col-sm-2 text-center">Data cadastro</th>
											<th class="col-sm-1 text-center">Ação</th>
										</tr>
									</thead>
									<tbody>

										<c:forEach var="dados" items="${dadosList}">
											<tr>
												<td>${dados.caixa}</td>
												<td>${dados.documento}</td>
												<td>${dados.rua}</td>
												<td>${dados.conferenteDesc}</td>
												<td>${dados.quantidade}</td>
												<td>${dados.palete}</td>
												<td>${dados.andar}</td>
												<td>${dados.bloco}</td>

												<td class="col-sm-2 text-center"><fmt:formatDate
														value="${dados.dataDoc}" type="date"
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
																	data-target="#modal-visualizar-${dados.id}">
																	<i class="fa fa-eye"></i> Visualizar
																</button>
															</li>															

															<c:choose>
																<c:when
																	test="${usuarioSessao.descNivel == 'ADMINISTRADOR'}">
																	<li>
																		<form action="sistema?page=arquivoFisico"
																			method="post">
																			<input type="hidden" name="action" value="editar">
																			<input type="hidden" name="registro"
																				value="${dados.id}">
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

																			<input type="hidden" name="action" value="dadosImg">
																			<input type="hidden" name="registro"
																				value="${dados.id}"> <input type="hidden"
																				name="origem" value="arquivoFisico"> <input
																				type="hidden" name="cpfcnpj"
																				value="${dados.cpfConferente}"> <input
																				type="hidden" name="descricao"
																				value="${dados.conferenteDesc}">

																			<button
																				class="btn btn-default btn-sm btn-block btn-menu"
																				type="submit" data-placement="top"
																				data-hover="tooltip" title="Inseri ou mudar Imagem">
																				<i class="fa fa-file-image-o"></i> Imagem
																			</button>
																		</form>
																	</li>
																</c:when>
															</c:choose>

														</ul>
													</div>

												</td>
											</tr>

											<!-- Modal -->
											<div class="modal fade" id="modal-visualizar-${dados.id}"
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
															<p class="breadcrumb-ged">Informações cadastradas</p>

															<label class="col-xs-3 text-right">Caixa:</label>
															<p class="col-xs-9">${dados.caixa}&nbsp</p>

															<label class="col-xs-3 text-right">Documento:</label>
															<p class="col-xs-9">${dados.documento}&nbsp</p>

															<label class="col-xs-3 text-right">Rua:</label>
															<p class="col-xs-9">${dados.rua}&nbsp</p>

															<label class="col-xs-3 text-right">Organizador:</label>
															<p class="col-xs-9">${dados.conferenteDesc}&nbsp</p>

															<label class="col-xs-3 text-right">Data:</label>
															<p class="col-xs-9">${dados.dataTextOrg}&nbsp</p>															
															

															<label class="col-xs-3 text-right">Quantidade:</label>
															<p class="col-xs-9">${dados.quantidade}&nbsp</p>

															<label class="col-xs-3 text-right">Pilha/Palete:</label>
															<p class="col-xs-9">${dados.palete}&nbsp</p>
															
															<label class="col-xs-3 text-right">Andar:</label>
															<p class="col-xs-9">${dados.andar}&nbsp</p>
															
															<label class="col-xs-3 text-right">Bloco:</label>
															<p class="col-xs-9">${dados.bloco}&nbsp</p>

															<label class="col-xs-3 text-right">Ocorrência:</label>
															<div class="col-xs-9">
																<label style="font-weight: normal;">${dados.ocorrencia}<i
																	style="color: #fff;">.</i></label>
															</div>

															<label class="col-xs-3 text-right">Data de
																cadastro:</label>
															<p class="col-xs-9">
																<fmt:formatDate value="${dados.dataDoc}" type="date"
																	pattern="dd/MM/yyyy HH:mm" />
															</p>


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

															<p class="col-xs-11">&nbsp</p>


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
