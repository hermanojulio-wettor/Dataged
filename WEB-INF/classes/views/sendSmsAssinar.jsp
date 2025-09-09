<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<script type="text/javascript">
$(document).ready(function() {
	$('#sendSmsSeloForm').submit(function(ev) {
		
		var frm = $('#sendSmsSeloForm');
		ev.preventDefault();
		
		if (!$("#sendSmsSeloForm").valid()) return false;
		
		$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Enviando SMS...</b>";
		$.ajax({
			type : frm.attr('method'),
			url : frm.attr('action'),
			data : frm.serialize(),
			success : function(data) {
				$('#corpoSmsProcesso').fadeIn();
				$('#returnSendSmsSign').html(data);
			},
			beforeSend : function() {
				$("#corpoSmsProcesso").hide();
				$("#returnSendSmsSign").fadeIn();
				$("#returnSendSmsSign").html($loading);
			},
			error : function(dados) {
				$('#corpoSmsProcesso').fadeIn();
				$('#returnSendSmsSign').html(dados);
			}
		});
	});
});
</script>
<script>
	$(function() {
		$('#sendSmsSeloForm').validate({
			errorClass : "invalid",
			rules : {
				emailSmsSignAjax : {
					required : true
				},
				cpfSmsSignAjax : {
					required : true
				},
				destinatarioSmsSignAjax : {
					required : true
				}
			},
			messages : {
				emailSmsSignAjax : "Este campo &eacute; obrigat&oacute;rio",
				destinatarioSmsSignAjax : "Este campo &eacute; obrigat&oacute;rio",
				cpfSmsSignAjax : "Este campo &eacute; obrigat&oacute;rio"
			}
		});
	});
</script>

<div class="modal-body">
	<div id="corpoSmsProcesso">


		<div class="form-horizontal" id="form-sms">
			<form class="form-horizontal" method="post" id="sendSmsSeloForm"
				action="sistema?page=seloAjax&action=sendSms">
				<input type="hidden" name="idArqSms" id="idArqSms"/>
			
			<p class="breadcrumb-ged">Informações para envio</p>

			<div class="col-sm-12">
			
				<div class="form-group">
					<label class="col-sm-2 text-right control-label">E-mail:</label>
					<div class="col-sm-10">
						<input type="text" name="emailSmsSignAjax" id="emailSmsSignAjax"
							class="form-control input-sm">
					</div>
				</div>
				
				<div class="form-group">
					<label class="col-sm-2 text-right control-label">CPF:</label>
					<div class="col-sm-10">
						<input type="text" name="cpfSmsSignAjax" id="cpfSmsSignAjax"
							class="form-control input-sm">
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right control-label">Numero:</label>
					<div class="col-sm-10">
						<input type="text" style="text-transform: lowercase;"
							name="destinatarioSmsSignAjax" id="destinatarioSmsSignAjax"
							class="form-control input-sm" placeholder="+55 85 00000-0000" 
							pattern="[0-9]{2}-[0-9]{2}-[0-9]{5}-[0-9]{4}">
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right control-label">Msg:</label>
					<div class="col-sm-10">
						<textarea name="textoSms" id="textoSms" maxlength="256" 
						style="width: 100%; max-width: 100%; height:200px;"></textarea>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2">&nbsp;</label>
					<div class="col-sm-10">
						<button class="btn btn-primary" id="enviarSmsSignAjax" name="submit" type="submit">
							<i class="fa fa-envelope-o"></i> &nbsp; Enviar SMS
						</button>
					</div>
				</div>
				<div id="returnSendSmsSign" class="text-center" style="display: none"></div>
			</div>
			</form>
		</div>

	</div>
</div>

<div class="modal-footer" style="display: flow-root;">
	<button class="btn btn-default" data-placement="top"
		data-hover="tooltip"
		href="#chooseTypeSend" aria-controls="chooseTypeSend"
		role="tab" data-toggle="tab">Voltar</button>
</div>
