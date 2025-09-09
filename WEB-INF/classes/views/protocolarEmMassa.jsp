<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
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
							<i class="fa fa-fw fa-inbox"></i><small>Abertura
								de documento</small>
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

						<form class="form-horizontal" method="post" id="form-processo"
						action="sistema?page=uploadmassa&action=salvar" enctype="multipart/form-data">

							<p class="breadcrumb-ged">Dados dos documentos</p>
							<div class="form-group">
								<label class="col-sm-2 control-label">Assunto:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="assunto"
											id="assunto">
										<option value="">--</option>
										<c:forEach var="assunto" items="${assuntoList}">
											<option value="${assunto.idAssunto}" 
											data-fluxo="${fn:split(assunto.fluxo, ',')[0]}">${assunto.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Local Destino:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="locDes" id="locDes">
									<!-- <option value="394">SUPORTE TÉCNICO</option> -->
										<option value="">--</option>
										<c:forEach var="slList" items="${setorLocalList}">
											<option value="${slList.idSL}">${slList.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>
							
							<c:choose>
								    <c:when test="${usuarioSessao.orgaoEmpresa==53}">
								     	<p class="breadcrumb-ged">Dados do Fornecedor</p>

								    </c:when>								    
								    <c:otherwise>
								       <p class="breadcrumb-ged">Dados do Interessado / Envolvido /
								Cliente / Entidade</p>
								        
								    </c:otherwise>
							</c:choose>	
							
							<div class="form-group" style="display: none;">
								<label class="col-sm-2 control-label"></label>
								<div class="col-sm-4 inputFile">
									<div class="radio">
										
										<c:choose>
										    <c:when test="${usuarioSessao.orgaoEmpresa==54}">
										     	
										     	<label> <input type="radio"
											name="optionsRadios" id="radioOAB" value="oab" checked="checked">
											OAB
										</label>&nbsp; 
										<label> 
										 <input type="radio" name="optionsRadios"
											id="radioCpf" value="cpf"> CPF
										</label> &nbsp; 
										<label> <input type="radio"
											name="optionsRadios" id="radioCnpj" value="cnpj">
											CNPJ
										</label>
										     	
										     	  								       
										    </c:when>									    
										    <c:otherwise>
										    
										    	<label> <input type="radio"
											name="optionsRadios" id="radioOAB" value="oab">
											OAB
										</label>&nbsp; 
										<label> 
										 <input type="radio" name="optionsRadios"
											id="radioCpf" value="cpf" > CPF
										</label> &nbsp; 
										<label> <input type="radio"
											name="optionsRadios" id="radioCnpj" value="cnpj" checked="checked">
											CNPJ
										</label>
										    	
										    								        
										    </c:otherwise>
										</c:choose>
			
										
										
									</div>
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">CPF/CNPJ:</label>
								<div class="col-sm-3">
									<c:choose>
										    <c:when test="${usuarioSessao.orgaoEmpresa==54}">
										     	
														<input type="text" style='text-transform: uppercase'
												name="cpfCnpj" id="cpfCnpj"
												class="form-control input-sm"
												placeholder="Defina o tipo" readonly="readonly" required>    	
										
										     	
										     	  								       
										    </c:when>									    
										    <c:otherwise>									    
										    	
												    	<input type="text" style='text-transform: uppercase'
												name="cpfCnpj" id="cpfCnpj"
												class="form-control input-sm cpfMask"
												placeholder="Defina o tipo" readonly="readonly" required>
														    								        
										    </c:otherwise>
										</c:choose>										</div>
								<div class="col-sm-4">
									<a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#consultaRequerente"> <span
										class="glyphicon glyphicon-search"></span> Pesquisar
									</a> <a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#novoRequerente" id="clienteCadAjaxButton"> <span
										class="glyphicon glyphicon-inbox"></span> Novo
									</a>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Nome/RazãoSocial:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="nomeRequerente" name="nomeRequerente" class="form-control input-sm"
										placeholder="Confirme CPF/CNPJ acima" readonly>
								</div>
							</div>

							<br>
							
							<p class="breadcrumb-ged">Upload de documentos</p>
								
							<br>
							
							<div class="form-group">
								<label class="col-sm-2 control-label"> <span
									class="glyphicon glyphicon-paperclip"></span> Upload excel:
								</label>
								<div class="col-sm-6 inputFile">
									<input type="file" name="excelbase" required>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Tipo documento:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="tipoDoc"
										id="selectSubtipo" required>
										<option value="">--</option>
										<c:forEach var="tipo" items="${listTipo}">
											<option value="${tipo.idTipo}">${tipo.descricaoTipo}</option>
										</c:forEach>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Subtipo documento:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="subTipoDoc"
										id="subtipos">
										<option>--</option>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label"> <span
									class="glyphicon glyphicon-paperclip"></span> Anexar:
								</label>
								<div class="col-sm-6 inputFile">
									<input type="file" name="arquivo" multiple required>
								</div>
							</div>
							
							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success" type="submit">Cadastrar
										documentos</button>
								</div>
							</div>

							<br>
						</form>
					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->




	<!-- Modal -->
	<div class="modal fade" id="consultaRequerente" tabindex="-1"
		role="dialog" aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<i class="fa fa-search"></i> Consulta requerente
					</h4>
				</div>
				<div class="modal-body form-horizontal">

					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								id="nomeRequerenteConsult" name="requerenteModal"
								class="form-control input-sm"
								placeholder="Digite o Nome ou Razão Social">
						</div>
					</div>
					<p class="breadcrumb-ged">Resultado</p>
					<div id="conteudoAjaxModal">Digite para carregar os
						requerentes</div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default btn-sm"
						data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

	<div class="modal fade" id="novoRequerente" tabindex="-1" role="dialog"
		aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<span class="fa fa-inbox"></span> Novo Requerente
					</h4>
				</div>
				<div class="modal-body" id="clienteCadAjax"></div>
			</div>
		</div>

	</div>

	<%@ include file="//includes/scriptText.jsp"%>

</body>

</html>
