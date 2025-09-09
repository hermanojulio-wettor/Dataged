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
							<i class="fa fa-fw fa-inbox"></i> Usuário <small>Infomações</small>
									
							<c:if test = "${autorizarOrgao}">
							<a href="sistema?page=usuario&action=editarOutrosOrgaos&registro=${dados.idUsuario}">
								<button class="btn btn-danger btn-sm pull-right" style="margin-left: 10px;">Alterar Órgão/Empresa</button>
							</a>
							</c:if>
							
							<a href="sistema?page=usuario&action=editarOutrosLocais&registro=${dados.idUsuario}">
								<button class="btn btn-primary btn-sm pull-right">Alterar Setor/Local</button>
							</a>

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

						<form class="form-horizontal" method="post" id="form-usuario" action="sistema?page=usuario">
							<input type="hidden" name="action" value="atualizarSenha"> <input type="hidden"
								name="registro" value="${dados.idUsuario}"> <input type="hidden" name="grupo"
								value="${dados.orgaoEmpresa}">


							<p class="breadcrumb-ged">Dados cadastrais</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">CPF:</label>
								<div class="col-sm-3">
									<input type="text" name="cpfCnpj" id="validaCpf" readonly="readonly"
										class="form-control input-sm cpfMask" value="${dados.cpfCnpj}">
								</div>
								<div class="col-sm-4 checkCpfCnpj"></div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Usuário:</label>
								<div class="col-sm-5">
									<input type="text" name="usuario" class="form-control input-sm" value="${dados.usuario}"
										disabled="disabled">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" name="email" class="form-control input-sm" value="${dados.email}"
										disabled="disabled">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Matrícula:</label>
								<div class="col-sm-5">
									<input type="text" name="matricula" class="form-control input-sm"
										value="${dados.matricula}" disabled="disabled">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Nova Senha:</label>
								<div class="col-sm-3">
									<input type="password" name="senha" id="senha" class="form-control input-sm"
										placeholder="Senha" autofocus>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Confirmar nova senha:</label>
								<div class="col-sm-3">
									<input type="password" name="confirmeSenha" class="form-control input-sm"
										placeholder="Confirme senha">
								</div>
							</div>

							<div class="form-group">
								<div class="col-sm-6 col-sm-offset-2">
									<button class="btn btn-success" type="submit">Alterar Senha</button>
								</div>
							</div>

							<p class="breadcrumb-ged">Responsabilidade</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Órgão/Empresa:</label>

								<div class="col-sm-5 text-left">
									<label style="margin-top: 5px;">${dados.descGrupo}</label>
								</div>

								<%-- <div class="col-sm-5 text-left">
											<select class="form-control input-sm" name="orgao" id="orgao" disabled="disabled">
												<option value="${dados.orgaoEmpresa}">${dados.descGrupo}</option>
												<option value="">--</option>
												<option value="${usuarioSessao.orgaoEmpresa}">${usuarioSessao.descGrupo}</option>
											</select>
										</div> --%>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Setor/Local:</label>
								<div class="col-sm-4 text-left">
									<label style="margin-top: 5px;">${dados.descLocal}</label>
								</div>

								<%-- <div class="col-sm-4">
											<select class="form-control input-sm" name="local" id="local" disabled="disabled">
												<option value="${dados.local}">${dados.descLocal}</option>
												<option value="">--</option>
												<c:forEach var="lcl" items="${local}">
													<option value="${lcl.local}">${lcl.descLocal}</option>
												</c:forEach>
											</select>
										</div> --%>
								<%-- <div class="col-sm-4">
											<a href="sistema?page=usuario&action=editarOutrosLocais&registro=${dados.idUsuario}">
												<button class="btn btn-primary">Alterar Setor/Local</button>
											</a>
										</div> --%>

							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Nível de acesso:</label>

								<div class="col-sm-4 text-left">
									<label style="margin-top: 5px;">${dados.descNivel}</label>
								</div>
								<%-- <div class="col-sm-4">
									<select class="form-control input-sm" name="nivel" id="prioridade" disabled="disabled">
										<option value="${dados.nivel}">${dados.descNivel}</option>
										<option value="">--</option>
										<c:forEach var="nvl" items="${nivel}">
											<option value="${nvl.nivel}">${nvl.descNivel}</option>
										</c:forEach>
									</select>
								</div> --%>
							</div>

							<br> <br>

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
