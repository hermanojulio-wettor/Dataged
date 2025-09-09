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

<body style="background: #fff;">
	<div id="wrapper">

		<div class="container-fluid">


			<div class="form-horizontal">

				<div class="col-sm-6" style="margin: 0 auto; float: none;">
					<br>
					<div class="breadcrumb-ged">
						<p class="text-center">
							<img src="web-files-new/img/login-default.png" width="150" />
						</p>
						<p class="text-center">
							<b>VALIDAÇÃO DIGITAL</b>
						</p>
					</div>

					<!-- <div class="form-group text-center">
						<form method="post" action="requerimentoexterno?action=true">
							<div class="col-sm-12">
								<h2>Solicitar Certidão Negativa</h2>
								<button class="btn btn-primary" type="submit"
									style="padding: 20px 30px; font-size: 15px;">Solicitar</button>
							</div>
						</form>
					</div> -->

					<hr>

					<div class="form-group text-center">
						<form method="post" action="validacao?action=validar">
							<div class="col-sm-12">
								<h2>Validação Digital</h2>
								<input type="text" name="validacao"
									class="form-control text-center"
									placeholder="Insira o Código verificador"><br>

								<c:if test="${not empty erro}">
									<p style="color: red;">${erro}</p>
								</c:if>

								<c:if test="${not empty msg}">
									<p style="color: #D40000;">${msg}</p>
								</c:if>


								<%--<input type="text" class="input-login text-center"
									placeholder="Insira o Captcha" name="captchaRequest"
									style="margin-top: -3px; margin: 0 auto;"> &nbsp&nbsp&nbsp <img
									src="captcha" />--%>

								<br>

								<div class="g-recaptcha" style="margin: 0 auto; width: 304px;"
									 data-sitekey="6Lek28wUAAAAAJHmR90qxUdLLxAW4jskbHK4HkZS"></div>


								<br>

								<button class="btn btn-primary" type="submit">Validar</button>
							</div>
						</form>
					</div>

					

				</div>

			</div>


		</div>
		<!-- /.container-fluid -->

	</div>
	<!-- /#wrapper -->

	<script src="https://www.google.com/recaptcha/api.js" async defer></script>


</body>

</html>
