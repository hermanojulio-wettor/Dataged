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
							<i class="fa fa-fw fa-inbox"></i> Cliente <small>Listagem de cliente!</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->

				<div class="row">
					<div class="">

						<c:if test="${not empty mensagem}">
							<div class="alerta animated bounceInRight">
								<p class="alerta-fechar text-right">×</p>
								<p class="alerta-mensagem">
									 ${mensagem}
								</p>
							</div>
						</c:if>

						<div class="col-sm-12">

							<form class="form-horizontal" method="post" action="sistema?page=cliente">
								<input type="hidden" name="action" value="consultar">

								<p class="breadcrumb-ged">Consulta simples</p>

								<div class="form-group">
									<div class="col-sm-6">
										<div class="input-group">
											<input type="text" class="form-control" name="dados"
												placeholder="Nome / Razão Social / Nome fantasia"> <span class="input-group-btn">
												<button class="btn btn-default" type="submit">
													&nbsp;<i class="fa fa-search"></i>&nbsp;
												</button>
											</span>
										</div>
									</div>

									<div class="col-sm-4 pull-right text-right">
										<a href="sistema?page=cliente&action=listar" class="btn btn-default"> Listar todos </a> <a
											href="sistema?page=consulta?action=null" class="btn btn-default">Consulta completa</a>
									</div>
								</div>
							</form>

							<p class="breadcrumb-ged">
								Listagem <span class="pull-right">Total de registros: ${contador}</span>
							</p>

							<c:choose>
								<c:when test="${empty dadosList}">
									<div class="text-center">
										<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br> Nenhum resultado
										encontrado para a pesquisa realizada!
									</div>
								</c:when>
								<c:otherwise>

									<table class="table table-striped table-hover">
										<thead>
											<tr>
												<th>CPF/CNPJ</th>
												<th>Nome / Razão Social / Nome fantasia</th>
												<th>E-mail</th>
												<th class="col-sm-1 text-center">Status</th>
												<th class="col-sm-1 text-center">Ação</th>
											</tr>
										</thead>
										<tbody>

											<c:forEach var="dados" items="${dadosList}">
												<tr>
													<td>${dados.cpfCnpj}</td>
													<td>${dados.nome}<br> ${dados.nomeFantasia}
													</td>
													<td>${dados.email}</td>
													<td class="col-sm-1 text-center"><c:choose>
															<c:when test="${dados.status == 1}">
																<p class="label label-success">Ativo</p>
															</c:when>
															<c:when test="${dados.status == 0}">
																<p class="label label-danger">Inativo</p>
															</c:when>
														</c:choose></td>
													<td class="col-sm-1 text-center">
														<div class="btn-group">
															<button type="button" class="btn btn-default btn-xs dropdown-toggle"
																data-toggle="dropdown">
																&nbsp<i class="fa fa-bars"></i>&nbsp
															</button>
															<ul class="dropdown-menu">
																<li>
																	<form action="sistema?page=cliente" method="post">
																		<input type="hidden" name="action" value="visualizar"> <input
																			type="hidden" name="registro" value="${dados.idCliente}">
																		<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
																			data-placement="top" data-hover="tooltip" title="Visualizar: ${dados.cpfCnpj}">
																			<i class="fa fa-eye"></i> Visualizar
																		</button>
																	</form>
																</li>

																<c:if test="${fn:contains(permissoesPerfil, 81)}">
																	<li>
																		<form action="sistema?page=cliente" method="post">
																			<input type="hidden" name="action" value="editar"> <input type="hidden"
																				name="registro" value="${dados.idCliente}">
																			<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
																				data-placement="top" data-hover="tooltip" title="Editar: ${dados.cpfCnpj}">
																				<i class="fa fa-pencil-square-o"></i> Editar
																			</button>
																		</form>
																	</li>
																</c:if>
																
																
																<li>
																		<form action="sistema?page=consulta" method="post">
																			
																			<input type="hidden" name="action" value="consultarProcesso"> 
																			<input type="hidden" name="dataIni" value=""> 
																			<input type="hidden" name="dataFim" value=""> 
																			<input type="hidden" name="locDes" value=""> 
																			<input type="hidden" name="assunto" value=""> 
																			<input type="hidden" name="status" value=""> 
																			<input type="hidden" name="numeroPro" value=""> 
																			<input type="hidden" name="texto" value=""> 
																			<input type="hidden" name="textoOcr" value=""> 
																			<input type="hidden" name="cliente" value="${dados.nome}">
																			
																			<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
																				data-placement="top" data-hover="tooltip" title="Documentos e processos vinculados">
																				<i class="fa fa-bars"></i> Processos/Documentos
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

										<b>${vlIni} - ${vlFim} de ${contador} &nbsp&nbsp|&nbsp&nbsp</b>

										<c:if test="${currentPage != 1}">
											<a
												href="sistema?page=cliente&action=${action}&paramPagination=true&pagina=${currentPage - 1}"
												class="btn btn-sm btn-default">Anterior</a>

										</c:if>
										<c:if test="${currentPage lt numberOfPages}">
											<a
												href="sistema?page=cliente&action=${action}&paramPagination=true&pagina=${currentPage + 1}"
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
