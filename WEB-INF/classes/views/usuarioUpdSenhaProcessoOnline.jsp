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

		<%@ include file="//includes/navbar-processoOnline.jsp"%>

		<div id="page-wrapper2">

			<div class="container-fluid">


				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<i class="fa fa-fw fa-inbox"></i> Usuário <small>Alteração de senha!</small>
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
							<input type="hidden" name="action" value="atualizarSenhaProcessoOnline"> <input
								type="hidden" name="registro" value="${dados.idUsuario}">
								<input type="hidden" name="grupo" value="${dados.orgaoEmpresa}">

							<p class="breadcrumb-ged">Dados cadastrais</p>	
							
							<div class="form-group">
								<label class="col-sm-2 control-label">CPF/OAB:</label>
								<div class="col-sm-3">
									<input type="text" name="cpfCnpj" id="validaCpf" disabled="disabled"
										class="form-control input-sm" value="${dados.cpfCnpj}">
								</div>
								<div class="col-sm-4 checkCpfCnpj"></div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Usuário:</label>
								<div class="col-sm-5">
									<input type="text" name="usuario" class="form-control input-sm"
										value="${dados.usuario}" disabled="disabled">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" name="email" class="form-control input-sm"
										value="${dados.email}" disabled="disabled">
								</div>
							</div>							
												

							<div class="form-group">
								<label class="col-sm-2 control-label">Nova Senha:</label>
								<div class="col-sm-3">
									<input type="password" name="senha" id="senha"
										class="form-control input-sm" placeholder="Senha" autofocus>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Confirmar nova senha:</label>
								<div class="col-sm-3">
									<input type="password" name="confirmeSenha"
										class="form-control input-sm" placeholder="Confirme senha">
								</div>
							</div>

						<%-- 	<p class="breadcrumb-ged">Responsabilidade</p>
							<c:choose>
							<c:when test="${usuarioSessao.usuario == 'dataged@dataged.com'}">
							
								<div class="form-group">
									<label class="col-sm-2 control-label">Órgão/Empresa:</label>
									
											<div class="col-sm-5 text-left">
												<select class="form-control input-sm" name="orgao"
											id="selectLocal" disabled="disabled">
											<option value="${dados.orgaoEmpresa}">${dados.descGrupo}</option>
											<option value="">--</option>											
											<c:forEach var="org" items="${orgao}">
												<option value="${org.codGrupo}">${org.nomeFantasia}</option>
											</c:forEach>
										</select>
											</div>																	
								</div>
								
								<div class="form-group">
									<label class="col-sm-2 control-label">Local:</label>
									<div class="col-sm-4">
										<select class="form-control input-sm" name="local" id="locais" disabled="disabled">
											<option value="${dados.local}">${dados.descLocal}</option>
											<option value="">--</option>											
										</select>
									</div>
								</div>
							
							</c:when>

									<c:otherwise>
										
										<div class="form-group">
											<label class="col-sm-2 control-label">Órgão/Empresa:</label>
									
												<div class="col-sm-5 text-left">
													<select class="form-control input-sm" name="orgao"
												id="orgao" disabled="disabled">
													<option value="${dados.orgaoEmpresa}">${dados.descGrupo}</option>
													<option value="">--</option>												
													<option value="${usuarioSessao.orgaoEmpresa}">${usuarioSessao.descGrupo}</option>												
											</select>
												</div>																	
										</div>
								
										<div class="form-group">
											<label class="col-sm-2 control-label">Local:</label>
											<div class="col-sm-4">
												<select class="form-control input-sm" name="local" id="local" disabled="disabled">
													<option value="${dados.local}">${dados.descLocal}</option>
													<option value="">--</option>
													<c:forEach var="lcl" items="${local}">
														<option value="${lcl.local}">${lcl.descLocal}</option>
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
										id="prioridade" disabled="disabled">
										<option value="${dados.nivel}">${dados.descNivel}</option>
										<option value="">--</option>
										<c:forEach var="nvl" items="${nivel}">
											<option value="${nvl.nivel}">${nvl.descNivel}</option>
										</c:forEach>
									</select>
								</div>
							</div> --%>

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success" type="submit">Alterar Senha
										</button>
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
