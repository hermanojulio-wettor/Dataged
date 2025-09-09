<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
</head>


<script type="text/javascript">
	$(document).ready(function() {
		$(document).on('click', '#printCertidao', function() {
			$.ajax({
				url : 'ajax',
				data : {
					certidaoPrint : $(this).data('idcertidao'),
					certidaoIdNome : $(this).data('idnome'),
					certidaoCbf : $(this).data('cbf'),
					certidaoOrigem : $(this).data('origem')
				},
				success : function(dados) {
					$('#certidaoGerada').html(dados);
				}
			});
		});
	});
</script>

<body>
	<div id="wrapper">

		<%@ include file="//includes/navbar.jsp"%>

		<div id="page-wrapper">

			<div class="container-fluid">


				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<i class="fa fa-fw fa-inbox"></i> Certidão <small>Listagem</small>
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

						<!-- <form class="form-horizontal" method="post" action="sistema?page=certidao">
							<input type="hidden" name="action" value="consultar">

							<p class="breadcrumb-ged">Consulta</p>

							<div class="form-group">
								<div class="col-sm-6">
									<div class="input-group">
										<input type="text" class="form-control" name="dadoConsulta" placeholder="Processo">
										<span class="input-group-btn">
											<button class="btn btn-default" type="submit">
												&nbsp;<i class="fa fa-search"></i>&nbsp;
											</button>
										</span>
									</div>
								</div>

								<div class="col-sm-4 pull-right text-right">
									<a href="sistema?page=certidao&action=listar"><button class="btn btn-default"
											type="button">Atualizar</button> </a>
								</div>
								
								
								<div class="col-sm-4 pull-right text-right">
									<button class="btn btn-default" type="button" 
									data-placement="top"
									data-hover="tooltip" title="Visualizar" 
									data-toggle="modal"
									data-target="#modal-visualizar-modelo-negativa" 
									>Gerar certidão negativa</button>
								</div>
							</div>
						</form> -->
						
						
						<p class="breadcrumb-ged">Listagem</p>
						
						<c:if test="${not empty dadosList}">
						
						
						
						<table class="table table-striped table-hover">
							<thead>
								<tr>
									<th>CBF</th>
									<th>Nome</th>
									<th>Origem</th>
									<th>Processo</th>
									<th class="col-sm-1 text-center">Status</th>
									<c:if test="${not empty listar}"><th class="col-sm-1 text-center">Ação</th></c:if>
								</tr>
							</thead>
							<tbody>

								<c:forEach var="dados" items="${dadosList}">
									<tr>
										<td>${dados.cbf}</td>
										<td>${dados.descNome}</td>
										<td>${dados.origem}</td>
										<td>${dados.processo}</td>
										
										<td class="col-sm-1 text-center"><c:choose>
												<c:when test="${dados.status == 1}">
													<p class="label label-success">Ativo</p>
												</c:when>
												<c:when test="${dados.status == 0}">
													<p class="label label-danger">Inativo</p>
												</c:when>
											</c:choose>
										</td>

										<c:if test="${not empty listar}">
											<td class="col-sm-1 text-center">
												<div class="btn-group">
													<button type="button" class="btn btn-default btn-xs dropdown-toggle"
														data-toggle="dropdown">
														&nbsp<i class="fa fa-bars"></i>&nbsp
													</button>

													<ul class="dropdown-menu">
														<li>
															<form action="sistema?page=certidao" method="post">
																<input type="hidden" name="action" value="editar"> <input type="hidden"
																	name="registro" value="${dados.idCertidao}">
																<button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
																	data-placement="top" data-hover="tooltip" title="Editar">
																	<i class="fa fa-pencil-square-o"></i> Editar
																</button>
															</form>
														</li>
													</ul>
												</div>
											</td>
										</c:if>
											
											
									</tr>

								</c:forEach>
								

							</tbody>
						</table>
						
							<c:if test="${empty listar}">
							
								<div class="col-sm-12">
									<c:choose>
									  <c:when test="${btnPositiva}">
									    <button class="btn btn-primary btn-sm" 
													data-placement="top"
													data-hover="tooltip" title="Visualizar" 
													
													data-idcertidao="${dadosList[0].idCertidao}"
													data-idnome="${dadosList[0].idNome}"
													data-origem="${dadosList[0].origem}"
													data-cbf="${dadosList[0].cbf}"
													id="printCertidao">
												<i class="fa fa-file"></i> &nbsp; Emitir Certidão Positiva
												</button>
									  </c:when>
									  <c:otherwise>
									  
									  <!-- <a class="btn btn-primary btn-sm" id="printNegativaCertidaoList" style="margin: 0 auto;"> <i class="fa fa-file"></i>
												&nbsp; Emitir Certidão Negativa
											</a> -->
									  
									  <%--  <button class="btn btn-primary btn-sm" 
													data-placement="top"
													data-hover="tooltip" title="Visualizar" 
													 
													data-idcertidao="${dadosList[0].idCertidao}"
													data-idnome="${dadosList[0].idNome}"
													data-cbf="${dadosList[0].cbf}"
													data-origem=""
													id="printCertidao">
												<i class="fa fa-file"></i> &nbsp; Emitir Certidão Positiva
												</button> --%>
												
												
												
												
												<div class="col-sm-12">
								<h4>
									<b>Nada consta,</b> para a consulta realizada
								</h4>
								<p>
									Nome: <b>${nomeConsulta}</b><br>
									CBF/Outros: <b>${cbfConsulta}</b> 
									<br> <br>
								</p>
							</div>

							<script type="text/javascript">
								$(document).ready(function() {
									$(document).on('click', '#printNegativaCertidaoList', function() {
										$.ajax({
											url : 'ajax',
											data : {
												certidaoNegativaPrint : "true",
												certidaoNome : "${nomeConsulta}",
												certidaoCbf : "${cbfConsulta}",
												certidaoTribunal : "${origemConsulta}",
												tribunal : "${tribunal}",
												param: true
											},
											success : function(dados) {
												$('#certidaoNegativaGerada').html(dados);
											}
										});
									});
								});
							</script>

							<hr>
							<div class="col-sm-12">
									<div style="border: 1px dashed #ccc; width: 930px; margin: 0 auto; padding: 20px 20px;">
										<div id="certidaoNegativaGerada">
											<a class="btn btn-primary btn-sm" id="printNegativaCertidaoList" style="margin: 0 auto;"> <i class="fa fa-file"></i>
												&nbsp; Emitir Certidão Negativa
											</a>
										</div>
									</div>
									<br> <br> <br>
							</div>
												
												
												
												
												
												
												
									  </c:otherwise>
									</c:choose>
									<%-- <c:if test="${empty geral}">
											<button class="btn btn-primary btn-sm" 
												data-placement="top"
												data-hover="tooltip" title="Visualizar" 
												
												data-idcertidao="${dadosList[0].idCertidao}"
												data-idnome="${dadosList[0].idNome}"
												data-origem="${dadosList[0].origem}"
												data-cbf="${dadosList[0].cbf}"
												id="printCertidao">
											<i class="fa fa-file"></i> &nbsp; Emitir Certidão Positiva
											</button>
									</c:if>
									<c:if test="${not empty geral}">
											<button class="btn btn-primary btn-sm" 
												data-placement="top"
												data-hover="tooltip" title="Visualizar" 
												 
												data-idcertidao="${dadosList[0].idCertidao}"
												data-idnome="${dadosList[0].idNome}"
												data-cbf="${dadosList[0].cbf}"
												data-origem=""
												id="printCertidao">
											<i class="fa fa-file"></i> &nbsp; Emitir Certidão Positiva
											</button>
									</c:if> --%>
								</div>
	
							</c:if>
						
						</c:if>
						
						
						<c:if test="${empty dadosList}">
