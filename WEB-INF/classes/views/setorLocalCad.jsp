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
							<i class="fa fa-fw fa-inbox"></i> Setor/Local <small>Cadastro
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

						<form class="form-horizontal" method="post"
							action="sistema?page=setorLocal" id="form-setorLocal">
							<input type="hidden" name="action" value="salvarCadastro">

							<p class="breadcrumb-ged">Dados do Setor/Local</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Órgão:</label>
								<div class="col-sm-5 text-left">
									<label class="control-label">${usuarioSessao.descGrupo}</label>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Descrição Local:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="descricao" class="form-control input-sm"
										placeholder="Descrição Local">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Sigla:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="sigla" class="form-control input-sm" placeholder="Sigla">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Local Superior:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="localSuperior"
										id="prioridade">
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
										name="nivel" class="form-control input-sm" placeholder="Nível">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Fluxo de
									documento:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="fluxoDoc" class="form-control input-sm"
										placeholder="Fluxo de documento">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Tamanho do
									arquivo:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="tamanhoDoc" class="form-control input-sm"
										placeholder="Tamanho do arquivo">
								</div>
								<label class="col-sm-1 control-label">em MB</label>

							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">Tipo de
									visualização:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="visualizacao">
										<option value="">--</option>
										<option value="0">Somente setor</option>
										<option value="1">Todos setores</option>
									</select>
								</div>
							</div>

							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Cadastrar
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
