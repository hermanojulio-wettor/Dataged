<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<script type="text/javascript">
    $(document).ready(function () {
        $('#setarSeloAjax').click(function () {
            $loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Setando selo...</b>";
            $.ajax({
                url: 'ajax',
                data: {
                    dataProcesso: ${dadosProc.numPro},
                    dataFile: $('#dataFile').val(),
                    setarSelo: "true",
                },
                beforeSend: function () {
                    $("#setarSeloAjax").hide();
                    $("#returnSeloAjax").fadeIn();
                    $("#returnSeloAjax").html($loading);
                },
                success: function (dados) {
                    $('#returnSeloAjax').fadeIn();
                    $('#returnSeloAjax').html(dados);
                },
                error: function (dados) {
                    $("#setarSeloAjax").show();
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
        Setar selo no arquivo
    </h4>
</div>
<div class="modal-body">
    <div class="form-horizontal" id="form-email">
        <div class="col-sm-12">

            <input type="hidden" name="dataProcesso" id="dataProcesso" value="">
            <input type="hidden" name="dataFile" id="dataFile" value="">

            <div class="form-group">
                <label class="col-sm-1 text-right">Usuário:</label>
                <div class="col-sm-11">
                    <b>${usuarioSessao.usuario}</b>
                </div>
            </div>

            <div class="form-group">
                <label class="col-sm-1">&nbsp;</label>
                <div class="col-sm-11" id="loadModeloEmail">
                    <button class="btn btn-primary" id="setarSeloAjax">
                        <i class="fa fa-pencil-square-o"></i> &nbsp; Setar selo
                    </button>
                </div>
            </div>

            <div id="returnSeloAjax" class="text-center" style="display: none"></div>

        </div>
    </div>
</div>

<div class="modal-footer" style="display: flow-root;">
    <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
</div>