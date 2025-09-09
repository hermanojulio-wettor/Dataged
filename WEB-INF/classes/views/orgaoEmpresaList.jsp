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
							<i class="fa fa-fw fa-inbox"></i> Orgão/Empresa <small>Listagem
								de Orgão ou Empresa!</small>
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
							action="sistema?page=orgaoEmpresa">

							<input type="hidden" name="action" value="consulta">

							<p class="breadcrumb-ged">Consultar</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta"
											placeholder="CNPJ / Razão Social / Nome Fantasia"> <span
											class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>

								<div class="col-sm-4 pull-right text-right">
									<a href="sistema?page=orgaoEmpresa&action=listar"><button
											class="btn btn-default" type="button">Listar todos</button> </a>
								</div>
							</div>
						</form>

						<p class="breadcrumb-ged">Listagem</p>
						<table class="table table-striped table-hover">
							<thead>
								<tr>
									<th>ID</th>
									<th>CNPJ</th>
									<th>Razão Social</th>
									<th>Nome Fantasia</th>
									<th class="col-sm-1 text-center">Status</th>
									<th class="col-sm-2 text-center">Data cadastro</th>
									<th class="col-sm-1 text-center">Ações</th>
								</tr>
							</thead>
							<tbody>

								<c:forEach var="dados" items="${orgEmpList}">
									<tr>
										<td>${dados.codGrupo}</td>
										<td>${dados.cnpj}</td>
										<td>${dados.razaoSocial}</td>
										<td>${dados.nomeFantasia}</td>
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
														<button class="btn btn-default btn-sm btn-block btn-menu"
															data-placement="top" data-hover="tooltip"
															title="Visualizar" data-toggle="modal"
															data-target="#modal-visualizar-${dados.codGrupo}">
															<i class="fa fa-eye"></i> Visualizar
														</button>
													</li>

													<c:choose>
														<c:when test="${usuarioSessao.usuario == 'dataged@dataged.com' || usuarioSessao.usuario == 'reyson@dataged.com' || usuarioSessao.usuario == 'kelvey@dataged.com' || usuarioSessao.usuario == 'nikolas@dataged.com' }">
															<li>
																<form action="sistema?page=orgaoEmpresa" method="post">
																	<input type="hidden" name="action" value="editar">
																	<input type="hidden" name="registro"
																		value="${dados.codGrupo}">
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
																		value="${dados.codGrupo}"> <input
																		type="hidden" name="origem" value="orgao"> <input
																		type="hidden" name="cpfcnpj" value="${dados.cnpj}">
																	<input type="hidden" name="descricao"
																		value="${dados.nomeFantasia}">

																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip"
																		title="Inseri ou mudar Logomarca/Assinatura">
																		<i class="fa fa-file-image-o"></i>
																		Logomarca/Assinatura
																	</button>
																</form>
															</li>
														</c:when>
													</c:choose>
													
													<c:choose>
														<c:when test="${usuarioSessao.usuario == 'dataged@dataged.com' || usuarioSessao.usuario == 'reyson@dataged.com' || usuarioSessao.usuario == 'kelvey@dataged.com' || usuarioSessao.usuario == 'nikolas@dataged.com' }">
																																													
															<li>
																<form action="sistema?page=orgaoEmpresa" method="post">
																	<input type="hidden" name="action" value="gerenciarEspacoArquivos">
																	<input type="hidden" name="registro"
																		value="${dados.codGrupo}">
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip" title="Gerenciar Espaço dos Arquivos">
																		<i class="fa fa-hdd-o"></i> Gerenciar Espaço dos Arquivos
																	</button>
																</form>
															</li>							
															
															<c:if test="${dados.status == 0}">
															
															<li>
																<form action="sistema?page=orgaoEmpresa" method="post">
																	<input type="hidden" name="action" value="ativarEmpresa">
																	<input type="hidden" name="registro"
																		value="${dados.codGrupo}">
																	<button
																		class="btn btn-default btn-sm btn-block btn-menu"
																		type="submit" data-placement="top"
																		data-hover="tooltip" title="Ativar Empresa">
																		<i class="fa fa-power-off"></i> Ativar Empresa
																	</button>
																</form>
															</li>
															
															</c:if>
															
															<c:if test="${dados.status == 1}">															
															
																<li>
																	<form action="sistema?page=orgaoEmpresa" method="post">
																		<input type="hidden" name="action" value="desativarEmpresa">
																		<input type="hidden" name="registro"
																			value="${dados.codGrupo}">
																		<button
																			class="btn btn-default btn-sm btn-block btn-menu"
																			type="submit" data-placement="top"
																			data-hover="tooltip" title="Desativar Empresa">
																			<i class="fa fa-ban"></i> Desativar Empresa
																		</button>
																	</form>
																</li>
															
															</c:if>
															
														</c:when>
													</c:choose>
							

												</ul>
											</div>
										</td>
									</tr>

									<!-- Modal -->

									<div class="modal fade" id="modal-visualizar-${dados.codGrupo}"
										tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
										<div class="modal-dialog" role="document">
											<div class="modal-content">
												<div class="modal-header">
													<button type="button" class="close" data-dismiss="modal"
														aria-label="Close">
														<span aria-hidden="true">&times;</span>
													</button>
													<h4 class="modal-title" id="myModalLabel">Visualização</h4>
												</div>
												<div class="modal-body">
													<p class="breadcrumb-ged">Informações do Órgão/Empresa</p>

													<label class="col-xs-3 text-right">Logotipo:</label>
													<div class="col-xs-9 text-left">
														<c:choose>
															<c:when
																test="${dados.logotipo != '' && dados.logotipo != null}">
																<img src="/dataged/img-ged/${dados.logotipo}"
																	class="img-responsive img-thumbnail" width="130">
															</c:when>
															<c:otherwise>
																<p>Não cadastrado ainda</p>
															</c:otherwise>
														</c:choose>
													</div>
													<hr class="col-xs-11">
													<label class="col-xs-3 text-right">Descrição:</label>
													<p class="col-xs-9">${dados.razaoSocial}&nbsp</p>

													<label class="col-xs-3 text-right">Nome Fantasia:</label>
													<p class="col-xs-9">${dados.nomeFantasia}&nbsp</p>

													<label class="col-xs-3 text-right">CNPJ:</label>
													<p class="col-xs-9">${dados.cnpj}&nbsp</p>

													<label class="col-xs-3 text-right">Tipo:</label>
													<c:choose>
														<c:when test="${dados.tipo == 1}">
															<p class="col-xs-9">Matriz</p>
														</c:when>
														<c:when test="${dados.tipo == 2}">
															<p class="col-xs-9">Filial</p>
														</c:when>
													</c:choose>

													<label class="col-xs-3 text-right">E-mail:</label>
													<p class="col-xs-9">${dados.email}&nbsp</p>

													<label class="col-xs-3 text-right">Telefone:</label>
													<p class="col-xs-9">${dados.telefone}&nbsp</p>

													<label class="col-xs-3 text-right">Endereço:</label>
													<p class="col-xs-9">${dados.endereco}&nbsp</p>

													<label class="col-xs-3 text-right">Nº:</label>
													<p class="col-xs-9">${dados.numero}&nbsp</p>

													<label class="col-xs-3 text-right">Complemento:</label>
													<p class="col-xs-9">${dados.complemento}&nbsp</p>

													<label class="col-xs-3 text-right">Bairro:</label>
													<p class="col-xs-9">${dados.bairro}&nbsp</p>

													<label class="col-xs-3 text-right">Cidade:</label>
													<p class="col-xs-9">${dados.cidade}&nbsp</p>

													<label class="col-xs-3 text-right">Estado:</label>
													<p class="col-xs-9">${dados.estado}&nbsp</p>

													<label class="col-xs-3 text-right">CEP:</label>
													<p class="col-xs-9">${dados.cep}&nbsp</p>

													<label class="col-xs-3 text-right">Data de
														cadastro:</label>
													<p class="col-xs-9">
														<fmt:formatDate value="${dados.dataCadastro}" type="date"
															pattern="MM/dd/yyyy HH:mm" />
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
													<label class="col-xs-12 text-right">&nbsp</label> <label
														class="col-xs-3 text-right">Assinatura:</label>
													<div class="col-xs-9 text-left">
														<c:choose>
															<c:when
																test="${dados.assinatura != '' && dados.assinatura != null}">
																<img src="/dataged/img-ged/${dados.assinatura}"
																	class="img-responsive img-thumbnail" width="130">
															</c:when>
															<c:otherwise>
																<p>Não cadastrado ainda</p>
															</c:otherwise>
														</c:choose>
													</div>

													<label class="col-xs-12 text-right">&nbsp</label>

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
