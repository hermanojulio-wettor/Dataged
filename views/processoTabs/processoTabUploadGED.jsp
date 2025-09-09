<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 10:08
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<br>


<form class="form-horizontal" id="fazerUpload" method="post"
      action="sistema?page=upload&action=salvarArquivo&proc=${dadosProc.numPro}"
      enctype="multipart/form-data">

    <p class="breadcrumb-ged">Dados do Processo</p>

    <div class="form-group">
        <label class="col-sm-3 text-right">Processo: </label>
        <div class="col-sm-5">${dadosProc.numero}&nbsp</div>
    </div>
    <div class="form-group">
        <label class="col-sm-3 text-right">Representante: </label>
        <div class="col-sm-5">${dadosProc.nomeCli}&nbsp</div>
    </div>

    <p class="breadcrumb-ged">Arquivo para upload</p>

    <div class="form-group">
        <label class="col-sm-3 text-right">Responsável: </label>
        <div class="col-sm-5">
            <b>${usuarioSessao.usuario}&nbsp</b>
        </div>
    </div>

    <div class="form-group">
        <label class="col-sm-3 control-label">Tipo documento:</label>
        <div class="col-sm-5">
            <select class="form-control input-sm" name="tipoDoc"
                    id="selectSubtipo" required>
                <option value="">--</option>
                <c:forEach var="tipo" items="${listTipo}">
                    <option value="${tipo.idTipo}">${tipo.descricaoTipo}</option>
                </c:forEach>
            </select>
        </div>
    </div>

    <div class="form-group">
        <label class="col-sm-3 control-label">Subtipo
            documento:</label>
        <div class="col-sm-5">
            <select class="form-control input-sm" name="subTipoDoc"
                    id="subtipos">
                <option>--</option>
            </select>
        </div>
    </div>

    <div class="form-group">
        <label class="col-sm-3 control-label">Classe:</label>
        <div class="col-sm-5">
            <select class="form-control input-sm" name="classe"
                    id="classe">
                <option value="">--</option>
                <c:forEach var="tipo" items="${classeList}">
                    <option value="${tipo.id}">${tipo.descricao}</option>
                </c:forEach>
            </select>
        </div>
    </div>

    <div class="form-group">
        <label class="col-sm-3 control-label"> <span
                class="glyphicon glyphicon-paperclip"></span> Anexar:
        </label>
        <div class="col-sm-6 inputFile">
            <input type="file" name="arquivo" multiple required>
        </div>
    </div>
    <div class="form-group">
        <label class="col-sm-3 control-label"></label>
        <div class="col-sm-6 col-xs-9">
            <button class="btn btn-success btn-sm"
                    id="fazerUploadButton">Fazer upload
            </button>
        </div>
    </div>
</form>
<%-- <form class="form-horizontal" id="escanear" method="post"
  action="sistema?page=processo&action=escanear">
<input type="hidden" name="registro"
       value="${dadosProc.numPro}">
</form> --%>