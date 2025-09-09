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
							<i class="fa fa-fw fa-inbox"></i> Arquivo Físico <small>Cadastro</small>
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
					
					<div class="col-sm-13">

						<ol class="breadcrumb">
							<li><a href="sistema?page=arquivoFisico&action=listar">Listar arquivos físicos</a></li>
						</ol>

						<form class="form-horizontal" method="post"
							id="form-arquivoFisico" action="sistema?page=arquivoFisico">
							<input type="hidden" name="action" value="salvarCadastro">

							<p class="breadcrumb-ged">Dados do cadastro</p>			
							 

							<div class="form-group">
								<label class="col-sm-2 control-label">Caixa:</label>
								<div class="col-sm-3">
									<input type="text" name="caixa" id="caixaAjax"
										style='text-transform: uppercase'
										class="form-control input-sm" placeholder="Caixa">																				
								</div>
											
								<label class="col-sm-1 col-xs-9"><button type="button"
										id="gerarCaixa" class="btn btn-default btn-sm">Gerar
										Caixa</button></label>
								 
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Documento:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="documento" class="form-control input-sm"
										placeholder="Documento">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Rua:</label>
								<div class="col-sm-2">
									<input type="text" style='text-transform: uppercase'
										name="rua" class="form-control input-sm" placeholder="Rua">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Organizador:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="conferente">
										<option value="">--</option>
										<c:forEach var="list" items="${usuList}">
											<option value="${list.idUsuario}">${list.usuario}</option>
										</c:forEach>
									</select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Data:</label>
								<div class="col-sm-2">
									<input type="text" id="datepicker1"
										class="form-control input-sm" name="dataOrg"
										placeholder="DD/MM/AAAA">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Quantidade:</label>
								<div class="col-sm-2">
									<input type="text" style='text-transform: uppercase'
										name="quantidade" class="form-control input-sm"
										placeholder="Quantidade">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Pilha/Palete:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="palete" class="form-control input-sm"
										placeholder="Pilha/Palete">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Andar:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="andar" class="form-control input-sm"
										placeholder="Andar">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Bloco:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="bloco" class="form-control input-sm"
										placeholder="Bloco">
								</div>
							</div>

							<p class="breadcrumb-ged">Ocorrência</p>
							<textarea name="ocorrencia"></textarea>


							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success btn-sm" type="submit">Cadastrar
										Arquivo Físico</button>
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

	<%@ include file="//includes/scriptText.jsp"%>

</body>

</html>
