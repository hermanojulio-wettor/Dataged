<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<!-- Adicionado novo link do Detran-RR -->

<%@ include file="//includes/head.jsp"%>

<body class="newColor">

	<div id="wrapper-login" class="text-center">
		 <h3>Faça seu login para acessar <br/> DETRAN-DOCS</h3>
		<br>
		<div id="page-login" class="backbutton-orginal">

			<!--<img src="web-files-new/img/imagem-sem-foto.jpg"
				class="logoLogin img-circle" width="100" height="100" /> -->
			<img src="web-files-new/img/login-detranRR.png" width="265" />

			<form action="sistema" method="post" id="frmLogin" name="frmLogin">
				<input type="hidden" name="failRedirect" value="/detran.jsp">
				<input type="hidden" name="page" value="login"> <input
					type="text" class="col-sm-12 input-login text-center"
					placeholder="Email" name="email" id="email" autofocus> <input
					type="password" class="col-sm-12 input-login text-center"
					placeholder="Senha" name="senha" id="senha"> 
				
					<div class="g-recaptcha"
					data-sitekey="6Lek28wUAAAAAJHmR90qxUdLLxAW4jskbHK4HkZS"></div>
					<p>&nbsp;</p>
					<p>&nbsp;</p>
					<p>&nbsp;</p>

				<c:if test="${not empty msg}">
					<p style="color: #D40000;">${msg}</p>
				</c:if>
				<button type="submit" class="buttonGoogle">Fazer login</button>
			</form>

			<br> <span><a href='#' id="getPage" data-toggle="modal"
				data-target="#modalMail">Esqueci minha senha</a></span> <br>	
				
			<div class="modal fade" id="modalMail" tabindex="-1" role="dialog"
				aria-labelledby="modalLabel" aria-hidden="true">
				<div class="modal-dialog" role="document">
					<div class="modal-content">
						<div class="modal-header">
							<button type="button" class="close" data-dismiss="modal"
								aria-label="Close">
								<span aria-hidden="true">&times;</span>
							</button>
							<h4 class="modal-title" id="modalLabel">Recuperação de senha</h4>
						</div>

						<div class="modal-body">
							<div id="dadosRecebidos">Carregando...</div>
						</div>

						<div class="modal-footer" style="display: flow-root;">
							<button type="button" class="btn btn-default"
								data-dismiss="modal">Fechar</button>
						</div>
					</div>
				</div>
			</div>	
			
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
	<script src="https://www.google.com/recaptcha/api.js" async defer></script>
	<script>
		$(document).ready(function() {
			$('#getPage').click(function() {
				$.ajax({
					url : 'password',
					data : {
						action : "forgot"
					},
					success : function(dados) {
						$('#dadosRecebidos').html(dados);
					}
				});
			});
		});
	</script>

</body>

</html>