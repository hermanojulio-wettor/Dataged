<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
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

				<!-- Page Heading -->
				 <div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<img src="web-files-new/img/timbrado-default.png" width=300>
							<!-- <b class="pull-right">Etapa 1/2</b> -->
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

						<form class="form-horizontal" method="post" id="form-peticionamento"
							action="peticionamento-wettor">
							<input type="hidden" name="action" value="salvarCadastro">

							<p class="breadcrumb-ged">Dados do serviço</p>					
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Qual tipo de serviço:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm" name="assunto"
										id="prioridade">
										<option value="">--Selecione--</option>
										<c:forEach var="assunto" items="${assuntoList}">
											<option value="${assunto.idAssunto}">${assunto.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>		

							<div class="form-group">
								<label class="col-sm-2 control-label">Nome:</label>
								<div class="col-sm-5">
									<p id="loading" style="display: none;"></p>
									<input type="text" style='text-transform: uppercase'
										id="nomeRequerente" name="nome" value="${nome}" class="form-control input-sm"
										placeholder="NOME EMPRESA" > 
										<input type="hidden" id="nomeRequerenteHidden" name="representante">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: lowercase' name="email" value="${email}"
										class="form-control input-sm" placeholder="Email">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Telefone:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: lowercase' name="telefone" value="${telefone}"
										class="form-control input-sm" placeholder="Telefone">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Nome marca:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="nomeRequerenteMarca" name="nomeMarca" class="form-control input-sm"
										placeholder="NOME MARCA" > 
								</div>
							</div>								   
							
							<hr>
							
							<div class="form-group">
								<div id="load" class="col-sm-6">									
									<div class="g-recaptcha" data-sitekey="6Lek28wUAAAAAJHmR90qxUdLLxAW4jskbHK4HkZS"></div>
								</div>
							</div>
							
							<div class="form-group">
								<div class="col-sm-6">
									<button class="btn btn-success btn-lg" type="submit" id="enviarPeticionamento" >Próximo
										</button>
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

	<%@ include file="//includes/scriptText.jsp"%>


	<script type="text/javascript">
	
		$(document).ready(function() {
			
			$("#cpfCnpj").bind("keyup blur focus", function(e) {
				e.preventDefault();
				var expre = /[^\d]/g;
				$(this).val($(this).val().replace(expre, ''));
			});
			
		});	
	
		$(document).on('click', '#enviarPeticionamento', function() {
						
			$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Carregando...</b>";
			//$("#load").html($loading);
			//$("#enviarPeticionamento").attr("disabled", "disabled");
			
			//$("#enviarPeticionamento").hide();
			//$("#enviarPeticionamento").fadeIn();
			//$("#enviarPeticionamento").html($loading);
						
			
		});
	</script>
	<script src="https://www.google.com/recaptcha/api.js" async defer></script>

</body>

</html>
