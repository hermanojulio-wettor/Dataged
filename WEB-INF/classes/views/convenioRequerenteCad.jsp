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
							<i class="fa fa-fw fa-inbox"></i> Convênio/Cliente <small>Vincular convênio com cliente</small>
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

						<form class="form-horizontal" method="post" id="form-assunto" action="sistema?page=convenio">
							<input type="hidden" name="action" value="salvarCadastroConvenioRequerente">

							<p class="breadcrumb-ged">Dados do cadastro</p>
							
							<!-- <div class="form-group">
								<label class="col-sm-3 control-label">Categoria:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="categoria">
										<option value="">--</option>
										<option value="Saúde">Saúde</option>
										<option value="Educação">Educação</option>
										<option value="Comércio">Comércio</option>
										<option value="Serviços">Serviços</option>
										<option value="Turismo">Turismo</option>
										<option value="Gastronomia">Gastronomia</option>
										<option value="Lazer">Lazer</option>
									</select>
								</div>
							</div> -->

							<div class="form-group">
								<label class="col-sm-3 control-label">Lista de convênio:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm selectpicker" data-live-search="true" name="convenio">
										<option value="">--</option>
										<c:forEach var="convenio" items="${convenioList}">
											<option value="${convenio.idConvenio}">${convenio.categoria} - ${convenio.descConvenio}</option>								
										</c:forEach>
									</select>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Lista de cliente:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm selectpicker" data-live-search="true" name="cliente">
										<option value="">--</option>
										<c:forEach var="cliente" items="${clienteList}">
											<option value="${cliente.idCliente}">${cliente.nome}</option>								
										</c:forEach>
									</select>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Data utilização:</label>
								<div class="col-sm-3">
									<input type="text" name="dataUtilizacao" id="datepicker3"
										class="form-control input-sm" placeholder="DD/MM/AAAA">
								</div>
							</div>
							
							
							<script language="javascript">   
							function k(i) {
								var v = i.value.replace(/\D/g,'');
								v = (v/100).toFixed(2) + '';
								v = v.replace(".", ",");
								v = v.replace(/(\d)(\d{3})(\d{3}),/g, "$1.$2.$3,");
								v = v.replace(/(\d)(\d{3}),/g, "$1.$2,");
								i.value = v;
							}
							</script>  
							
							<div class="form-group">
								<label class="col-sm-3 control-label">Valor R$:</label>
								<div class="col-sm-2">
									<input type="text" name="valor" style='text-transform: uppercase'
										class="form-control input-sm" placeholder="00,00" onkeyup="k(this);" >
								</div>
							</div>

							
							<p class="breadcrumb-ged">Observação</p>
							
							<br>
							<div id="loadModelo">
								<textarea name="obs"></textarea>
							</div>
							<br>
							

							<hr>
							<div class="form-group">
								<div class="col-sm-12 text-center">
									<button class="btn btn-success btn-sm" type="submit">Vincular Convênio</button>
								</div>
							</div>
							
							<br>
							<br>
							<br>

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
