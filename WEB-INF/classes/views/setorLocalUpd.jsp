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
							<i class="fa fa-fw fa-inbox"></i> Setor/Local <small>Atualização
								de Setor ou Local!</small>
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

						<form class="form-horizontal" method="post" id="form-setorLocal"
							action="sistema?page=setorLocal">
							<input type="hidden" name="action" value="atualizar"> <input
								type="hidden" name="registro" value="${setorLocal.idSL}">

							<p class="breadcrumb-ged">Dados do Setor/Local</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">STATUS:</label>
								<div class="col-sm-10">
									<div class="onoffswitch">
										<c:choose>
											<c:when test="${setorLocal.status eq 1}">
												<input type="checkbox" name="status" CHECKED
													class="onoffswitch-checkbox" id="myonoffswitch">
											</c:when>
											<c:when test="${setorLocal.status eq 0}">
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
								<label class="col-sm-2 control-label">Órgão:</label>
								<div class="col-sm-5 text-left">
									<label class="control-label">${setorLocal.orgaoDesc}</label>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Descrição Local:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="descricao" class="form-control input-sm"
										value="${setorLocal.descricao}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Sigla:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="sigla" class="form-control input-sm"
										value="${setorLocal.sigla}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Local Superior:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="localSuperior"
										id="prioridade">
										<option value="${setorLocal.localS}">${setorLocal.localSuperDesc}</option>
										<option value="">--</option>
										<c:forEach var="list" items="${dadosList}">
											<option value="${list.idSL}">${list.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Nível:</label>
								<div class="col-sm-1">
									<input type="text" style='text-transform: uppercase'
										name="nivel" class="form-control input-sm"
										value="${setorLocal.nivel}">
								</div>
							</div>
							<div class="form-group" style="display: none;">
								<label class="col-sm-2 control-label">Fluxo de
									documento:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="fluxoDoc" class="form-control input-sm"
										value="${setorLocal.numDocFlux}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Tamanho do
									arquivo:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="tamanhoDoc" class="form-control input-sm"
										value="${setorLocal.tamDoc}">
								</div>
								<label class="col-sm-1 control-label">em MB</label>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Tipo de
									visualização:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="visualizacao"
										id="prioridade">

										<c:choose>
											<c:when test="${setorLocal.visualizacao eq 0}">
												<option value="0">Somente setor</option>
											</c:when>
											<c:when test="${setorLocal.visualizacao eq 1}">
												<option value="1">Todos setores</option>
											</c:when>
										</c:choose>

										<option value="">--</option>
										<option value="0">Somente setor</option>
										<option value="1">Todos setores</option>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Responsável setor:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="responsavel">
										<option value="${setorLocal.responsavel}">${setorLocal.responsavelDesc}</option>
										<option value="">--</option>
										<c:forEach var="list" items="${usuList}">
											<option value="${list.idUsuario}">${list.usuario}</option>
										</c:forEach>
									</select>
								</div>
							</div>
							
							
							
							
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Databox por processo:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="ativarDataboxProcesso">

										<c:choose>
											<c:when test="${setorLocal.ativarDataboxProcesso eq 0}">
												<option value="0">Inativo</option>
											</c:when>
											<c:when test="${setorLocal.ativarDataboxProcesso eq 1}">
												<option value="1">Ativo</option>
											</c:when>
										</c:choose>

										<option value="">--</option>
										<option value="0">Desativar</option>
										<option value="1">Ativar</option>
									</select>
								</div>
							</div>
							
							
							
							

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Atualizar
										Setor/Local</button>
								</div>
							</div>

						</form>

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
