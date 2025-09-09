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
							<b>ASSINATURA DIGITAL</b>
						</p>
					</div>

					<hr>

					<c:choose>
						<c:when test="${not empty msg}">
							<div class="form-group text-center">
								<div class="col-sm-12">
									<h2 style="color: mediumseagreen;">${msg}</h2>
									<c:if test="${not empty dwnld}">
										<a href="SELO-VALIDADO?path=${dwnld}&load=true">
										Clique aqui para baixar sua versão do documento.</a>
									</c:if>
								</div>
							</div>
						</c:when>
						<c:otherwise>
							<div class="form-group text-center">
								<form method="post" action="setar-selo?action=validar">

									<input type="hidden" name="dataFile" value="${dataFile}">
									<input type="hidden" name="dataProcesso"
										value="${dataProcesso}">

									<div class="col-sm-12">
										<h2>Assinar digitalmente como:</h2>
										<input type="text" name="dataUser"
											class="form-control text-center" value="${dataUser}" readonly><br>

										<label>Nome</label>
										<input type="text" name="nome" 
										class="form-control text-center" required><br>
										<label>CPF</label>
										<input type="text" name="cpfCnpj" 
										class="form-control text-center" required><br>
										<c:if test="${not empty erro}">
											<p style="color: indianred;">
												<b>${erro}</b>
											</p>
										</c:if>

										<br>

										<div class="g-recaptcha" style="margin: 0 auto; width: 304px;"
											data-sitekey="6Lek28wUAAAAAJHmR90qxUdLLxAW4jskbHK4HkZS"></div>

										<br>

										<button class="btn btn-primary" type="submit">Assinar</button>
									</div>
								</form>
							</div>
						</c:otherwise>
					</c:choose>

				</div>

			</div>

		</div>
		<!-- /.container-fluid -->

	</div>
	<!-- /#wrapper -->

	<script src="https://www.google.com/recaptcha/api.js" async defer></script>


</body>

</html>
