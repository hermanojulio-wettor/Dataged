<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
    <%@ include file="//includes/head.jsp" %>
    <link href="web-files-new/css/bootstrap-select.min.css" rel="stylesheet">

</head>

<body>
<div id="wrapper">

    <%@ include file="//includes/navbar.jsp" %>

    <div id="page-wrapper">

        <div class="container-fluid">


            <!-- Page Heading -->
            <div class="row">
                <div class="col-lg-12">
                    <h3 class="page-header">
                        <i class="fa fa-fw fa-send"></i> Despachar <small>&nbsp Usuário despachante: <b>${usuario}</b>
                    </small>
                    </h3>
                </div>
            </div>
            <!-- /.row -->


            <div class="row">

                <c:if test="${not empty mensagem}">
                    <div class="alerta animated bounceInRight">
                        <p class="alerta-fechar text-right">×</p>
                        <p class="alerta-mensagem">
                                ${mensagem}
                        </p>
                    </div>
                </c:if>


                <div class="col-sm-12">

                    <form class="form-horizontal" method="post" action="sistema?page=workflow"
                          id="form-despacharProc">
                        <input type="hidden" name="action" value="salvarDespachoVariosSetores"> <input
                            type="hidden" name="numPro" value="${numPro}"> <input type="hidden" name="processo"
                                                                                  value="${processo}"> <input
                            type="hidden" name="idTrami" value="${idTrami}">
                        <input type="hidden" name="sequencial" value="${sequencial}">

                        <p class="breadcrumb-ged">Dados do processo</p>
                        <div class="form-horizontal">
                            <div class="form-group">
                                <label class="col-sm-2 control-label">Processo:</label>
                                <label class="col-sm-10" style="margin-top: 7px;">${processo}</label>
                            </div>
                            <div class="form-group">
                                <label class="col-sm-2 control-label">Assunto:</label>
                                <label class="col-sm-10" style="margin-top: 7px;">${assunto}</label>
                            </div>
                            <div class="form-group">
                                <label class="col-sm-2 control-label">Requerente:</label>
                                <label class="col-sm-10" style="margin-top: 7px;">${requerente}</label>
                            </div>

                        </div>


                        <p class="breadcrumb-ged">Dados para despacho</p>

                        <div class="form-horizontal">

                            <div class="form-group">
                                <label class="col-sm-2 control-label">Local Destino:</label>
                                <div class="col-sm-5">
                                <c:choose>
                                	<c:when test="${flag_atendimento == 1}">
                                		<select class="form-control input-sm selectpicker" name="locDes" id="locDes">
	                                        <option value="" selected>--</option>
	                                        <c:if test="${clienteMdl.marca != null && not empty marcaNome}">
	                                            <option value="${marcaLocal}">Marca (${marcaNome})</option>
	                                        </c:if>
	                                        <c:if test="${clienteMdl.patente != null && not empty patentNome}">
	                                            <option value="${patenteLocal}">Patente (${patenteNome})</option>
	                                        </c:if>
	                                        <c:if test="${clienteMdl.avaliacao != null && not empty avaliacaoNome}">
	                                            <option value="${avaliacaoLocal}">Avali&ccedil;&#227;o
	                                                (${avaliacaoNome})
	                                            </option>
	                                        </c:if>
	                                        <c:if test="${clienteMdl.internacional != null && not empty internacionalNome}">
	                                            <option value="${internacionalLocal}">Internacial
	                                                (${internacionalNome})
	                                            </option>
	                                        </c:if>
	                                        <c:if test="${clienteMdl.software != null && not empty softwareNome}">
	                                            <option value="${softwareLocal}">Software (${softwareNome})</option>
	                                        </c:if>
	                                        <c:if test="${clienteMdl.dautoral != null && not empty dautorialNome}">
	                                            <option value="${dautoralLocal}">D. Autoral (${dautoralNome})</option>
	                                        </c:if>
	                                        <c:if test="${clienteMdl.assistente != null && not empty assistenteNome}">
	                                            <option value="${assistenteLocal}">SDR (${assistenteNome})
	                                            </option>
	                                        </c:if>
	                                        <c:if test="${clienteMdl.backoffice != null && not empty backofficeNome}">
	                                            <option value="${backofficeLocal}">Backoffice (${backofficeNome})
	                                            </option>
	                                        </c:if>
	                                        <c:if test="${clienteMdl.cobrador != null && not empty cobradorNome}">
	                                            <option value="${cobradorLocal}">Cobrador (${cobradorNome})</option>
	                                        </c:if>
	                                    </select>
                                	</c:when>
                                	<c:otherwise>
											<select class="form-control input-sm selectpicker" multiple="multiple"
                                                                               title="Selecione um ou mais setores" name="locDes" id="locDes">
                                                                           <!-- <option value="">--</option> -->
                                                                           <c:forEach var="slList" items="${setorLocalList}">

                                                                               <option value="${slList.idSL}">${slList.descricao}</option>


                                                                           </c:forEach>
                                                                       </select>         
<!--                                 		<select class="form-control input-sm" name="locDes"> -->
<!-- 											<option value="">--</option> -->
<%-- 	                                        <c:forEach var="slList" items="${setorLocalList}"> --%>
<%-- 	                                            <option value="${slList.idSL}">${slList.descricao}</option> --%>
<%-- 	                                        </c:forEach> --%>
<!--                                     </select> -->
                                	</c:otherwise>
                                </c:choose>
                                    

