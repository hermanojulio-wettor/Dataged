<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<div class="form-horizontal" id="form-email">
	<p class="breadcrumb-ged">Informações para envio</p>

	<div class="form-group">
		<label class="col-sm-2 text-right">De:</label>
		<div class="col-sm-5">
			<b>${remetente}&nbsp</b>
		</div>
	</div>

	<div class="form-group">
		<label class="col-sm-2 text-right control-label">Para:</label>
		<div class="col-sm-6">
			<input type="text" style="text-transform: lowercase;"
				name="destinatarioEmailAjax" id="destinatarioEmailAjax"
				class="form-control input-sm" placeholder="Destinatário" autofocus>
		</div>
		<div class="col-sm-4 text-center">
			<button class="btn btn-primary" id="enviarEmailAjax">
				<i class="fa fa-envelope-o"></i> Enviar email
			</button>
		</div>
	</div>

	<div class="form-group">
		<label class="col-sm-2 text-right"><span
			class="glyphicon glyphicon-paperclip"></span> Anexo: </label>
		<div class="col-sm-10">
			<b>${nomeArquivo}&nbsp</b> <input type="hidden"
				name="arquivoEmailAjax" id="arquivoEmailAjax" value="${arquivo}" />
			<input type="hidden" name="processoEmailAjax" id="processoEmailAjax"
				value="${processo}" />
		</div>
	</div>
</div>