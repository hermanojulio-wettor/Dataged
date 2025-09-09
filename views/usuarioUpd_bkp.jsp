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
									 ${mensagem}
								</p>
							</div>
						</c:if>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post" id="form-usuario"
							action="sistema?page=usuario">
							<input type="hidden" name="action" value="atualizar"> <input
								type="hidden" name="registro" value="${dados.idUsuario}">
								<input type="hidden" name="grupo" value="${dados.orgaoEmpresa}">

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
								<c:choose>
									    <c:when test="${usuarioSessao.orgaoEmpresa==54}">
																    <label class="col-sm-2 control-label">OAB/CPF:</label>
												<div class="col-sm-3">
													<input type="text" name="cpfCnpj"
														class="form-control input-sm" value="${dados.cpfCnpj}">
												</div>
									    </c:when>								    
									    <c:otherwise>
														<label class="col-sm-2 control-label">CPF:</label>
											<div class="col-sm-3">
												<input type="text" name="cpfCnpj" id="validaCpf"
													class="form-control input-sm cpfMask" value="${dados.cpfCnpj}">
											</div>			        
									    </c:otherwise>
								</c:choose>							
								
								<div class="col-sm-4 checkCpfCnpj"></div>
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
									<input type="text" name="email" class="form-control input-sm" readonly="readonly"
										value="${dados.email}">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Matrícula:</label>
								<div class="col-sm-5">
									<input type="text" name="matricula" class="form-control input-sm"
										value="${dados.matricula}">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">SMS:</label>
								<div class="col-sm-3">
									<input type="text" name="sms"
										class="form-control input-sm celular" value="${dados.sms}">
								</div>
							</div>

							<!-- <div class="form-group">
								<label class="col-sm-2 control-label">Senha:</label>
								<div class="col-sm-3">
									<input type="password" name="senha" id="senha"
										class="form-control input-sm" placeholder="Senha">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Confirme senha:</label>
								<div class="col-sm-3">
									<input type="password" name="confirmeSenha"
										class="form-control input-sm" placeholder="Confirme senha">
								</div>
							</div> -->

							<p class="breadcrumb-ged">Responsabilidade</p>
							<c:choose>
							<c:when test="${usuarioSessao.usuario == 'dataged@dataged.com' || usuarioSessao.usuario == 'reyson@dataged.com' || usuarioSessao.usuario == 'suporte@virtualdocs.info' || usuarioSessao.usuario == 'kelvey@dataged.com' }">
							
								<div class="form-group">
									<label class="col-sm-2 control-label">Órgão/Empresa:</label>
									
											<div class="col-sm-5 text-left">
												<select class="form-control input-sm" name="orgao"
											id="selectLocal">
											<option value="${dados.orgaoEmpresa}">${dados.descGrupo}</option>
											<!-- <option value="">--</option> -->											
											<c:forEach var="org" items="${orgao}">
												<c:if test="${org.codGrupo != dados.orgaoEmpresa}">
														   <option value="${org.codGrupo}">${org.nomeFantasia}</option>
												</c:if>													
											</c:forEach>
										</select>
											</div>																	
								</div>
								
								<div class="form-group">
									<label class="col-sm-2 control-label">Local:</label>
									<div class="col-sm-4">
										<select class="form-control input-sm" name="local" id="locais">
											<option value="${dados.local}">${dados.descLocal}</option>
											<!-- <option value="">--</option> -->
											<c:forEach var="lcl" items="${local}">
														<c:if test="${lcl.local != dados.local}">
														   <option value="${lcl.local}">${lcl.descLocal}</option>
														</c:if>														
											</c:forEach>											
										</select>
									</div>
								</div>
							
							</c:when>

									<c:otherwise>
										
										<div class="form-group">
											<label class="col-sm-2 control-label">Órgão/Empresa:</label>
									
												<div class="col-sm-5 text-left">
													<select class="form-control input-sm" name="orgao"
												id="orgao">
													<option value="${dados.orgaoEmpresa}">${dados.descGrupo}</option>
													<!-- <option value="">--</option> -->												
													<%-- <option value="${usuarioSessao.orgaoEmpresa}">${usuarioSessao.descGrupo}</option> --%>												
											</select>
												</div>																	
										</div>
								
										<div class="form-group">
											<label class="col-sm-2 control-label">Local:</label>
											<div class="col-sm-4">
												<select class="form-control input-sm" name="local" id="local">
													<option value="${dados.local}">${dados.descLocal}</option>
													<!-- <option value="">--</option> -->
													<c:forEach var="lcl" items="${local}">
														<c:if test="${lcl.local != dados.local}">
														   <option value="${lcl.local}">${lcl.descLocal}</option>
														</c:if>														
													</c:forEach>
												</select>
											</div>
										</div>						
										
									</c:otherwise>

							</c:choose>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Nível de acesso:</label>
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