<!--                                                                        <select class="form-control input-sm selectpicker" multiple="multiple" -->
<!--                                                                                title="Selecione um ou mais setores" name="locDes" id="locDes"> -->
<!--                                                                            <option value="">--</option> -->
<%--                                                                            <c:forEach var="slList" items="${setorLocalList}"> --%>

<%--                                                                                <option value="${slList.idSL}">${slList.descricao}</option> --%>


<%--                                                                            </c:forEach> --%>
<!--                                                                        </select> -->

                                </div>
                            </div>

                            <!-- <div class="form-group">
                                <label class="col-sm-3 control-label">Sorteio Automático:</label>
                                <div class="col-sm-5">
                                    <div class="onoffswitch">
                                        <input type="checkbox" name="sorteio"
                                            class="onoffswitch-checkbox" id="myonoffswitch"> <label
                                            class="onoffswitch-label" for="myonoffswitch"> <span
                                            class="onoffswitch-inner"></span> <span
                                            class="onoffswitch-switch"></span>
                                        </label>
                                    </div>
                                </div>
                            </div> -->
                            <br/>


                            <div class="form-group">
                                <label class="col-sm-2 control-label">Prioridade:</label>
                                <div class="col-sm-2">
                                    <select class="form-control input-sm selectpicker" name="prioridade"
                                            id="prioridade">
                                        <c:choose>
                                            <c:when test="${prioridade eq 0}">
                                                <option value="0">NÃO</option>
                                            </c:when>
                                            <c:when test="${prioridade eq 1}">
                                                <option value="1">SIM</option>
                                            </c:when>
                                        </c:choose>

                                        <option value="0">--</option>
                                        <option value="0">NÃO</option>
                                        <option value="1">SIM</option>
                                    </select>
                                </div>
                            </div>

                            <hr>
                            <div class="form-group">
                                <label class="col-sm-2 control-label">Modelos prontos:</label>
                                <div class="col-sm-5">
                                    <select class="form-control input-sm selectpicker" name="modelos" id="modelos">
                                        <option value="">--</option>
                                        <c:forEach var="modelos" items="${listModelo}">
                                            <option value="${modelos.id}">${modelos.descricao}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="col-sm-4">
                                    <a class="btn btn-default btn-sm" id="selectModelo" data-value="${numPro}"> <span
                                            class="glyphicon glyphicon-copy"></span> Selecionar
                                    </a>
                                </div>
                            </div>
                            <br>
                            <div class="form-group">
                                <label class="col-sm-2 control-label">Despacho:</label>
                                <div class="col-sm-10">
                                    <div id="loadModelo">
                                        <textarea name="texto"><body>${texto}</body></textarea>
                                    </div>
                                </div>
                            </div>

                            <hr>


                            <!-- Modal -->
                            <div class="modal fade" id="cadastrarRequerimento" tabindex="-1" role="dialog"
                                 aria-labelledby="myModalLabel">
                                <div class="modal-dialog" role="document">
                                    <div class="modal-content">

                                        <div class="modal-header">
                                            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                                <span aria-hidden="true">&times;</span>
                                            </button>
                                            <h4 class="modal-title" id="myModalLabel">
                                                <span class="fa fa-save"></span> Confirmação
                                            </h4>
                                        </div>

                                        <div class="modal-body form-horizontal" id="textoConfirme">Confirme o despacho
                                            para
                                            o setor selecionado?
                                        </div>

                                        <div class="modal-footer" id="footerDespacho">
                                            <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">
                                                Cancelar
                                            </button>
                                            &nbsp&nbsp|&nbsp
                                            <button class="btn btn-success btn-sm btnSalvarCadastro" type="button">
                                                Confimo
                                                o despacho
                                            </button>
                                        </div>

                                    </div>
                                </div>
                            </div>

                            <!-- <button class="btn btn-primary" type="button"
                                data-toggle="modal" data-target="#cadastrarRequerimento"
                                onclick="$('.btnSalvarCadastro').attr('type','submit');">
                                <i class="fa fa-send"></i> &nbsp Despachar
                            </button> -->

                            <div class="form-group">
                                <label class="col-sm-2 control-label">&nbsp;</label>
                                <div class="col-sm-5">
                                    <button class="btn btn-primary" type="submit">
                                        <i class="fa fa-send"></i> &nbsp Despachar
                                    </button>
                                </div>
                            </div>


                        </div>
                    </form>


                </div>
                <div class="clearfix"></div>
                <br> <br> <br>

            </div>


        </div>
        <!-- /.container-fluid -->

    </div>
    <!-- /#page-wrapper -->

</div>
<!-- /#wrapper -->


<script type="text/javascript">
    $(document)
        .ready(
            function () {

                $loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br>";

                $('.btnSalvarCadastro').click(
                    function () {
                        //$(this).attr('disabled', 'disabled');
                        //$(this).attr('type', 'button');
                        $('#footerDespacho').hide();
                        $('#textoConfirme').html(
                            "<h3 class='text-center'>Salvando, por favor aguarde!</h3>"
                            + $loading);
                    });

                sortSelect(document.getElementById('locDes'));
                sortSelect(document.getElementById('atendimentoDespacho'));
            });
</script>

<%@ include file="//includes/scriptText.jsp" %>

</body>

</html>
