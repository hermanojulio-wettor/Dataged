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
							<i class="fa fa-fw fa-inbox"></i> Caixa de tarefas
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">


					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								<i class="fa fa-fw fa-check" style="color: #00FF00;"></i>&nbsp&nbsp
								${mensagem}
							</p>
						</div>
					</c:if>


					


					<c:if test="${empty eventos}">
						<h3>Nenhuma tarefa encontrada.</h3>
					</c:if>
					<c:if test="${not empty eventos}">
						<div class="col-sm-12">
							<p class="breadcrumb-ged">Listagem</p>
							<table class="table table-striped table-hover">
								<thead>
									<tr>
										<th>Evento</th>
										<th>Titulo</th>
										<th>Data/Hora</th>
										<th>Usuário</th>
										<th>Local</th>
										<th class="col-sm-1 text-center">Status</th>
										<th class="col-sm-1 text-center">Nota</th>
										<th class="col-sm-1 text-center">Ação</th>
									</tr>
								</thead>
								<tbody>

									<c:forEach var="dados" items="${eventos}">
										<tr>
											<td>${dados.eventoTitulo}</td>
											<td>${dados.tituloTarefa}</td>

											<td><fmt:formatDate value="${dados.data_hora}"
													type="date" pattern="dd/MM/yyyy HH:mm" /></td>


											<td>${dados.usuarioDesc}</td>
											<td>${dados.setorDesc}</td>


											<td class="col-sm-1 text-center"><c:choose>
													<c:when test="${dados.status == 1}">
														<p class="label label-primary">Ativa</p>
													</c:when>
													<c:when test="${dados.status == 2}">
														<p class="label label-success">Concluída</p>
													</c:when>
													<c:when test="${dados.status == 3}">
														<p class="label label-danger">Cancelada</p>
													</c:when>
												</c:choose></td>



											<td class="col-sm-1 text-center">
											
											
											<script>
											$(document).ready(function() {
												$(document).on('click', '#tempObs-${dados.id}', function() {
													$varProcess = $(this).data('process');
													$.ajax({
														url : 'ajax',
														data : {
															notaByTarefa : $varProcess,
														},
														success : function(dados) {
															var conteudo = "<h2><small>Título:</small><br>${dados.tituloTarefa}</h2><hr>"+dados;
															$('#conteudoTarefa').html(conteudo);
														}
													});
												});
											})
											</script>
											
											
											<button class="btn btn-default btn-xs" type="button"
												data-process="${dados.id}"
												data-toggle="modal" data-target=".notaTarefa" id="tempObs-${dados.id}">
												<i class="fa fa-file-o"></i> Nota
											</button>
											
											
											
											</td>


											<td class="col-sm-1 text-center">
												<div class="btn-group">
													<button type="button"
														class="btn btn-default btn-xs dropdown-toggle"
														data-toggle="dropdown">
														&nbsp<i class="fa fa-bars"></i>&nbsp
													</button>

													<ul class="dropdown-menu">
													
														<c:if test="${dados.status == 2 || dados.status == 3}">
															<li>
																<form action="sistema?page=eventoTarefa" method="post">
																	<input type="hidden" name="action" value="mudarStatusTarefa"> 
																	<input type="hidden" name="idtarefa" value="${dados.id}"> 
																	<input type="hidden" name="statusTarefa" value="1">
																	<input type="hidden" name="evento" value="${dados.eventoTitulo}">
																	<input type="hidden" name="titulo" value="${dados.tituloTarefa}">
																	<input type="hidden" name="usuario" value="${dados.usuarioDesc}">
																	<button class="btn btn-default btn-sm btn-block btn-menu" type="submit">
																		<i class="fa fa-save"></i>&nbsp Ativar
																	</button>
																</form>
															</li>
														</c:if>
														
														<c:if test="${dados.status == 1}">
															<li>
																<form action="sistema?page=eventoTarefa" method="post">
																	<input type="hidden" name="action" value="mudarStatusTarefa"> 
																	<input type="hidden" name="idtarefa" value="${dados.id}"> 
																	<input type="hidden" name="statusTarefa" value="2">
																	<input type="hidden" name="evento" value="${dados.eventoTitulo}">
																	<input type="hidden" name="titulo" value="${dados.tituloTarefa}">
																	<input type="hidden" name="usuario" value="${dados.usuarioDesc}">
																	<button class="btn btn-default btn-sm btn-block btn-menu" type="submit">
																		<i class="fa fa-check"></i>&nbsp Concluir
																	</button>
																</form>
															</li>
														</c:if>
														
														<c:if test="${dados.status == 1}">
															<li>
																<form action="sistema?page=eventoTarefa" method="post">
																	<input type="hidden" name="action" value="mudarStatusTarefa"> 
																	<input type="hidden" name="idtarefa" value="${dados.id}"> 
																	<input type="hidden" name="statusTarefa" value="3">
																	<input type="hidden" name="evento" value="${dados.eventoTitulo}">
																	<input type="hidden" name="titulo" value="${dados.tituloTarefa}">
																	<input type="hidden" name="usuario" value="${dados.usuarioDesc}">
																	<button class="btn btn-default btn-sm btn-block btn-menu" type="submit">
																		<i class="fa fa-ban"></i>&nbsp Cancelar
																	</button>
																</form>
															</li>
														</c:if>
														
														
														
														
														<li>
															<form action="sistema?page=eventoTarefa" method="post">
																<input type="hidden" name="action" value="editarTarefa"> 
																<input type="hidden" name="idtarefa" value="${dados.id}"> 
																<input type="hidden" name="statusTarefa" value="2">
																<input type="hidden" name="evento" value="${dados.eventoTitulo}">
																<input type="hidden" name="titulo" value="${dados.tituloTarefa}">
																<input type="hidden" name="usuario" value="${dados.usuarioDesc}">
																<button class="btn btn-default btn-sm btn-block btn-menu" type="submit">
																	<i class="fa fa-edit"></i>&nbsp Editar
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
							<br>


						</div>
					</c:if>



				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->



	<%@ include file="//includes/scriptText.jsp"%>
	
	
	<div class="modal fade notaTarefa" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title">Nota da tarefa</h4>
				</div>
				<div class="modal-body">
					<div class="col-sm-12">
						<div style="border: dashed 1px #ccc; padding: 15px 15px; display: flow-root;margin-bottom: 15px;">
							<img src="web-files-new/img/logomarcas/${usuarioSessao.logotipo}"
								class="pull-left home-logo" style="margin-top: 8px;" /> <br>
							<div class="col-sm-12">
								<hr>
							</div>
							<div id="conteudoTarefa" class="col-sm-12"></div>
							<div class="col-sm-12" style="display: flow-root;">
								<hr>
							</div>
						</div>
					</div>
				</div>
				<div class="modal-footer" style="display: flow-root;">
					<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>



</body>

</html>
