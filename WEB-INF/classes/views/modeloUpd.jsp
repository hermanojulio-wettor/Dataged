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
							<i class="fa fa-fw fa-inbox"></i> Modelo <small>Atualizando</small>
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

						<form class="form-horizontal" method="post" id="form-modelo"
							action="sistema?page=modeloaction=atualizar" enctype="multipart/form-data">
							 <input type="hidden" name="registro" value="${dados.id}">

							<p class="breadcrumb-ged">Dados da sessão</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Orgão:</label>
								<div class="col-sm-5">
									<label class="control-label">${usuarioSessao.descGrupo}</label>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Setor:</label>
								<div class="col-sm-5">
									<label class="control-label">${usuarioSessao.descLocal}</label>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Usuário:</label>
								<div class="col-sm-5">
									<label class="control-label">${usuarioSessao.usuario}</label>
								</div>
							</div>

							<p class="breadcrumb-ged">Dados do modelo</p>
							<div class="form-group">
								<label class="col-sm-2 control-label">STATUS:</label>
								<div class="col-sm-10">
									<div class="onoffswitch">
										<c:choose>
											<c:when test="${dados.status eq 1}">
												<input type="checkbox" name="status" CHECKED
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
											<c:when test="${dados.status eq 0}">
												<input type="checkbox" name="status"
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
										</c:choose>
										<label class="onoffswitch-label" for="myonoffswitch">
											<span class="onoffswitch-inner"></span> <span
											class="onoffswitch-switch"></span>
										</label>
									</div>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Descrição:</label>
								<div class="col-sm-5">
									<input type="text" name="descricao"
										style='text-transform: uppercase'
										class="form-control input-sm" value="${dados.descricao}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Setor / Local:</label>
									<div class="col-sm-3">
										<input type="file" name="arquivo">
									</div>
								</div>
							</div>	
							<div class="form-group">
								<label class="col-sm-2 control-label">Arquivo:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="arquivo">
										<option value="${dados.codSetor}">${dados.setorLocalDescricao}</option>
										<option value="">--</option>
										<c:forEach var="list" items="${setorLocalList}">
											<option value="${list.idSL}">${list.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Arquivo</label>
								<div class="col-sm-3">
								<input type="file" name="arquivo">
							</div>
							<br>
							
							<c:if test="${empty dados.documento}">
								<iframe style='outline :none' width='850' height='500' src='modelopdf?path="${dados.modelo}' frameborder='0'></iframe>
							</c:if>
							<c:if test="${empty dados.documento}">
								<div class="form-group">
									<label class="col-sm-2 control-label"> Nenhum arquivo associado:</label>
								</div>
							</c:if>

							<div style=display:name;>
							<p class="breadcrumb-ged">Conteúdo do modelo</p>
							<textarea name="modelo">${dados.modelo}</textarea>
							<br>
							</div>
							
							<p class="breadcrumb-ged">Campos de mesclagem</p>							

							<div class="form-group">
								<label class="col-sm-2 control-label">NÚMERO:</label>
								<div class="col-sm-5">
									<label class="control-label">[[NUMERO]]</label>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">ASSUNTO:</label>
								<div class="col-sm-5">
									<label class="control-label">[[ASSUNTO]]</label>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">LOCAL ORIGEM:</label>
								<div class="col-sm-5">
									<label class="control-label">[[LOCAL_ORIGEM]]</label>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">LOCAL DESTINO:</label>
								<div class="col-sm-5">
									<label class="control-label">[[LOCAL_DESTINO]]</label>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">RESPONSÁVEL:</label>
								<div class="col-sm-5">
									<label class="control-label">[[RESPONSAVEL]]</label>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">DATA INÍCIO:</label>
								<div class="col-sm-5">
									<label class="control-label">[[DATA_INICIO]]</label>
								</div>
								</div>
							
							
							<div class="form-group">
								<label class="col-sm-2 control-label">DATA FIM:</label>
								<div class="col-sm-5">
									<label class="control-label">[[DATA_FIM]]</label>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">CPF/CNPJ/OAB:</label>
								<div class="col-sm-5">
									<label class="control-label">[[CPF_CNPJ_OAB]]</label>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">CLIENTE:</label>
								<div class="col-sm-5">
									<label class="control-label">[[CLIENTE]]</label>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">OBSERVAÇÃO:</label>
								<div class="col-sm-5">
									<label class="control-label">[[OBSERVACAO]]</label>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">DATA CADASTRO:</label>
								<div class="col-sm-5">
									<label class="control-label">[[DATA_CADASTRO]]</label>
								</div>
							</div>
							

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Atualizar
										modelo</button>
								</div>
							</div>

						</form>

						<hr>

						<br>
					</div>

				</div>


			</div>
			<!-- /.container-fluid -->

		</div>
		<!-- /#page-wrapper -->

	</div>
	<!-- /#wrapper -->

	<%@ include file="//includes/scriptText.jsp"%>

</body>

</html>
