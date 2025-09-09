<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<%@ include file="//includes/head.jsp"%>

<body class="newColor">

	<div id="wrapper-login" class="text-center">
		 <h3>Faça seu login para acessar a Câmara de Ibatiba-ES</h3>
		<br>
		<div id="page-login" class="backbutton-orginal">

			<!--<img src="web-files-new/img/imagem-sem-foto.jpg"
				class="logoLogin img-circle" width="100" height="100" /> -->
			<img src="web-files-new/img/login-camaraES.png" width="235" height="185" />

			<form action="sistema" method="post" id="frmLogin" name="frmLogin">
				<input type="hidden" name="failRedirect" value="/virtualdocs.jsp">
				<input type="hidden" name="page" value="login"> <input
					type="text" class="col-sm-12 input-login text-center"
					placeholder="Email" name="email" id="email" autofocus> <input
					type="password" class="col-sm-12 input-login text-center"
					placeholder="Senha" name="senha" id="senha"> 
					
					
					<input type="text" class="col-sm-12 input-login text-center"
						placeholder="Código" name="captchaRequest"> 
				
					<img src="captcha" style="margin: -10px 0 10px;"/> 

				<c:if test="${not empty msg}">
					<p style="color: #D40000;">${msg}</p>
				</c:if>
				<button type="submit" class="buttonGoogle">Fazer login</button>
			</form>

			<br> <span><a href='javascript: popUpCentralizado("password?action=forgot", 365, 415)'>Esqueci minha senha</a></span> <br>	
			
		</div>
		<!-- /#page-login -->
		<br>
		<p>
			<a href="#" class="footer-login" data-placement="bottom"
				data-hover="tooltip"> <span
				class="">Software desenvolvido por&nbsp</span> <img
				src="web-files-new/img/rodape-detranRR.png" width="80" />
			</a>
		</p>

	</div>
	<!-- /#wrapper -->

	<script src="web-files-new/js/jquery.js"></script>
	<script src="web-files-new/bootstrap/js/bootstrap.min.js"></script>
	<script type="text/javascript" language="javascript">
		$(function() {
			$('[data-hover="tooltip"]').tooltip()
		})
		
		function popUpCentralizado(URL,larg,alt) {

			var esquerda = ((screen.width - larg)/2);
			var topo = ((screen.height - alt)/2);
			var day = new Date();
			var id = day.getTime();
			var tam1 = larg;
			var ext1 = alt;
		
			eval("page" + id + " = window.open(URL, '" + id + "', 'toolbar=0,scrollbars=0,location=0,statusbar=0,menubar=0,resizable=0,width="+tam1+",height="+ext1+",left ="+esquerda+",top ="+topo+"');");

		}
	</script>

</body>

</html>