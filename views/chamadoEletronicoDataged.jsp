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

		<nav class="navbar navbar-static-top"> <img
			src="web-files-new/img/login-default.png" width="200"
			style="margin: 20px 30px 0;" /> </nav>

		<div id="page-wrapper2">


			<div class="container-fluid">

				<!-- Page Heading -->
				<div class="row">
					<div class="col-sm-12 text-center">
						<h3 class="page-header">
							Gerenciamento de chamado técnico
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

					<c:if test="${not empty mensagem}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">${mensagem}</p>
						</div>
					</c:if>

					<div class="col-sm-12">
					
					<div class="col-sm-12 text-center">
						<a href="peticionamentodataged?action=cadastrar&cnpj=${cnpj}&nome=${nome}&email=${email}&setor=${setor}"
						 class="btn btn-primary btn-lg" >CRIAR CHAMADO TÉCNICO</a>
					</div>
					<br>
					<br>
					<br>
					<br>
					<div class="col-sm-12 text-center">
						<a href="peticionamentodataged?action=visualizar-chamados&cnpj=${cnpj}&nome=${nome}&email=${email}&setor=${setor}"
						 class="btn btn-primary btn-lg" >VISUALIZAR CHAMADOS CRIADOS</a>
					</div>
					<br>
					<br>
					<br>
					<br>
					
					<div class="col-sm-12 text-center">
						<a href="peticionamentodataged?action=visualizar-chamados&cnpj=${cnpj}&nome=${nome}&email=${email}&setor=${setor}&arquivado=true"
						 class="btn btn-primary btn-lg" >VISUALIZAR CHAMADOS ARQUIVADOS</a>
					</div>
					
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
