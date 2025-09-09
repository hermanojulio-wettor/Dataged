<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 09:50
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>


<form class="form-horizontal" method="post"
      action="sistema?page=tramita" id="formmoviment">
  <input type="hidden" name="registro" value="${registro}">
  <input type="hidden" name="tramitacao" value="${tramitacao}">
  <input type="hidden" name="numPro" value="${numPro}">
  <input type="hidden" name="processo" value="${processo}">
  <input type="hidden" name="idTrami" value="${idTrami}">
  <input type="hidden" name="flag" value="${flag}">
  <input type="hidden" name="despacharProcesso" value="${despacharProcesso}">
  <input type="hidden" name="action" value="movimentar">
  <input type="hidden" name="processo"
         value="${dadosProc.numero}">
  <input type="hidden"
         name="assunto"
         value="${dadosProc.codAss}">
  <input
          type="hidden" name="registro" value="${dadosProc.numPro}">
  <br>
  <p class="breadcrumb-ged">Dados do Processo</p>

  <div class="form-horizontal">
    <div class="form-group">
      <label class="col-sm-3 text-right">Processo: </label>
      <div class="col-sm-5">${dadosProc.numero}&nbsp</div>
    </div>
    <div class="form-group">
      <label class="col-sm-3 text-right">Representante: </label>
      <div class="col-sm-5">${dadosProc.nomeCli}&nbsp</div>
    </div>

    <p class="breadcrumb-ged">Tipo de Documento / Observação / Editor
      de Texto</p>
    <br>
    <div class="form-group">
      <label class="col-sm-2 control-label">Modelos
        prontos:</label>
      <div class="col-sm-5">
        <select class="form-control input-sm" name="modelos"
                id="modelos">
          <option value="">--</option>
          <c:forEach var="modelos" items="${listModelo}">
            <option value="${modelos.id}">${modelos.descricao}</option>
          </c:forEach>
        </select>
      </div>
      <div class="col-sm-4">
        <a class="btn btn-default btn-sm" id="selectModelo"
           data-value="${dadosProc.numPro}" camponome="textoMovimentacao" > <span
                class="glyphicon glyphicon-copy"></span> Selecionar
        </a>
      </div>
    </div>
    <br>
    <div id="loadModelo">
      <textarea name="textoMovimentacao" class="richEditor"></textarea>
    </div>
    <br>

    <p class="breadcrumb-ged">Responsável pelo movimento</p>
    <div class="form-group">
      <label class="col-sm-3 text-right">Responsável: </label>
      <div class="col-sm-5">
        <b>${usuarioSessao.usuario}&nbsp</b>
      </div>
    </div>
    <hr>
    <button class="btn btn-primary" id="btnsalvarmoviment">
      <i class="fa fa-inbox "></i> Salvar movimentação
    </button>
  </div>
</form>

