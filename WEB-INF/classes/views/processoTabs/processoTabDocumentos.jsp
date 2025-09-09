<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 09:55
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<div id="visualizarDoc" style="display: none;">
    <br> Arquivo: <b class="nomeArquivo"></b>
    <button class="btn btn-default btn-xs pull-right"
            id="voltarListaArq">
        <i class="fa fa-angle-double-left "></i> Voltar para lista
    </button>
    <hr>
    <div id="viewArq" class="text-center"></div>
</div>

<br>
<p class="breadcrumb-ged" id="cabecalhoList">
    Listagem &nbsp|&nbsp
    <c:if test="${fn:contains(permissoesPerfil, 67)}">
        <button class="btn btn-default btn-xs" id="merge"
                data-value="${dadosProc.numPro}">
            <i class="fa fa-compress"></i> Mesclar PDF
        </button>
    </c:if>
    <button class="btn btn-default btn-xs" id="numProList"
            data-value="${dadosProc.numPro}">
        <i class="fa fa-refresh "></i> Atualizar
    </button>
    <button class="btn btn-default btn-xs" id="gerarDoc" data-toggle="modal" data-target="#GerarDocumentoModal"
            data-value="${dadosProc.numPro}">
        <i class="fa fa-file"></i> Gerar Documeto
    </button>
    <%-- <button class="btn btn-default btn-xs" id="desativarDocAll"
    data-value="${dadosProc.numPro}">
    <i class="fa fa-fw fa-ban"></i> Desativar Todos
  </button> --%>
    <span class="pull-right">Total de registros:
        ${contador}</span>
</p>
<div id="listaDeDocs">
    <%@ include file="../processoListAjaxArquivos.jsp" %>
</div>
<!-- Modal -->
<div id="GerarDocumentoModal" class="modal fade" role="dialog">
    <div class="modal-dialog">
        <div class="modal-content">
            <form class="form-horizontal" method="post" action="sistema?page=GerarAnexoCon">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Gerar Documento</h4>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="action" value="gerar">
                    <input type="hidden" name="numPro" value="${dadosProc.numPro}">
                    <input type="hidden" name="urlBack" value="${queryString}">

                    <div class="form-group">
                        <label class="control-label col-sm-2" for="modeloDoc">Modelo:</label>
                        <div class="col-sm-10">
                            <select class="form-control" name="modeloDoc" id="modeloDoc">
                                <option value="">Selecione um modelo</option>
                                <c:forEach var="modelo" items="${modelos}">
                                    <option value="${modelo.id}">${modelo.nome}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-success">Gerar</button>
                    <button type="button" class="btn btn-default" data-dismiss="modal">Cancelar</button>
                </div>
            </form>
        </div>
    </div>
</div>