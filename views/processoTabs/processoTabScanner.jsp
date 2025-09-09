<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 10:15
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<p class="breadcrumb-ged" id="escanear">Escanear Documentos</p>
<div id="dwtcontrolContainer"
     style="float: left; margin-right: 5px;"></div>
<div id="dwtcontrolContainerLargeViewer"
     style="float: left; margin-right: 5px;"></div>
<form class="form-horizontal" id="fazerUpload" method="post"
      style="float: left;">
  <div class="form-group">
    <label class="col-sm-5 text-right">Processo: </label>
    <div class="col-sm-5">${dadosProc.numero}&nbsp</div>
  </div>
  <div class="form-group">
    <label class="col-sm-5 text-right">Representante: </label>
    <div class="col-sm-5">${dadosProc.nomeCli}&nbsp</div>
  </div>
  <div class="form-group">
    <label class="col-sm-5 text-right">Responsável: </label>
    <div class="col-sm-5">
      <b>${usuarioSessao.usuario}&nbsp</b>
    </div>
  </div>

  <div class="form-group">
    <label class="col-sm-5 control-label">Tipo documento:</label>
    <div class="col-sm-7">
      <select class="form-control input-sm" name="tipoDoc"
              id="selectSubtipoScan" required>
        <option value="">--</option>
        <c:forEach var="tipo" items="${listTipo}">
          <option value="${tipo.idTipo}">${tipo.descricaoTipo}</option>
        </c:forEach>
      </select>
    </div>
  </div>

  <div class="form-group">
    <label class="col-sm-5 control-label">Subtipo
      documento:</label>
    <div class="col-sm-7">
      <select class="form-control input-sm" name="subTipoDoc"
              id="subtiposScan">
        <option>--</option>
      </select>
    </div>
  </div>
  <div class="form-group">
    <label class="col-sm-5 control-label"> Nome do
      documento: </label>
    <div class="col-sm-6 inputFile">
      <input type="text" name="nome" id="nome" required>
    </div>
  </div>
  <div class="form-group">
    <label class="col-sm-5 control-label"></label>
    <div class="col-sm-6 col-xs-9">
      <button class="btn btn-success btn-sm"
              id="fazerUploadButton"
              onclick="btnUpload_onclick(${dadosProc.numPro});">Fazer
        upload
      </button>
    </div>
  </div>
</form>