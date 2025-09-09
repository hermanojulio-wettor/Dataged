<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<script type="text/javascript">
$(document).ready(function() {
	$('#sendWhatsappSeloForm').submit(function(ev) {
		
		var frm = $('#sendWhatsappSeloForm');
		ev.preventDefault();
		
		if (!$("#sendWhatsappSeloForm").valid()) return false;
		
		$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Enviando SMS...</b>";
		$.ajax({
			type : frm.attr('method'),
			url : frm.attr('action'),
			data : frm.serialize(),
			success : function(data) {
				$("#corpoWhatsappProcesso").fadeIn();
				$("#returnSendWhatsappSign").html(data);
				var a = document.getElementById('returnSendWhatsappSign'); //or grab it by tagname etc
				a.href = data;
			},
			beforeSend : function() {
				$("#corpoWhatsappProcesso").hide();
				$("#returnSendWhatsappSign").fadeIn();
				$("#returnSendWhatsappSign").html($loading);
			}
		});
	});
});
</script>
<script>
	$(function() {
		$('#sendWhatsappSeloForm').validate({
			errorClass : "invalid",
			rules : {
				emailWhatsappSignAjax : {
					required : true
				},
				cpfWhatsappSignAjax : {
					required : true
				},
				destinatarioWhatsappSignAjax : {
					required : true
				}
			},
			messages : {
				emailWhatsappSignAjax : "Este campo &eacute; obrigat&oacute;rio",
				cpfWhatsappSignAjax : "Este campo &eacute; obrigat&oacute;rio",
				destinatarioWhatsappSignAjax: "Este campo &eacute; obrigat&oacute;rio",
			}
		});
	});
</script>

<div class="modal-body">
	<div id="corpoWhatsappProcesso">
	
		<form class="form-horizontal" method="post" id="sendWhatsappSeloForm"
				action="sistema?page=seloAjax&action=sendWhatsapp">
		<input type="hidden" name="whatsappLink" id="whatsappLink">
		<input type="hidden" name="idArqWhatsapp" id="idArqWhatsapp">

		<div class="form-horizontal" id="form-whatsapp">
			<p class="breadcrumb-ged">Informações para gerar link</p>

			<div class="col-sm-12">
				
				<div class="form-group">
					<label class="col-sm-2 text-right control-label">E-mail:</label>
					<div class="col-sm-10">
						<input type="text" name="emailWhatsappSignAjax" id="emailWhatsappSignAjax"
							class="form-control input-sm">
					</div>
				</div>
				
				<div class="form-group">
					<label class="col-sm-2 text-right control-label">CPF:</label>
					<div class="col-sm-10">
						<input type="text" name="cpfWhatsappSignAjax" id="cpfWhatsappSignAjax"
							class="form-control input-sm">
					</div>
				</div>
				
				<div class="form-group">
					<label class="col-sm-2 text-right control-label">Numero:</label>
					<div class="col-sm-10">
						<input type="text" style="text-transform: lowercase;"
							name="destinatarioWhatsappSignAjax" id="destinatarioWhatsappSignAjax"
							class="form-control input-sm" placeholder="+55 85 00000-0000" 
							pattern="[0-9]{2}-[0-9]{2}-[0-9]{5}-[0-9]{4}">
					</div>
				</div>
				
				<div class="form-group">
					<label class="col-sm-2">&nbsp;</label>
					<div class="col-sm-10">
						<button class="btn btn-primary" id="enviarWhatsappSignAjax" name="submit" type="submit">
							<i class="fa fa-envelope-o"></i> &nbsp; Gerar Link
						</button>
					</div>
				</div>
				<a id="returnSendWhatsappSign" class="text-center" style="display: none"></a>
			</div>
		</div>
		
		</form>

	</div>
</div>

<div class="modal-footer" style="display: flow-root;">
	<button class="btn btn-default" data-placement="top"
		data-hover="tooltip"
		href="#chooseTypeSend" aria-controls="chooseTypeSend"
		role="tab" data-toggle="tab">Voltar</button>
</div>
