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
							<b class="pull-right">Etapa 2/3</b>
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
							<input type="hidden" name="action" value="cadastrar3">

							<p class="breadcrumb-ged">Para continuarmos precisamos de algumas informações.</p>				
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Como você gostaria de ser chamado?</label>
								<div class="col-sm-5">
									<input type="text" name="nome" class="form-control input-sm"/>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Qual seu melhor número de contato?</label>
								<div class="col-sm-5">
									<input type="tel" name="numero" class="form-control input-sm"/>
								</div>
							</div>	
							<div class="form-group">
								<label class="col-sm-2 control-label">Qual seu melhor e-mail?</label>
								<div class="col-sm-5">
									<input type="text" name="email" class="form-control input-sm"/>
								</div>
							</div>	
							<div class="form-group">
								<label class="col-sm-2 control-label">Qual a sua Marca?</label>
								<div class="col-sm-5">
									<input type="text"  name="marca" class="form-control input-sm"/>
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Como você quer que seja nosso primeiro contato?</label>
								<div class="col-sm-5">
									<input type="radio" id="html" name="contato" value="Ligação">
									<label for="html">Ligação</label><br>
									<input type="radio" id="css" name="contato" value="WhatsApp">
									<label for="css">WhatsApp</label><br>
									<input type="radio" id="javascript" name="contato" value="E-mail">
									<label for="javascript">E-mail</label>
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

</body>

</html>
	