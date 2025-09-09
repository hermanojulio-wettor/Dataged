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
							<i class="fa fa-fw fa-inbox"></i> Orgão/Empresa <small>Atualização
								de Orgão ou Empresa!</small>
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

						<form class="form-horizontal" method="post" action=""
							id="form-orgaoEmpresa">

							<input type="hidden" name="action" value="atualizar"> <input
								type="hidden" name="registro" value="${orgEmp.codGrupo}">

							<p class="breadcrumb-ged">Dados cadastrais</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Data de cadastro:</label>
								<div class="col-sm-2 text-left">
									<label class="control-label"><fmt:formatDate
											value="${orgEmp.dataCadastro}" type="date"
											pattern="dd/MM/yyyy HH:mm" /></label>
								</div>
								<label class="col-sm-2 control-label">Data de alteração:</label>
								<div class="col-sm-2 text-left">
									<label class="control-label"><fmt:formatDate
											value="${orgEmp.dataAlteracao}" type="date"
											pattern="dd/MM/yyyy HH:mm" /></label>
								</div>
							</div>						
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Razão Social:</label>
								<div class="col-sm-5">
									<input type="text" name="razaoSocial"
										style='text-transform: uppercase'
										class="form-control input-sm" value="${orgEmp.razaoSocial}">
								</div>
								<label class="col-sm-1 control-label">Tipo:</label>
								<div class="col-sm-2">
									<select class="form-control input-sm" name="tipo" id="tipo">
										<c:choose>
											<c:when test="${orgEmp.tipo eq 1}">
												<option value="1">Matriz</option>
											</c:when>
											<c:when test="${orgEmp.tipo eq 2}">
												<option value="2">Filial</option>
											</c:when>
										</c:choose>
										<option value="">--</option>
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
										value="${orgEmp.nomeFantasia}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">CNPJ:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										id="consultaCnpjOrgao" name="cnpj"
										class="form-control input-sm cnpjMask" value="${orgEmp.cnpj}">
								</div>
								<div class="col-sm-4 checkCpfCnpj"></div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" name="email" class="form-control input-sm"
										value="${orgEmp.email}">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Telefone:</label>
								<div class="col-sm-3">
									<input type="text" name="telefone"
										class="form-control input-sm" value="${orgEmp.telefone}">
								</div>
							</div>


							<hr>

							<div class="form-group">
								<label class="col-sm-2 control-label">Endereço:</label>
								<div class="col-sm-5">
									<input type="text" name="endereco"
										class="form-control input-sm" value="${orgEmp.endereco}">
								</div>
								<label class="col-sm-1 control-label">Nº:</label>
								<div class="col-sm-1">
									<input type="text" name="numero" class="form-control input-sm"
										value="${orgEmp.numero}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Complemento:</label>
								<div class="col-sm-5">
									<input type="text" name="complemento"
										class="form-control input-sm" value="${orgEmp.complemento}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Bairro:</label>
								<div class="col-sm-3">
									<input type="text" name="bairro" class="form-control input-sm"
										value="${orgEmp.bairro}">
								</div>
								<label class="col-sm-1 control-label">CEP:</label>
								<div class="col-sm-3">
									<input type="text" name="cep" class="form-control input-sm"
										value="${orgEmp.cep}">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Estado:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="estado"
										id="selectCidade">
										<option value="${orgEmp.idEstado}">${orgEmp.estado}</option>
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
										<option value="${orgEmp.idCidade}">${orgEmp.cidade}</option>
										<option value="">--</option>
									</select>
								</div>
							</div>
							
							<p class="breadcrumb-ged">Quantidade limite de usuários cadastrados</p>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Quantidade:</label>
								<div class="col-sm-3">
									<input type="text" name="usuarios"
										class="form-control input-sm" value="${orgEmp.usuarios}">
								</div>
								<label class="col-sm-2 control-label">Quantidade Cadastrada:</label>
								<div class="col-sm-3">
									<input type="text"
										class="form-control input-sm" value="${quantidadeUsuariosCadastrados}" disabled="disabled">
								</div>
							</div>
							
							
							
							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success" type="submit">Atualizar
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


</body>

</html>
