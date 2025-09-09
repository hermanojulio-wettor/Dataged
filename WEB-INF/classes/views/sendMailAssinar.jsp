<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>


<script type="text/javascript">
$(document).ready(function() {
	$('#enviarEmailSignAjax').click(function() {
		var new_value = $('#destinatarioEmailSignAjax').val();
		if (new_value == "") {
			$('#destinatarioEmailSignAjax').val('Insira um email');
			$('#destinatarioEmailSignAjax').css("border-color", "#ff5f5f");
		} else {
			$loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Enviando email...</b>";
			$.ajax({
				url : 'email',
				data : {
					sendMailChamadoArq : $('#destinatarioEmailSignAjax').val(),
					processoMail : "${processo}",
					numPro : "${numPro}",
					caminhoEmailArq : $('#caminhoEmailSign').val(),
					fileMail : $('#fileEmailSign').val(),
					assunto : '${dadosProc.descAssunto}',
					textoMailChamadoArq : CKEDITOR.instances.textoMailChamadoArq.getData()
				},
				beforeSend : function() {
					$("#enviarEmailSignAjax").hide();
					$("#returnSendMailSign").fadeIn();
					$("#returnSendMailSign").html($loading);
				},
				success : function(dados) {
					$('#returnSendMailSign').fadeIn();
					$('#returnSendMailSign').html(dados);
				},
				error : function(dados){
					$("#enviarEmailSignAjax").show();
				}
			});
		}

	});
});

</script>

<div class="modal-header">
	<button type="button" class="close" data-dismiss="modal"
		aria-label="Close">
		<span aria-hidden="true">&times;</span>
	</button>
	<h4 class="modal-title">
		Enviar email do processo: <b>${processo}</b>
	</h4>
</div>
<div class="modal-body">
	<div id="corpoEmailProcesso">


		<div class="form-horizontal" id="form-email">
			<p class="breadcrumb-ged">Informações para envio</p>

			<div class="col-sm-12">

				<div class="form-group">
					<label class="col-sm-1 text-right">De:</label>
					<div class="col-sm-11">
						<c:choose>
                    		<c:when test="${usuarioSessao.orgaoEmpresa == 109}">
                    			<b>assinaturas@dataged.com &nbsp</b>
                    		</c:when>
                    		<c:otherwise>
                        		<b>contato@dataged.com &nbsp</b>
                        	</c:otherwise>
                        </c:choose>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-1 text-right control-label">Para:</label>
					<div class="col-sm-11">
						<input type="text" style="text-transform: lowercase;"
							name="destinatarioEmailSignAjax" id="destinatarioEmailSignAjax"
							class="form-control input-sm" value="${email}">
							<small style="font-weight: bold;">Para enviar para vários emails, basta separá-los com ponto e vírgula ";"</small>
					</div>
				</div>
				
				<div class="form-group">
					<div class="col-sm-10">
						<input type="hidden"
							name="arquivoEmailAjax" id="arquivoEmailAjax"/>
						<input type="hidden" name="processoEmailAjax"
							id="processoEmailAjax" value="${processo}" />
						<input type="hidden" name="caminhoEmailSign"
							id="caminhoEmailSign" value="" />
							<input type="hidden" name="fileEmailSign"
							id="fileEmailSign" value="" />
					</div>
				</div>

				<%-- <div class="form-group">
					<label class="col-sm-1 control-label">Modelos:</label>
					<div class="col-sm-7">
						<select class="form-control input-sm" name="modelosEmail"
							id="modelosEmail">
							<option value="">--</option>
							<c:forEach var="modelos" items="${listModelo}">
								<option value="${modelos.id}">${modelos.descricao}</option>
							</c:forEach>
						</select>
					</div>
					<div class="col-sm-4">
						<a class="btn btn-default btn-sm" id="selectModelo1"> <span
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
						<div id="loadModeloEmail">
							<textarea name="textoEmail" id="textoEmail">${texto}</textarea>
						</div>
					</div>
				</div> --%>

				<div class="form-group">
					<label class="col-sm-1 text-right control-label">Msg:</label>
					<!-- <div class="col-sm-11" id="textoEmailAjax">
						<textarea name="texto"></textarea>
					</div> -->
					<div class="col-sm-11">
						<div id="divEmailArquivo">
							<textarea name="textoMailChamadoArq" id="textoMailChamadoArq">${texto}</textarea>
						</div>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-1">&nbsp;</label>
					<div class="col-sm-11" id="loadModeloEmail">
						<button class="btn btn-primary" id="enviarEmailSignAjax">
							<i class="fa fa-envelope-o"></i> &nbsp; Enviar email
						</button>
					</div>
				</div>
				<div id="returnSendMailSign" class="text-center" style="display: none"></div>
			</div>
		</div>

	</div>
</div>

<div class="modal-footer" style="display: flow-root;">
	<button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
</div>