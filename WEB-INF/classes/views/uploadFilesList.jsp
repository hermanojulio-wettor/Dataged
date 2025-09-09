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
							<i class="fa fa-fw fa-inbox"></i> Arquivos <small>Listagem</small>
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
							<input type="hidden" name="action" value="consultaDocs">
							<input type="hidden" name="dataIniArq" value="">
							<input type="hidden" name="dataFimArq" value="">
							<input type="hidden" name="usuario" value="">
							<input type="hidden" name="ocr" value="">

							<p class="breadcrumb-ged">Consulta</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="arquivo"
											placeholder="Arquivo / OCR"> <span
											class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>
							</div>
						</form>

						<p class="breadcrumb-ged">
							Listagem <span class="pull-right">Total de registros: <b>${contador}</b>
								&nbsp|&nbsp Tamanho total dos registros: <b>${totalMegas}</b>
								&nbsp|&nbsp Total de páginas dos registros: <b>${totalPaginas}</b>
							</span>
						</p>

						<div id="visualizarDoc" style="display: none;">
							<br> Arquivo: <b class="nomeArquivo"></b>
							<button class="btn btn-default btn-xs pull-right"
								id="voltarListaArq">
								<i class="fa fa-angle-double-left "></i> Voltar para lista
							</button>
							<hr>
							<div id="viewArq" class="text-center"></div>
						</div>

						<div id="listaDeDocs">


							<c:choose>
								<c:when test="${empty arquivoList}">
									<div class="text-center">
										<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
										Nenhum arquivo encontrado para esse processo!
									</div>
								</c:when>
								<c:otherwise>
									<table class="table table-striped table-hover table-dois">
										<thead>
											<tr>
												<th>Processo</th>
												<th>Arquivo</th>
												<th class="text-center">Versão</th>
												<th class="text-center">Tamanho</th>
												<th class="text-center">Páginas</th>
												<th>Setor/Usuário</th>
												<th>Tipo/Subtipo</th>
												<th class="text-center">Data</th>
												<th class="text-center">Ação</th>
											</tr>
										</thead>
										<tbody>

											<c:forEach var="dados" items="${arquivoList}">

												<tr>
													<td><a href="sistema?page=processo&action=visualizar&registro=${dados.numPro}&tramitacao=true&numPro=${dados.numPro}&processo=${dados.processo}&assunto=${dados.codAss}&flag=1">${dados.processo}</a></td>
													<td>${dados.fileName}</td>
													<td class="text-center">${dados.versao}</td>
													<td class="text-center">${dados.fileSizeMb}</td>
													<td class="text-center"><c:choose>
															<c:when test="${dados.paginas == 0}">--</c:when>
															<c:otherwise>${dados.paginas}</c:otherwise>
														</c:choose></td>
													<td>${dados.setor}/${dados.usuario}</td>
													<td>${dados.codTipoDesc}/${dados.codSubTipoDesc}</td>
													<td class="text-center"><fmt:formatDate
															value="${dados.dataCadastro}" type="date"
															pattern="dd/MM/yyyy HH:mm" /></td>
													<td class="text-center">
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
																		title="Visualizar Documento ${dados.fileName}"
																		data-value="${dados.idArqDoc}"
																		data-file="${dados.hash}"
																		data-name="${dados.fileName}" id="arqPro">
																		<i class="fa fa-file-o"></i> Visualizar Documento
																	</button>
																</li>

																<li>
																	<form action="sistema?page=processo" method="post">
																		<input type="hidden" name="action" value="visualizar">
																		<input type="hidden" name="registro"
																			value="${dados.numPro}">
																		<button
																			class="btn btn-default btn-sm btn-block btn-menu"
																			type="submit" data-placement="top"
																			data-hover="tooltip"
																			title="Visualizar Processo: ${dados.processo}">
																			<i class="fa fa-eye"></i> Visualizar Processo
																		</button>
																	</form>
																</li>

															</ul>
														</div>
													</td>
												</tr>
											</c:forEach>

										</tbody>
									</table>

									<div class="text-center">
								</c:otherwise>
							</c:choose>
						</div>

						<br>

					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

	<!-- Modal -->
	<div class="modal fade tempPdf" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Visualizar PDF</h4>
				</div>
				<div class="modal-body" id="conteudoPdf"></div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

	<script src="web-files-new/js/scriptsProcesso.js"></script>

</body>

</html>
