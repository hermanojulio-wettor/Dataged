<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 09:52
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<br>
<div class="breadcrumb-ged clearfix">
  Listagem das Tramitações &nbsp|&nbsp
  <button class="btn btn-default btn-xs"
          id="atualizarTramitacao" data-value="${dadosProc.numPro}"
          data-number="${dadosProc.numero}"
          data-process="${dadosProc.numPro}">
    <i class="fa fa-refresh "></i> Atualizar
  </button>
  <button class="btn btn-default btn-xs" data-toggle="modal"
          data-target="#largeShoes">
    <i class="fa fa-refresh "></i> Fluxo gráfico
  </button>
</div>

<div id="listaTramitacao">
  <%@ include file="../processoListAjaxTramitacao.jsp" %>
</div>


<br>
<%-- <div class="breadcrumb-ged clearfix">
    Listagem das Movimentações &nbsp|&nbsp
    <button class="btn btn-default btn-xs"
        id="atualizarMovimentacao" data-value="${dadosProc.numPro}"
        data-number="${dadosProc.numero}"
        data-process="${dadosProc.numPro}">
        <i class="fa fa-refresh "></i> Atualizar
    </button>
</div>

<div id="listaMovimentacao">
    <%@ include file="processoListAjaxMovimentacao.jsp"%>
</div> --%>

