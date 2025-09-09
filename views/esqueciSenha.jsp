<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>




<div class="col-sm-12">

	<div class="col-sm-12">

		<c:if test="${not empty mensagem}">
			<div class="col-sm-12">
				<div class="col-sm-12"
					style="background-color: green; color: #fff; margin: 10px 0; padding: 10px 0;">${mensagem}</div>
			</div>
		</c:if>
		<c:if test="${not empty mensagemErro}">
			<div class="col-sm-12">
				<div class="col-sm-12"
					style="background-color: red; color: #fff; margin: 10px 0; padding: 10px 0;">${mensagemErro}</div>
			</div>
		</c:if>


		<h4>Informe seu email</h4>


		<div class="form-group">
			<div class="col-sm-12">
				<input type="text" class="form-control" id="emailCadastrado"
					style="text-transform: lowercase; text-align: center;" name="email"
					autofocus>
			</div>
		</div>

		<br> <br>

		<button class='btn btn-primary' id='getPass'>Recuperar senha</button>
		<br> <br> <br>

	</div>


	<script src="web-files-new/js/jquery.js"></script>
	<script>
		$(document).ready(function() {
			$('#getPass').click(function() {
				$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Carregando...</b>";
				$.ajax({
					url : 'password',
					data : {
						action : "send",
						email : $('#emailCadastrado').val()
					},
					beforeSend : function() {
						$("#dadosRecebidos").html($loading);
					},
					success : function(dados) {
						$('#dadosRecebidos').html(dados);
					}
				});
			});
		});
	</script>


</div>