<%-- 						<c:if test="${empty dadosList}"> --%>

							<div class="col-sm-12">
								<h4>
									<b>Nada consta,</b> para a consulta realizada
								</h4>
								<p>
									Nome: <b>${nomeConsulta}</b><br>
									CBF/Outros: <b>${cbfConsulta}</b> 
									<br> <br>
								</p>
							</div>

							<script type="text/javascript">
								$(document).ready(function() {
									$(document).on('click', '#printNegativaCertidaoList', function() {
										$.ajax({
											url : 'ajax',
											data : {
												certidaoNegativaPrint : "true",
												certidaoNome : "${nomeConsulta}",
												certidaoCbf : "${cbfConsulta}",
												certidaoTribunal : "${origemConsulta}"
											},
											success : function(dados) {
												$('#certidaoNegativaGerada').html(dados);
											}
										});
									});
								});
							</script>

							<hr>
							<div class="col-sm-12">
									<div style="border: 1px dashed #ccc; width: 930px; margin: 0 auto; padding: 20px 20px;">
										<div id="certidaoNegativaGerada">
											<a class="btn btn-primary btn-sm" id="printNegativaCertidaoList" style="margin: 0 auto;"> <i class="fa fa-file"></i>
												&nbsp; Emitir Certidão Negativa
											</a>
										</div>
									</div>
									<br> <br> <br>
							</div>
						</c:if>
						
						<br>

					</div>

				</div>
				
				<div class="col-sm-12">
				<div class="col-sm-12" id="certidaoGerada" style="border: dashed 1px #eee; padding: 10px 10px; margin: 10px 10px;"></div>
				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->
	
	
	<!-- Small modal -->
	<!-- <div id="modal-visualizar-modelo" class="modal fade" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			<div class="modal-content" id="certidaoGerada"></div>
		</div>
	</div> -->
	

	<div id="modal-visualizar-modelo-negativa" class="modal fade" tabindex="-1" role="dialog"
		aria-labelledby="myLargeModalLabel">
		<div class="modal-dialog modal-lg">
			
			<div class="modal-content" id="informacoesNegativaGerada">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">Certidão</h4>
				</div>
				<div class="modal-body">

					<div class="row">

						<div class="col-sm-12 form-horizontal">

							<p class="breadcrumb-ged">Dados do cadastro</p>


							<div class="form-group">
								<label class="col-sm-3 control-label">Lista de pessoas:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm selectpicker" data-live-search="true" name="nome" id="myselect">
										<option value="">--</option>
										<c:forEach var="cliente" items="${clienteList}">
											<option value="${cliente.idCliente}">${cliente.nome}</option>
										</c:forEach>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-3 control-label">CBF:</label>
								<div class="col-sm-5">
									<input type="text" name="cbf" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="CBF" id="cbf">
								</div>
							</div>

							<hr>

							<div class="form-group">
								<div class="col-sm-6 col-sm-offset-3">
									<script type="text/javascript">
										$(document).ready(function() {
											$(document).on('click', '#printNegativaCertidao', function() {
												$.ajax({
													url : 'ajax',
													data : {
														certidaoNegativaPrint : "true",
														certidaoIdNome :$( "#myselect" ).val(),
														certidaoCbf : $( "#cbf" ).val()
													},
													success : function(dados) {
														$('#certidaoNegativaGerada').html(dados);
													}
												});
											});
										});
									</script>
									<button class="btn btn-success btn-sm" type="button" id="printNegativaCertidao">Gerar Certidão</button>
								</div>
							</div>

						</div>
					</div>

				
				</div>
			</div>
		
			<div class="modal-content" id="certidaoNegativaGerada"></div>
		
		</div>
	</div>

</body>

</html>
