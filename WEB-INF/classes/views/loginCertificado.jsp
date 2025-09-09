<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<%@ include file="//includes/head.jsp"%>
<script>
	/*<![CDATA[*/
	var _webPkiLicense = '';
	var _restPkiEndpoint = '';
	/*]]>*/
</script>
<script type="text/javascript">
function addAlert(type, message) {

	// Limit message size.
	var MESSAGE_LIMIT = 280;
	if (message.length > MESSAGE_LIMIT) {
		message = message.substring(0, MESSAGE_LIMIT);
		message += '...';
	}
	document.getElementById('messagesPanel').innerHTML = (
		'<div>' +
		'<p style="color: #D40000;">' + message + '</p></div>');
}
</script>
</head>
<body class="newColor">

	<script src="web-files-new/js/jquery.min.js"></script>
	<script src="web-files-new/js/jquery.blockUI.js"></script>

	<div>
		<div id="wrapper-login" class="text-center">

			<div id="page-login" class="backbutton-orginal">
				
				<img src="web-files-new/img/logomarcas/logotipo-default.png" width="200" />

				<form id="signInForm" action="authenticate" method="POST">
					<!-- Render the token in a hidden input field. -->
					<input type="hidden" id="tokenField" name="token" value="${token}" />
					<input type="hidden" id="action" name="action" value="validate" />

					<!--
				Render a select (combo box) to list the user's certificates. For now it will be empty,
				we'll populate it later on (see signature-form.js).
			-->
					<div class="form-group">
						<label for="certificateSelect">Choose a certificate</label> <select
							id="certificateSelect" class="col-sm-12 text-center"></select>
					</div>
					
					<p>&nbsp;</p>
					<p>&nbsp;</p>

					<!--
				Action buttons. Notice that the "Sign In" button is NOT a submit button. When the user
				clicks the button, we must first use the Web PKI component to perform the client-side
				computation necessary and only when that computation is finished we'll submit the form
				programmatically (see signature-form.js).
			-->
					<div class="form-group">
						<c:if test="${not empty error}">
							<p style="color: #D40000;">${error}</p>
						</c:if>
						<button id="signInButton" type="button" class="buttonGoogle">
							Sign In</button>
						<br>
						<br>
						<button id="refreshButton" type="button" class="buttonGoogle"
							style="background-color: grey">Atualizar Certificados</button>
					</div>

				</form>
					<div class="form-group">
						<div id="messagesPanel"></div>
					</div>
					<span><a href='/dataged_nuvem/index.jsp'>
					Retornar ao login normal</a></span>
			</div>
			<p>
			<br>
			<a href="https://www.dataged.com/" class="footer-login" data-placement="bottom"
				data-hover="tooltip" title="Ir para o site www.dataged.com"> <span
				class="">Software desenvolvido por&nbsp</span> <img
				src="web-files-new/img/rodape-default.png" width="80" />
			</a>
		</p>
		</div>
	</div>
	<div  style="
visibility:visible;
  left: 0;
  bottom: 0;
  width: 100%;
  text-align: center;
  margin-bottom: 0px;
    margin-left: 16px;">
	Os dados que você envia pelo DataGED são tratados de forma confidencial e nunca serão divulgados a terceiros. Nunca enviamos notícias sobre produtos e anúncios importantes. <br>O DataGED armazena dados como cookies para habilitar a funcionalidade necessária, incluindo análises, segmentação e personalização.<br>
o DataGED é protegido pelo reCAPTCHA e são aplicáveis a Política de Privacidade e os Termos de Serviço do Google.
	</div>

	<!--
	The file below contains the JS lib for accessing the Web PKI component. For more
	information, see: https://webpki.lacunasoftware.com/#/Documentation
-->
	<script type="text/javascript"
		src="https://cdn.lacunasoftware.com/libs/web-pki/lacuna-web-pki-2.13.0.min.js"></script>

	<!--
	The file below contains the necessary calls to the Web component. Once the necessary
	computations have been done, the javascript code will submit our form.
-->
	<script src="web-files-new/js/signature-form.js"></script>

	<script type="text/javascript">
		$(document).ready(function() {
			// Once the page is ready, we call the init() function on the javascript code
			// (see signature-form.js).
			signatureForm.init({
				form : $('#signInForm'), // The form that should be submitted when the operation is complete.
				certificateSelect : $('#certificateSelect'), // The <select> element (combo box) to list the certificates.
				refreshButton : $('#refreshButton'), // The "refresh" button.
				signButton : $('#signInButton'), // The button that initiates the operation.
				token : [ [ '${token}' ] ]
			// The token acquired from REST PKI.
			});
		});
	</script>

</body>
</html>
