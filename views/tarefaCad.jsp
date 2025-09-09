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
							<i class="fa fa-fw fa-inbox"></i> Tarefa <small>Cadastro</small>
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

						<form class="form-horizontal" method="post" id="form-tarefa"
							action="sistema?page=eventoTarefa">
							<input type="hidden" name="action" value="salvarCadastrarTarefa">

							<p class="breadcrumb-ged">Dados do cadastro</p>

							<!-- <div class="form-group">
								<label class="col-sm-2 control-label">Empresa:</label>
								<div class="col-sm-5">
									<input type="text" name="descricao"
										style='text-transform: uppercase'
										class="form-control input-sm">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Usuário:</label>
								<div class="col-sm-5">
									<input type="text" name="descricao"
										style='text-transform: uppercase'
										class="form-control input-sm">
								</div>
							</div> -->
							
							
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Evento:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="evento">
										<option value="">--</option>
										<c:forEach var="evento" items="${eventos}">
        									<option value="${evento.id}">${evento.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Data:</label>
								<div class="col-sm-3">
									<input type="datetime-local" name="dataHora" class="form-control input-sm">
								</div>
							</div>
							
							<div class="form-group">
								<script>
									$(document).on('focusout', '#getDoc', function() {
										$varValue = $(this).val();
										$.ajax({
											url : 'ajax',
											data : {
												getProcesso : $varValue
											},
											success : function(dados) {
												$('#retornoProcesso').html(dados);
											}
										});
									});
								</script>
								<label class="col-sm-2 control-label">Documento:</label>
								<div class="col-sm-5">
									<input type="text" name="documento" id="getDoc" class="form-control input-sm">
									<!-- 
										***** ATENCAO O NUMPRO É RENDERIZADO PELO AJAX
									-->
									<div id="retornoProcesso" style="margin: 10px 0; border: 1px dashed #ccc; padding: 10px 10px;">Informe o documento acima.
									<input type='hidden' name='numpro' value='0'></div>
									<div class="errorTxt" id="err" name="err"></div>
								</div>
							</div>
							
							<div class="form-group">
								<script>
									$(document).on('change', '#localUsers', function() {
										$varValue = $(this).val();
										$.ajax({
											url : 'ajax',
											data : {
												getUsersByLocal : $varValue
											},
											success : function(dados) {
												$('#retornoUsuarios').html(dados);
											}
										});
									});
								</script>
							
								<label class="col-sm-2 control-label">Local:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="local" id="localUsers">
										<option value="">--</option>
										<c:forEach var="slList" items="${setorLocalList}">
        									<option value="${slList.idSL}">${slList.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Usuários:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="usuarios" id="retornoUsuarios">
										<option value="">Selecione o local</option>
									</select>
								</div>
							</div>
							
							<hr>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Título:</label>
								<div class="col-sm-5">
									<input type="text" name="titulo"
										style='text-transform: uppercase'
										class="form-control input-sm">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Nota:</label>
								<div class="col-sm-10">
									<textarea name="nota"></textarea>
								</div>
							</div>
							
							
							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-sm-offset-2">
									<button class="btn btn-success btn-sm" type="submit">Cadastrar</button>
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

	<script>
	$(function() {
		$('#form-tarefa').validate({
			ignore: "",
			errorClass : "invalid",
			rules : {
				evento : {
					required:true
				},
				dataHora : {
					required:true
				},
				documento : {
					required:true
				},
				local : {
					required:true
				},
				usuarios : {
					required:true
				},
				titulo : {
					required:true
				},
				numpro : {
					number:true,
		            min:1,
		            required:true
				}
			},
			messages : {
				evento : "Esse campo é obrigatório.",
				dataHora : "Esse campo é obrigatório.",
				documento : "Esse campo é obrigatório.",
				local : "Esse campo é obrigatório.",
				usuarios : "Esse campo é obrigatório.",
				titulo : "Esse campo é obrigatório.",
				numpro : "Documento digitado não existe."
			},
			errorPlacement: function(error, element) {
				if (element.attr("name") === 'numpro'){
					error.insertAfter($("#err"));
				} else {
			    	error.insertAfter(element);
				}
			},
		});
	});
	</script>

</body>

</html>
