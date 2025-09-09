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
							<i class="fa fa-fw fa-inbox"></i> Usuário <small>Atualização
								de usuário!</small>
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

					<div class="col-sm-12">

						<form class="form-horizontal" method="post" id="form-usuario"
							action="sistema?page=usuario">
							<input type="hidden" name="action" value="atualizar"> <input
								type="hidden" name="registro" value="${dados.idUsuario}">
							<input type="hidden" name="orgao" value="${dados.orgaoEmpresa}">

							<p class="breadcrumb-ged">Dados cadastrais</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Data de cadastro:</label>
								<div class="col-sm-1 text-left">
									<label class="control-label">${date}</label>
								</div>
								<label class="col-sm-3 control-label">Data de alteração:</label>
								<div class="col-sm-1 text-left">
									<label class="control-label">${date}</label>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Status:</label>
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
							<c:choose>
							<c:when test="${not empty dados.cpfCnpj}">
								<label class="col-sm-2 control-label">CPF:</label>
								<div class="col-sm-3">
									<input type="text" name="cpfCnpj" id="validaCpf"
										class="form-control input-sm cpfMask" value="${dados.cpfCnpj}"
										readonly="readonly">
								</div>
								<div class="col-sm-4 checkCpfCnpj"></div>
							</c:when>
							<c:otherwise>
								<label class="col-sm-2 control-label">CPF:</label>
								<div class="col-sm-3">
									<input type="text" name="cpfCnpj" id="validaCpf"
										class="form-control input-sm cpfMask" value="${dados.cpfCnpj}">
								</div>
								<div class="col-sm-4 checkCpfCnpj"></div>
							</c:otherwise>
							</c:choose>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Usuário:</label>
								<div class="col-sm-5">
									<input type="text" name="usuario" class="form-control input-sm"
										value="${dados.usuario}">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" name="email" class="form-control input-sm"
										value="${dados.email}" readonly="readonly">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Matrícula:</label>
								<div class="col-sm-5">
									<input type="text" name="matricula"
										class="form-control input-sm" value="${dados.matricula}">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">SMS:</label>
								<div class="col-sm-3">
									<input type="text" name="sms"
										class="form-control input-sm celular" value="${dados.sms}">
								</div>
							</div>

							<%-- <div class="form-group">
								<label class="col-sm-2 control-label">Notificação por email:</label>
								<div class="col-sm-10">
									<div class="onoffswitch">
										<c:choose>
											<c:when test="${dados.notificacaoEmail eq 1}">
												<input type="checkbox" name="notificacaoEmail" CHECKED
													class="onoffswitch-checkbox" id="myonoffswitch2">
											</c:when>
											<c:when test="${dados.notificacaoEmail eq 0}">
												<input type="checkbox" name="notificacaoEmail"
													class="onoffswitch-checkbox" id="myonoffswitch2">
											</c:when>
										</c:choose>
										<label class="onoffswitch-label" for="myonoffswitch2">
											<span class="onoffswitch-inner"></span> <span
											class="onoffswitch-switch"></span>
										</label>
									</div>
								</div>
							</div> --%>


							<c:choose>
								<c:when test="${moduloCertidao}">
									<input type="hidden" name="orgao"
										value="${usuarioSessao.orgaoEmpresa}">
									<input type="hidden" name="local"
										value="${usuarioSessao.local}">
									<input type="hidden" name="nivel" value="${nivelCertidaoId}">
									<input type="hidden" name="mdl" value="ctd">
								</c:when>

								<c:otherwise>

									<p class="breadcrumb-ged">Responsabilidade</p>

									<div class="form-group">
										<label class="col-sm-2 control-label">Órgão/Empresa:</label>

										<div class="col-sm-5 text-left">
											<label style="margin-top: 5px;">${dados.descGrupo}</label>
										</div>
									</div>

									<div class="form-group">
										<label class="col-sm-2 control-label">Unidade/Local:</label>
										<div class="col-sm-4">
											<select class="form-control input-sm" name="local" id="local">
												<option value="${dados.local}">${dados.unidadeLocal}
													- ${dados.descLocal}</option>
												<option value="">--</option>
												<c:forEach var="lcl" items="${local}">
													<option value="${lcl.local}">${lcl.unidadeLocal}-
														${lcl.descLocal}</option>
												</c:forEach>
											</select>
										</div>
									</div>


									<div class="form-group">
										<label class="col-sm-2 control-label">Perfil de
											acesso:</label>
										<div class="col-sm-4">
											<select class="form-control input-sm" name="nivel"
												id="prioridade">
												<option value="${dados.nivel}">${dados.descNivel}</option>
												<option value="">--</option>
												<c:forEach var="nvl" items="${nivel}">
													<option value="${nvl.nivel}">${nvl.descNivel}</option>
												</c:forEach>
											</select>
										</div>
									</div>



									<div class="form-group">
										<label class="col-sm-2 control-label">Caixa restrição:</label>
										<div class="col-sm-10">
											<div class="onoffswitch">
												<c:choose>
													<c:when test="${dados.restrito eq 1}">
														<input type="checkbox" name="statusRestrito" CHECKED
															class="onoffswitch-checkbox" id="myonoffswitch2">
													</c:when>
													<c:when test="${dados.restrito eq 0}">
														<input type="checkbox" name="statusRestrito"
															class="onoffswitch-checkbox" id="myonoffswitch2">
													</c:when>
												</c:choose>
												<label class="onoffswitch-label" for="myonoffswitch2">
													<span class="onoffswitch-inner"></span> <span
													class="onoffswitch-switch"></span>
												</label>
											</div>
												
												Essa restrição só libera a caixa de análise do usuário, sem acesso as demais caixas, itens e alertas. 
												
										</div>
									</div>



									<p class="breadcrumb-ged">Outros Locais</p>
									<div class="form-group">
										<label class="col-sm-2 control-label">Unidade/Local:</label>
										<div class="col-sm-4">
											<select class="form-control input-sm selectpicker"
												multiple="multiple" title="Selecione um ou mais setores"
												name="locaisPermitidos" id="locaisPermitidos">


												<c:forEach var="lcl" items="${local}">

													<c:choose>

														<c:when
															test='${fn:contains(lclPermitidos.locaisPermitidos,lcl.local)}'>
															<option selected="selected" value="${lcl.local}">${lcl.unidadeLocal}-${lcl.descLocal}</option>
														</c:when>

														<c:otherwise>
															<option value="${lcl.local}">${lcl.unidadeLocal}-${lcl.descLocal}</option>
														</c:otherwise>

													</c:choose>

												</c:forEach>
											</select>
										</div>
									</div>

								</c:otherwise>
							</c:choose>


							<p class="breadcrumb-ged">Faturamento</p>
							<div class="form-group">
								<label class="col-sm-2 control-label">CNPJ Faturamento:</label>
								<div class="col-sm-2">
									<input type="text" class="form-control input-sm" name="cnpj_faturamento"
										   value="${dados.cnpjFaturamento}">
								</div>
							</div>


							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success" type="submit">Atualizar
										Usuário</button>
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


</body>

</html>
