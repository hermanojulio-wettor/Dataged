<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>


<script type="text/javascript">
    $(document).ready(function() {
        $('#enviarEmailSeloAjax').click(function() {
            var email = $('#destinatarioEmailSeloAjax').val();
            if (email == "") {
                $('#destinatarioEmailSeloAjax').val('Insira um email');
                $('#destinatarioEmailSeloAjax').css("border-color", "#ff5f5f");
            } else {
                $loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Enviando email...</b>";
                $.ajax({
                    url : 'email',
                    data : {
                    	sendMailChamadoSelo : $('#destinatarioEmailSeloAjax').val(),
                        processoMail : "${processo}",
                        numPro : "${dadosProc.numPro}",
                        caminhoEmailArq : $('#caminhoEmailSign').val(),
                        fileMail : $('#fileEmailSign').val(),
                        assunto : '${dadosProc.descAssunto}',
                        textoMailChamadoSelo : CKEDITOR.instances.textoMailChamadoSelo.getData(),
                        createNewUser : 'true'
                    },
                    beforeSend : function() {
                        $("#enviarEmailSeloAjax").hide();
                        $("#returnSendMailSelo").fadeIn();
                        $("#returnSendMailSelo").html($loading);
                    },
                    success : function(dados) {
                        $("#enviarEmailSeloAjax").show();
                        $('#returnSendMailSelo').fadeIn();
                        $('#returnSendMailSelo').html(dados);
                    },
                    error : function(dados){
                        $("#enviarEmailSeloAjax").show();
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
        Assinatura externa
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
                               name="destinatarioEmailSignAjax" id="destinatarioEmailSeloAjax"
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

                <div class="form-group">
                    <label class="col-sm-1 text-right control-label">Msg:</label>

                    <div class="col-sm-11">
                        <div id="divEmailArquivo">
                            <textarea name="textoMailChamadoSelo" id="textoMailChamadoSelo"></textarea>
                        </div>
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-1">&nbsp;</label>
                    <div class="col-sm-11" id="loadModeloEmail">
                        <button class="btn btn-primary" id="enviarEmailSeloAjax">
                            <i class="fa fa-envelope-o"></i> &nbsp; Enviar email
                        </button>
                    </div>
                </div>
                <div id="returnSendMailSelo" class="text-center" style="display: none"></div>
            </div>
        </div>

    </div>
</div>

<!-- <div class="modal-footer" style="display: flow-root;">
    <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
</div> -->
<div class="modal-footer" style="display: flow-root;">
	<button class="btn btn-default" data-placement="top"
		data-hover="tooltip"
		href="#chooseTypeSend" aria-controls="chooseTypeSend"
		role="tab" data-toggle="tab">Voltar</button>
</div>