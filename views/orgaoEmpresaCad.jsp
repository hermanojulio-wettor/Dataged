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
							<i class="fa fa-fw fa-inbox"></i> Orgão/Empresa <small>Cadastro
								de Orgão ou Empresa!</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">
				
					<c:if test="${not empty mensagemSucesso}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								 ${mensagemSucesso}
							</p>
						</div>
					</c:if>
					<c:if test="${not empty mensagemErro}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								<i class="fa fa-fw fa-check" style="color: red;"></i>&nbsp&nbsp ${mensagemErro}
							</p>
						</div>
					</c:if>
				
					

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							action="sistema?page=orgaoEmpresa" id="form-orgaoEmpresa">

							<input type="hidden" name="action" value="salvarCadastro">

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
								<label class="col-sm-2 control-label">Razão Social:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="razaoSocial" class="form-control input-sm"
										placeholder="Razão Social">
								</div>
								<label class="col-sm-1 control-label">Tipo:</label>
								<div class="col-sm-2">
									<select class="form-control input-sm" name="tipo" id="tipo">
										<option value="1">Matriz</option>
										<option value="2">Filial</option>
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Nome Fantasia:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="nomeFantasia" class="form-control input-sm"
										placeholder="Nome Fantasia">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">CNPJ:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										id="consultaCnpjOrgao" name="cnpj"
										class="form-control input-sm cnpjMask" placeholder="CNPJ">
								</div>
								<div class="col-sm-4 checkCpfCnpj"></div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" name="email" class="form-control input-sm"
										placeholder="Email">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Telefone:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="telefone" class="form-control input-sm celular"
										placeholder="Fone">
								</div>
							</div>


							<hr>

							<div class="form-group">
								<label class="col-sm-2 control-label">Endereço:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="endereco" class="form-control input-sm"
										placeholder="Endereço">
								</div>
								<label class="col-sm-1 control-label">Nº:</label>
								<div class="col-sm-1">
									<input type="text" style='text-transform: uppercase'
										name="numero" class="form-control input-sm" placeholder="Nº">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Complemento:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="complemento" class="form-control input-sm"
										placeholder="Complemento">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Bairro:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="bairro" class="form-control input-sm"
										placeholder="Bairro">
								</div>
								<label class="col-sm-1 control-label">CEP:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase' name="cep"
										class="form-control input-sm cep" placeholder="CEP">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Estado:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="estado"
										id="selectCidade">
										<option value="">--</option>
										<c:forEach var="estado" items="${listaEstado}">
											<option value="${estado.idEstado}">${estado.nomeEstado}</option>
										</c:forEach>
									</select>
								</div>
								<label class="col-sm-1 control-label">Cidade:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="cidade"
										id="cidades">
										<option value="">--</option>
									</select>
								</div>
							</div>

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success" type="submit">Cadastrar
										Órgão/Empresa</button>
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

	<!-- jQuery -->
	<script src="web-files-new/js/jquery.min.js"></script>
	<!-- Bootstrap Core JavaScript -->
	<script src="web-files-new/bootstrap/js/bootstrap.min.js"></script>
	<!-- Metis Menu Plugin JavaScript -->
	<script src="web-files-new/js/metisMenu.min.js"></script>
	<!-- Custom Theme JavaScript -->
	<script src="web-files-new/js/sb-admin-2.js"></script>

	<!-- scripts -->
	<script src="web-files-new/js/scripts.js"></script>

	<!-- datepicker -->
	<script src="web-files-new/js/bootstrap-datepicker.js"></script>
	<script src="web-files-new/js/bootstrap-datepicker.pt-BR.js"></script>

	<!-- Calendar -->
	<script src="web-files-new/js/calendar.min.js"></script>

	<!-- Mask -->
	<script src="web-files-new/js/jquery.mask.js"></script>

	<!-- Validate -->
	<script src="web-files-new/js/jquery.validate.min.js"></script>

	<!-- scriptsValidate -->
	<script src="web-files-new/js/scriptsValidate.js"></script>

</body>

</html>
