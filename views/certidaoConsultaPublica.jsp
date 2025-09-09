<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
</head>

<body>

	<div id="wrapper">


		<div id="page-wrapper2">

			<div class="container-fluid">

				<div class="row">
				
					<div class="col-lg-12">
						<h3 class="page-header">
							<img src="web-files-new/img/login-default.png" height="50">
						</h3>
					</div>




						<div class="col-sm-12 form-horizontal">

							<p class="breadcrumb-ged">Dados para consulta</p>


							<div class="form-group">
								<label class="col-sm-3 control-label">Nome da pessoa:</label>
								<div class="col-sm-5">
									<%-- <select class="form-control input-sm selectpicker" data-live-search="true" name="nome" id="myselect">
										<option value="">--</option>
										<c:forEach var="cliente" items="${clienteList}">
											<option value="${cliente.idCliente}">${cliente.nome}</option>
										</c:forEach>
									</select> --%>
									
									<input type="text" name="nome" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="Nome completo" id="nome" readonly>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-3 control-label">CBF/OUTROS:</label>
								<div class="col-sm-5">
									<input type="text" name="cbf" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="CBF/OUTROS" id="cbf">
								</div>
							</div>

							<hr>

							<div class="form-group">
								<div class="col-sm-6 col-sm-offset-3">
									<script type="text/javascript">
										$(document).ready(function() {
											$(document).on('click', '#printNegativaCertidao', function() {
												if($( "#cbf" ).val() == ""){
													alert("É necessário preencher todos os campos.");
												}else if($( "#cbf" ).val() != "" && $( "#nome" ).val() == ""){
													alert("Não foi encontrado nome vinculado ao CBF/CPF indicado.");
												}else{
													$.ajax({
														url : 'ajax',
														data : {
															certidaoNegativaPrint : "true",
															certidaoNome :$( "#nome" ).val(),
															certidaoCbf : $( "#cbf" ).val(),
															certidaoTribunal : "${origemConsulta}",
															tribunal : "${tribunal}"
														},
														success : function(dados) {
															$('#certidaoNegativaGerada').html(dados);
														}
													});
												}
											});
										});
										
										$('#cbf').on('input',function() {
											if($( "#cbf" ).val() != ""){
												myfunction($('#cbf').val())
											} else {
												$('#nome').val("");
											}
										});
										
										function myfunction(param){
											$.ajax({
												url : 'ajax',
												data : {
													consultaCpfCnpjLink : param,
													orgaoLink : "${origemConsulta}"
												},
												success : function(dados) {
													
													var str1 = dados;
													var str2 = "Não encontrado";
													if(str1.indexOf(str2) != -1){
														$('#nome').val("");
													}else{
														$('#nome').val(dados);
														$('#cbf').val(param);
													}
												}
											});
										}
									</script>
									<button class="btn btn-success btn-sm" type="button" id="printNegativaCertidao">Consultar certidão</button>
								</div>
							</div>

						</div>

				
						<div class="col-sm-12" >
						<hr>
						<div style="border: 1px dashed #ccc; width: 930px; margin: 0 auto; padding: 20px 20px;">
						<div id="certidaoNegativaGerada"> <p class="text-center">Informe todos os dados para gerar a certidão.</p> </div>
						</div>
						<br>
						<br>
						<br>
						
						</div>



				</div>


			</div>

		</div>

	</div>


</body>

</html>
