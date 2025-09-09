<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 10:17
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<form class="form-horizontal" method="post"
      action="sistema?page=tramita">
  <input type="hidden" name="action" value="processos">
  <input type="hidden" name="processo"
         value="${dadosProc.numero}"> <input type="hidden"
                                             name="assunto" value="${dadosProc.codAss}">
  <input
          type="hidden" name="registro" value="${dadosProc.numPro}">
  <br>


  <p class="breadcrumb-ged">Listagem de processos de marcas <a
          class="btn btn-default btn-sm" data-toggle="modal"
          data-target="#novoProcessos" id="processoCadA"> Novo </a></p>
  <div>
    <table class="table" style="display:nome;" id="tabelaPro">
      <thead>
      <tr>
        <th>Processo</th>
        <th>Logo</th>
        <th>Marca</th>
        <th>Titular</th>
        <th>Consultor</th>
        <th>Situação</th>
        <th>Classe</th>
        <th>Gaveta/Pasta</th>
      </tr>
      </thead>
      <tbody id="processos" class='borderless'>
      </tbody>
    </table>
  </div>
  <div class="col-sm-4">
    <input type="checkbox" name="t2"> ativos
  </div>
  <div class="col-sm-4">
    <input type="checkbox" name="t2"> inativos
  </div>
  <div class="col-sm-4">
    <input type="checkbox" name="t2"> terceiros
  </div>
  <div class="form-group">
    <div class="col-sm-6 col-xs-9">
      <button class="btn btn-success" id="teste" type="submit">Incluir</button>
    </div>
  </div>

</form>