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
							<i class="fa fa-fw fa-inbox"></i> Certidão <small>Consulta completa</small>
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

						<form class="form-horizontal" method="post" id="form-certidao-consultar" action="sistema?page=certidao">
							<input type="hidden" name="action" value="listarConsultarCertidaoCompleta">

							<p class="breadcrumb-ged">Dados para consultar</p>

							<div class="form-group">
								<label class="col-sm-3 control-label">CBF/OUTROS:</label>
								<div class="col-sm-5">
									<input type="text" name="cbf" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="CBF/OUTROS" id="cbf">
								</div>
							</div>
							
							
							<script type="text/javascript">
								$(document).ready(function() {
									
									$(function() {
										$('#form-certidao-consultar').validate({
											errorClass : "invalid",
											rules : {
												cbf : {
													required : true
												}
											},
											messages : {
												cbf : "Este campo &eacute; obrigat&oacute;rio",
											}
										});
									});
									
									
									$('#selectChange').on('change', function() {
										/* alert( this.value ); */
										/* myfunction(this.value) */
									});
									
									$('#cbf').focusout(function() {
										/* alert($('#cbf').val()) */
										myfunction($('#cbf').val())
									});
									
									$('#btnSelect').click(function() {
										$('#nomeRequerente').hide();
										$('#btnRequerente').hide();
										$('#myselect').show();
							
									});
									
									function myfunction(param){
										$.ajax({
											url : 'ajax',
											data : {
												consultaCpfCnpj : param
											},
											success : function(dados) {
												
												var str1 = dados;
												var str2 = "Não encontrado";
												if(str1.indexOf(str2) != -1){
													
													/* alert("Não encontrado"); */
													$('#nomeRequerente').hide();
													$('#btnRequerente').hide();
													$('#myselect').show();
													$('#cbf').val('');
													
												}else{
													
													/* alert("Encontrado: "+ dados); */
													$('#inputNomeRequerente').val(dados);
													$('#nomeRequerente').show();
													$('#btnRequerente').show();
													$('#myselect').hide();
													$('#cbf').val(param);
												}
											}
										});
									}
									
									
									$(document).ready(function() {
										$(document).on('change', '#selectChange', function() {
											var cbfValue = $(this).find(":selected").data('cbf')
											var nomeValue = $(this).find(":selected").data('value')
											
											//alert("Nome data: "+ nomeValue);
											
											$('#cbf').val(cbfValue);
											$('#inputNomeRequerente').val(nomeValue);
										});
									});
									
								});
							</script>
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Nome:</label>
								
								<style>
								.bootstrap-select.btn-group .dropdown-menu {
									 max-width: 100% !important;
								}
								</style>
								
								
								<div class="col-sm-5" id="myselect">
									<select class="form-control selectpicker" data-live-search="true" name="nomeTeste" id="selectChange" style="width: 150px;">
										<option value="">--</option>
										<c:forEach var="cliente" items="${clienteList}">
											<option value="${cliente.nome}" data-cbf="${cliente.cpfCnpj}"  data-value="${cliente.nome}">
											${cliente.nome}
											<%-- ${fn:substring(cliente.nome,0,30)} --%>
											</option>
										</c:forEach>
									</select>
								</div>
								<div class="col-sm-5" id="nomeCliente" style="display: none;">
									<input type="text" name="nome" style="text-transform: uppercase;"
										class="form-control input-sm" placeholder="Nome" readonly="readonly" value="" id="inputNomeRequerente">
								</div>
								<div class="col-sm-2" id="btnCliente" style="display: none;">
									<span class="btn btn-success btn-sm" id="btnSelect">Selecionar nome</span>
								</div>
								
							</div>
							
							
							
							<%-- <div class="form-group">
								<label class="col-sm-3 control-label">Lista de pessoas:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm selectpicker" data-live-search="true" name="nome" id="mySelect">
										<option value="">--</option>
										<c:forEach var="cliente" items="${clienteList}">
											<option value="${cliente.idCliente}" data-cbf="${cliente.cpfCnpj}">${cliente.nome}</option>								
										</c:forEach>
									</select>
									
									<script type="text/javascript">
										$(document).ready(function() {
											$(document).on('change', '#mySelect', function() {
												var cbfValue = $(this).find(":selected").data('cbf')
												$('#cbf').val(cbfValue);
											});
										});
									</script>
									
								</div>
								
								<div class="col-sm-4">
									<a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#novoRequerente" id="clienteCadAjaxButtonCertidao"> 
										<span class="glyphicon glyphicon-inbox"></span> Novo
									</a>
									&nbsp;&nbsp;&nbsp;
									<a href="sistema?page=certidao&action=cadastrar" class="btn btn-default btn-sm"><span class="glyphicon glyphicon-refresh"></span> Atualizar lista </a>
								
								</div>
							</div> --%>
							
							


							<div class="form-group">
								<label class="col-sm-3 control-label">Lista de ORIGEM:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm selectpicker" data-live-search="true" name="origem">
									
									
									<c:if test="${usuarioSessao.orgaoEmpresa==54}">
										<option value="TJD/CE">TJD - Ceará</option>
									</c:if>
									
									<c:if test="${usuarioSessao.orgaoEmpresa==100}">
										<option value="TJD/AM">TJD - Amazonas</option>
									</c:if>
									
										<!-- <option value="GERAL">GERAL - Consultar em todos TJDs e STJD</option>
										<option value="">--</option>
										<option value="STJD">STJD - Superior Tribunal de Justiça Despostiva</option>
										<option value="TJD/AC">TJD - Acre</option>
										<option value="TJD/AL">TJD - Alagoas</option>
										<option value="TJD/AP">TJD - Amapá</option>
										<option value="TJD/AM">TJD - Amazonas</option>
										<option value="TJD/BA">TJD - Bahia</option>
										<option value="TJD/CE">TJD - Ceará</option>
										<option value="TJD/DF">TJD - Distrito Federal</option>
										<option value="TJD/ES">TJD - Espírito Santo</option>
										<option value="TJD/GO">TJD - Goiás</option>
										<option value="TJD/MA">TJD - Maranhão</option>
										<option value="TJD/MT">TJD - Mato Grosso</option>
										<option value="TJD/MS">TJD - Mato Grosso do Sul</option>
										<option value="TJD/MG">TJD - Minas Gerais</option>
										<option value="TJD/PA">TJD - Pará</option>
										<option value="TJD/PB">TJD - Paraíba</option>
										<option value="TJD/PR">TJD - Paraná</option>
										<option value="TJD/PE">TJD - Pernambuco</option>
										<option value="TJD/PI">TJD - Piauí</option>
										<option value="TJD/RJ">TJD - Rio de Janeiro</option>
										<option value="TJD/RN">TJD - Rio Grande do Norte</option>
										<option value="TJD/RS">TJD - Rio Grande do Sul</option>
										<option value="TJD/RO">TJD - Rondônia</option>
										<option value="TJD/RR">TJD - Roraima</option>
										<option value="TJD/SC">TJD - Santa Catarina</option>
										<option value="TJD/SP">TJD - São Paulo</option>
										<option value="TJD/SE">TJD - Sergipe</option>
										<option value="TJD/TO">TJD - Tocantins</option> -->
									</select>
								</div>
							</div>



							

							<hr>
							
							<div class="form-group">
								<div class="col-sm-6 col-sm-offset-3">
									<button class="btn btn-success btn-sm" type="submit">Consultar certidão</button>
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
