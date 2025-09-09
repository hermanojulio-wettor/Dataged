<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>

<script type="text/javascript">

$(function() {
	$('#form-certidao').validate({
		errorClass : "invalid",
		rules : {
			nome : {
				required : true
			},
			cbf : {
				required : true
			},
			origem : {
				required : true
			},
			processo : {
				required : true
			},
			artigo : {
				required : true
			},
			data : {
				required : true
			},
			pena : {
				required : true
			}
		},
		messages : {
			nome : "Este campo &eacute; obrigat&oacute;rio",
			cbf : "Este campo &eacute; obrigat&oacute;rio",		
			origem : "Este campo &eacute; obrigat&oacute;rio",
			processo : "Este campo &eacute; obrigat&oacute;rio",
			artigo : "Este campo &eacute; obrigat&oacute;rio",
			data : "Este campo &eacute; obrigat&oacute;rio",
			pena : "Este campo &eacute; obrigat&oacute;rio",
		}
	});
});


</script>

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
							<i class="fa fa-fw fa-inbox"></i> Certidão <small>Cadastro</small>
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

						<form class="form-horizontal" method="post" id="form-certidao" action="sistema?page=certidao">
							<input type="hidden" name="action" value="salvarCadastro">

							<p class="breadcrumb-ged">Dados do cadastro</p>


							<div class="form-group">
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
												$('#cbf-value').val(cbfValue);
											});
										});
									</script>
									
								</div>
								
								<div class="col-sm-4">
									<a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#novoCliente" id="clienteCadAjaxButtonCertidao"> 
										<span class="glyphicon glyphicon-inbox"></span> Novo
									</a>
									&nbsp;&nbsp;&nbsp;
									<a href="sistema?page=certidao&action=cadastrar" class="btn btn-default btn-sm"><span class="glyphicon glyphicon-refresh"></span> Atualizar lista </a>
								
								</div>
								
								
							</div>
							
							<div class="form-group">
								<label class="col-sm-3 control-label">CBF/OUTROS:</label>
								<div class="col-sm-3">
									<input type="text" name="cbf" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="CBF/OUTROS" readonly id="cbf-value">
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-3 control-label">Lista de ORIGEM:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm selectpicker" data-live-search="true" name="origem">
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
										<option value="TJD/TO">TJD - Tocantins</option>
									</select>
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-3 control-label">Processo:</label>
								<div class="col-sm-5">
									<input type="text" name="processo" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="Número processo">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Artigo:</label>
								<div class="col-sm-5">
									<input type="text" name="artigo" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="Artigo">
								</div>
							</div>
							
							
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Data:</label>
								<div class="col-sm-3">
									<input type="text" name="data" id="datepicker1"
										class="form-control input-sm" placeholder="DD/MM/AAAA">
								</div>
							</div>

	
							<div class="form-group">
								<label class="col-sm-3 control-label">Pena:</label>
								<div class="col-sm-5">
									<!-- <input type="text" name="pena" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="Pena"> -->
									<textarea name="pena" class="form-control" rows="3"></textarea>
								</div>
							</div>

							<hr>

							<div class="form-group">
								<div class="col-sm-6 col-sm-offset-3">
									<button class="btn btn-success btn-sm" type="submit">Cadastrar Certidão</button>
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
	
	<div class="modal fade" id="novoCliente" tabindex="-1" role="dialog"
		aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<span class="fa fa-inbox"></span> Novo Cliente
					</h4>
				</div>
				<div class="modal-body" id="clienteCadAjax"></div>
			</div>
		</div>

	</div>

</body>

</html>
