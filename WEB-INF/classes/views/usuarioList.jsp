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
							<i class="fa fa-fw fa-inbox"></i> Usuário <small>Listagem de usuários!</small>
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

						<form class="form-horizontal" method="post" action="sistema?page=usuario">
							<input type="hidden" name="action" value="consultar">

							<p class="breadcrumb-ged">Consulta simples</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta" placeholder="Usuário / E-mail">
										<span class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>


								<c:choose>
									<c:when test="${moduloCertidao}">
										<div class="col-sm-4 pull-right text-right">
											<a class="btn btn-primary" href="sistema?page=usuario&action=cadastrar&mdl=ctd">Cadastrar</a>
										</div>

									</c:when>
									<c:otherwise>
										<div class="col-sm-4 pull-right text-right">
											<a href="sistema?page=usuario&action=listar"><button
													class="btn btn-default" type="button">Listar todos</button>
											</a>
										</div>
									</c:otherwise>
								</c:choose>
								
								
							</div>
						</form>

						<p class="breadcrumb-ged">Listagem</p>
						<table class="table table-striped table-hover">
							<thead>
								<tr>
									<th>Matrícula</th>
									<th>Usuário</th>
									<th>E-mail</th>
									<th>Local</th>
									<th class="col-sm-1 text-center">Status</th>
									<th class="col-sm-2 text-center">Data cadastro</th>
									<th class="col-sm-1 text-center">Ação</th>
								</tr>
							</thead>
							<tbody>

								<c:forEach var="dados" items="${usuList}">
									<tr>
										<td>${dados.matricula}</td>
										<td>${dados.usuario}</td>
										<td>${dados.email}</td>
										<td>${dados.descLocal}</td>

										<td class="col-sm-1 text-center"><c:choose>
												<c:when test="${dados.status == 0}">
													<span class="label label-danger">Inativo</span>
												</c:when>
												<c:when test="${dados.status == 1}">
													<span class="label label-success">Ativo</span>
												</c:when>
											</c:choose></td>

										<td class="col-sm-2 text-center"><fmt:formatDate value="${dados.dataCadastro}"
												type="date" pattern="dd/MM/yyyy HH:mm" /></td>
										<td class="col-sm-1 text-center">

											<div class="btn-group">
												<button type="button" class="btn btn-default btn-xs dropdown-toggle"
													data-toggle="dropdown">
													&nbsp<i class="fa fa-bars"></i>&nbsp
												</button>
												<ul class="dropdown-menu">
													<li>
														<button class="btn btn-default btn-sm btn-block btn-menu" data-placement="top"
															data-hover="tooltip" title="Visualizar" data-toggle="modal"
															data-target="#modal-visualizar-${dados.idUsuario}">
															<i class="fa fa-eye"></i> Visualizar
														</button>
													</li>

													<c:if test="${fn:contains(permissoesPerfil, 85)}">
														<li>
															<form action="sistema?page=usuario" method="post">
																<input type="hidden" name="action" value="editar"> 
																<input type="hidden" name="registro" value="${dados.idUsuario}">
																
																<c:if test="${moduloCertidao}">
																	<input type="hidden" name="mdl" value="ctd">
																</c:if>
																
																<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
																	data-placement="top" data-hover="tooltip" title="Editar">
																	<i class="fa fa-pencil-square-o"></i> Editar
																</button>
															</form>
														</li>
													</c:if>

													<%-- <li>
														<form action="sistema?page=upload" method="post">
															<input type="hidden" name="action" value="dadosImg"> <input type="hidden"
																name="registro" value="${dados.idUsuario}"> <input type="hidden"
																name="origem" value="usuario"> <input type="hidden" name="cpfcnpj"
																value="${dados.cpfCnpj}"> <input type="hidden" name="descricao"
																value="${dados.usuario}">

															<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
																data-placement="top" data-hover="tooltip" title="Inseri ou mudar Imagem">
																<i class="fa fa-file-image-o"></i> Imagem
															</button>
														</form>
													</li> --%>

												</ul>
											</div>

										</td>
									</tr>

									<!-- Modal -->
									<div class="modal fade" id="modal-visualizar-${dados.idUsuario}" tabindex="-1"
										role="dialog" aria-labelledby="myModalLabel">
										<div class="modal-dialog" role="document">
											<div class="modal-content">
												<div class="modal-header">
													<button type="button" class="close" data-dismiss="modal" aria-label="Close">
														<span aria-hidden="true">&times;</span>
													</button>
													<h4 class="modal-title" id="myModalLabel">Visualizar</h4>
												</div>
												<div class="modal-body">
													<p class="breadcrumb-ged">Informações do Órgão/Empresa</p>

													<label class="col-xs-3 text-right">Imagem:</label>
													<div class="col-xs-9 text-left">
														<c:choose>
															<c:when test="${dados.anexo != '' && dados.anexo != null}">
																<img src="/dataged/img-ged/${dados.anexo}" class="img-responsive img-thumbnail"
																	width="130">
															</c:when>
															<c:otherwise>
																<p>Não cadastrado ainda</p>
															</c:otherwise>
														</c:choose>
													</div>
													<hr class="col-xs-11">

													<label class="col-xs-3 text-right">Usuario:</label>
													<p class="col-xs-9">${dados.usuario}&nbsp</p>

													<label class="col-xs-3 text-right">CPF:</label>
													<p class="col-xs-9">${dados.cpfCnpj}&nbsp</p>

													<label class="col-xs-3 text-right">E-mail:</label>
													<p class="col-xs-9">${dados.email}&nbsp</p>

													<label class="col-xs-3 text-right">SMS:</label>
													<p class="col-xs-9">${dados.sms}&nbsp</p>

													<label class="col-xs-3 text-right">Órgão:</label>
													<p class="col-xs-9">${dados.descGrupo}&nbsp</p>

													<label class="col-xs-3 text-right">Local:</label>
													<p class="col-xs-9">${dados.descLocal}&nbsp</p>

													<label class="col-xs-3 text-right">Nível:</label>
													<p class="col-xs-9">${dados.descNivel}&nbsp</p>

													<label class="col-xs-3 text-right">Data de cadastro:</label>
													<p class="col-xs-9">
														<fmt:formatDate value="${dados.dataCadastro}" type="date" pattern="MM/dd/yyyy HH:mm" />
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
												</div>
												<div class="modal-footer" style="clear: both;">
													<button type="button" class="btn btn-default btn-sm" data-dismiss="modal">Fechar</button>
												</div>
											</div>
										</div>
									</div>

								</c:forEach>

							</tbody>
						</table>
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
