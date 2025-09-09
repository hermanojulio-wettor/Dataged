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
							<i class="fa fa-fw fa-inbox"></i> Usuário <small>Cadastro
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
								<i class="fa fa-fw fa-times" style="color: #FF0000;"></i>&nbsp&nbsp
								${mensagem}
							</p>
						</div>
					</c:if>

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							action="sistema?page=usuario" id="form-usuario">
							<input type="hidden" name="action" value="salvarCadastro">

							<p class="breadcrumb-ged">Dados cadastrais</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Data de cadastro:</label>
								<div class="col-sm-1 text-left">
									<label class="control-label">${date}</label>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">STATUS:</label>
								<div class="col-sm-3">
									<div class="onoffswitch">
										<input type="checkbox" name="status" checked="checked"
											class="onoffswitch-checkbox" id="myonoffswitch"> <label
											class="onoffswitch-label" for="myonoffswitch"> <span
											class="onoffswitch-inner"></span> <span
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
												class="form-control input-sm" placeholder="OAB/CPF">
										</div>
									</c:when>
									<c:otherwise>
										<label class="col-sm-2 control-label">CPF:</label>
										<div class="col-sm-3">
											<input type="number" name="cpfCnpj"
												class="form-control input-sm cpfMask" placeholder="CPF"
												id="validaCpf">
										</div>
									</c:otherwise>
								</c:choose>


								<div class="col-sm-4 checkCpfCnpj"></div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Usuário:</label>
								<div class="col-sm-5">
									<input type="text" name="usuario" class="form-control input-sm"
										placeholder="Usuário">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" name="email" class="form-control input-sm"
										placeholder="Email">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Matrícula:</label>
								<div class="col-sm-3">
									<input type="text" name="matricula"
										class="form-control input-sm" placeholder="Matrícula">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">SMS:</label>
								<div class="col-sm-3">
									<input type="text" name="sms"
										class="form-control input-sm celular" placeholder="SMS">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Senha:</label>
								<div class="col-sm-3">
									<input type="password" name="senha" id="senha"
										class="form-control input-sm" placeholder="Senha">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Confirme senha:</label>
								<div class="col-sm-3">
									<input type="password" id="confirmeSenha" name="confirmeSenha"
										class="form-control input-sm" placeholder="Confirme senha">
								</div>
							</div>


							<c:choose>
								<c:when test="${moduloCertidao}">
									<input type="hidden" name="orgao" value="${usuarioSessao.orgaoEmpresa}">
									<input type="hidden" name="local" value="${usuarioSessao.local}">
									<input type="hidden" name="nivel" value="${nivelCertidaoId}">
									<input type="hidden" name="mdl" value="ctd">
								</c:when>
								<c:otherwise>
								
								<p class="breadcrumb-ged">Responsabilidade</p>

									<c:choose>
										<c:when
											test="${usuarioSessao.usuario == 'dataged@dataged.com'}">

											<div class="form-group">
												<label class="col-sm-2 control-label">Órgão/Empresa:</label>

												<div class="col-sm-5 text-left">
													<select class="form-control input-sm" name="orgao"
														id="selectLocal">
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
													<select class="form-control input-sm" name="local"
														id="locais">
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
														id="orgao">
														<option value="">--</option>
														<option value="${usuarioSessao.orgaoEmpresa}">${usuarioSessao.descGrupo}</option>
													</select>
												</div>
											</div>

											<div class="form-group">
												<label class="col-sm-2 control-label">Local:</label>
												<div class="col-sm-4">
													<select class="form-control input-sm" name="local"
														id="local">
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
											<select class="form-control input-sm" name="nivel" id="nivel">
												<option value="">--</option>
												<c:forEach var="nvl" items="${nivel}">
													<option value="${nvl.nivel}">${nvl.descNivel}</option>
												</c:forEach>
											</select>
										</div>
									</div>


								</c:otherwise>
							</c:choose>




							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success" type="button" onclick="sendForm()">Cadastrar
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
<script>
	function TestaCPF(strCPF) {
		var Soma;
		var Resto;
		Soma = 0;
		if (strCPF == "00000000000") return false;

		for (i=1; i<=9; i++) Soma = Soma + parseInt(strCPF.substring(i-1, i)) * (11 - i);
		Resto = (Soma * 10) % 11;

		if ((Resto == 10) || (Resto == 11))  Resto = 0;
		if (Resto != parseInt(strCPF.substring(9, 10)) ) return false;

		Soma = 0;
		for (i = 1; i <= 10; i++) Soma = Soma + parseInt(strCPF.substring(i-1, i)) * (12 - i);
		Resto = (Soma * 10) % 11;

		if ((Resto == 10) || (Resto == 11))  Resto = 0;
		if (Resto != parseInt(strCPF.substring(10, 11) ) ) return false;
		return true;
	}
	function sendForm(){
		const senha = document.getElementById("senha").value;
		const confirmeSenha = document.getElementById("confirmeSenha").value;
		if (senha != confirmeSenha) {
			alert("Senhas não conferem!");
			return false;
		}

		const cpf = document.getElementById("validaCpf").value;
		if (!TestaCPF(cpf)) {
			alert("CPF inválido!");
			return false;
		}
		document.getElementById("form-usuario").submit();
	}

</script>
</html>
