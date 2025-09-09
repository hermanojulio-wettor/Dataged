<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<div class="modal-header">
	<button type="button" class="close" data-dismiss="modal"
		aria-label="Close">
		<span aria-hidden="true">&times;</span>
	</button>
	<h4 class="modal-title">
		Selecionar modo de envio do processo: <b>${processo}</b>
	</h4>
</div>
<div class="modal-body">
	<div class="tab-content">

		<div role="tabpanel" class="tab-pane fade in active" id="chooseTypeSend">
			<p class="breadcrumb-ged">Opções</p>

			<div class="col-sm-12">

				<div class="form-group">
					<button class="btn btn-default btn-sm btn-block btn-menu"
						data-placement="top" data-hover="tooltip"
						title="Enviar e-mail para assinar:  ${dados.fileName}"
						href="#chooseTypeSendEmail" aria-controls="chooseTypeSendEmail" 
						role="tab" data-toggle="tab">
						E-mail
					</button>
				</div>
				
				<div class="form-group">
					<button class="btn btn-default btn-sm btn-block btn-menu"
						data-placement="top" data-hover="tooltip"
						title="Enviar e-mail para assinar:  ${dados.fileName}"
						href="#chooseTypeSendSms" aria-controls="chooseTypeSendSms" 
						role="tab" data-toggle="tab">
						SMS
					</button>
				</div>
				
				<div class="form-group">
					<button class="btn btn-default btn-sm btn-block btn-menu"
						data-placement="top" data-hover="tooltip"
						title="Enviar e-mail para assinar:  ${dados.fileName}"
						href="#chooseTypeSendWhatsapp" aria-controls="chooseTypeSendWhatsapp" 
						role="tab" data-toggle="tab">
						Whatsapp
					</button>
				</div>
			</div>
		</div>
		
		<div role="tabpanel" class="tab-pane fade" id="chooseTypeSendEmail">
			<%@ include file="setarSeloExterno.jsp" %>
		</div>
		<div role="tabpanel" class="tab-pane fade" id="chooseTypeSendSms">
			<%@ include file="sendSmsAssinar.jsp" %>
		</div>
		<div role="tabpanel" class="tab-pane fade" id="chooseTypeSendWhatsapp">
			<%@ include file="sendWhatsappAssinar.jsp" %>
		</div>
	</div>
</div>

<div class="modal-footer" style="display: flow-root;">
	<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
</div>
