<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<script type="text/javascript">
$(document).ready(function() {
	$('#enviarEmailAjax').click(function() {

		/* alert("teste: "+ $('#destinatarioEmailAjax').val()) */
		
		var new_value = $('#destinatarioEmailAjax').val();
		if (new_value == "") {
			$('#destinatarioEmailAjax').val('Insira um email');
			$('#destinatarioEmailAjax').css("border-color", "#ff5f5f");
		} else {
			$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Enviando email...</b>";
			$.ajax({
				
				url : 'email',
				data : {
					sendMailParecer : $('#destinatarioEmailAjax').val(),
					processoMail : "${processo}",
					parecer : "${parecer.numParecer}",
					textMail : CKEDITOR.instances.textoEmailParecer.getData()
				},
				beforeSend : function() {
					$("#corpoEmail").hide();
					$("#returnSendMail").fadeIn();
					$("#returnSendMail").html($loading);
				},
				success : function(dados) {
					$('#corpoEmail').hide();
					$('#returnSendMail').fadeIn();
					$('#returnSendMail').html(dados);
				}
			});
		}

	});
	$(document).on('click', '#selectModeloEmailParecer', function() {
		$varNumPro = $(this).data('value');
		$.ajax({
			url : 'ajax',
			data : {
				modelo : $('#modeloEmailParecer').val(),
				numberPro : ${numPro},
				ajaxEmail : true
			},
			success : function(dados) {
				dados = dados.replace("name=\"texto\" id=\"texto\"","name=\"textoEmailParecer\" id=\"textoEmailParecer\"")
				$("#loadModeloTextoEmailParecer").html(dados);
			}
		});
	});
});

</script>

<div class="modal-header">
	<button type="button" class="close" data-dismiss="modal"
		aria-label="Close">
		<span aria-hidden="true">&times;</span>
	</button>
	<h4 class="modal-title">
		Enviar email do parecer: <b>${processo}</b>
	</h4>
</div>
<div class="modal-body">
	<div id="returnSendMail" class="text-center" style="display: none"></div>
	<div id="corpoEmail">


		<div class="form-horizontal" id="form-email">
			<p class="breadcrumb-ged">Informações para envio</p>

			<div class="col-sm-12">

				<div class="form-group">
					<label class="col-sm-1 text-right">De:</label>
					<div class="col-sm-11">
						<b>${remetente}&nbsp</b>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-1 text-right control-label">Para:</label>
					<div class="col-sm-11">
						<input type="text" style="text-transform: lowercase;"
							name="destinatarioEmailAjax" id="destinatarioEmailAjax"
							class="form-control input-sm" value="${email}">
							<small style="font-weight: bold;">Para enviar para vários emails, basta separá-los com ponto e vírgula ";"</small>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-1 control-label">Modelos:</label>
					<div class="col-sm-9">
						<select class="form-control input-sm" name="modeloEmailParecer"
							id="modeloEmailParecer">
							<option value="">--</option>
							<c:forEach var="modelos" items="${listModelo}">
								<option value="${modelos.id}">${modelos.descricao}</option>
							</c:forEach>
						</select>
					</div>
					<div class="col-sm-1">
						<a class="btn btn-default btn-sm" id="selectModeloEmailParecer"> <span
							class="glyphicon glyphicon-copy"></span> Selecionar
						</a>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-1 text-right control-label">Msg:</label>
					<!-- <div class="col-sm-11" id="textoEmailAjax">
						<textarea name="texto"></textarea>
					</div> -->
					<div class="col-sm-11">
						<div id="loadModeloTextoEmailParecer">
							<textarea name="textoEmailParecer" id="textoEmailParecer">${texto}</textarea>
						</div>
					</div>
				</div>



				<div class="form-group">
					<label class="col-sm-1">&nbsp;</label>
					<div class="col-sm-11" id="loadModelo">
						<button class="btn btn-primary" id="enviarEmailAjax">
							<i class="fa fa-envelope-o"></i> &nbsp; Enviar email
						</button>
					</div>
				</div>
			</div>
		</div>

	</div>
</div>

<div class="modal-footer" style="display: flow-root;">
	<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
</div>
