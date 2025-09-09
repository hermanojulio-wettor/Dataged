<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 10:04
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<br>
<p class="breadcrumb-ged">Informações Gerais</p>

<div class="container-fluid">


  <%-- <label class="col-xs-2 text-right">ID:</label>
  <p class="col-xs-1">${dadosProc.numPro}${dadosProc.anoPro}&nbsp</p> --%>

  <p class="col-xs-12 text-right">
    <b>Data de Cadastro:</b>
    <fmt:formatDate value="${dadosProc.dataCadastro}" type="date"
                    pattern="dd/MM/yyyy HH:mm"/>
  </p>


<%--  <label class="col-xs-2 text-right">Número:</label>--%>
<%--  <p class="col-xs-10">${dadosProc.numero}</p>--%>
    <label class="col-xs-2 text-right">Número:</label>
    <label class="col-xs-1 text-left">${dadosProc.numero}&nbsp;</label>
    <label class="col-xs-2 text-right">Jurídico:</label>
    <div class="col-xs-7 text-left">
      <input type="text" class="form-control input-sm text-center" name="numero_juridico"
             value="" style="width: 222px;" id="numero_juridico">
      <button type="button" class="btn btn-defaulty btn-xs"
              data-toggle="modal" data-target="#acompanhamentoONLINE"
              id="getAcompanhamento">Acompanhar processo jurídico ONLINE
      </button>
    </div>
    <label class="col-xs-12">&nbsp;</label>

  <%-- <label class="col-xs-2 text-right">Código:</label>
  <p class="col-xs-10">${dadosProc.protocolo}&nbsp;</p> --%>


  <%-- <c:choose>
      <c:when test="${dadosProc.correios != null}">
          <a href='#' class="btn btn-default btn-xs"
              onclick='javascript:window.open("http://websro.correios.com.br/sro_bin/txect01$.QueryList?P_LINGUA=001&P_TIPO=001&P_COD_UNI=${dadosProc.correios}", "_blank", "scrollbars=1,resizable=1,height=500,width=700");'
              title='Pop Up'>${dadosProc.correios}</a>
          <a href='#' data-toggle="modal"
              data-target="#modalCorreio${dadosProc.numPro}"
              class="btn btn-default btn-xs">Editar</a>
      </c:when>
      <c:otherwise>
          <a href='#' data-toggle="modal"
              data-target="#modalCorreio${dadosProc.numPro}"
              class="btn btn-default btn-xs">Add código correios</a>
      </c:otherwise>
  </c:choose> --%>


  <!-- Modal -->
  <%-- <div class="modal fade" id="modalCorreio${dadosProc.numPro}"
  tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
  <div class="modal-dialog" role="document">
      <div class="modal-content">
          <div class="modal-header">
              <button type="button" class="close" data-dismiss="modal"
                  aria-label="Close">
                  <span aria-hidden="true">&times;</span>
              </button>
              <h4 class="modal-title" id="myModalLabel">Código dos
                  correios</h4>
          </div>
          <div class="modal-body ">
              <div class="row">
                  <div class="col-lg-12" id="retornoCorreios">
                      <input type="text" class="form-control"
                          placeholder="Informe o código de rastreio"
                          id="numeroCorreios">
                  </div>
              </div>
          </div>
          <div class="modal-footer">
              <button type="button" class="btn btn-default"
                  data-dismiss="modal">Fechar</button>
              <button class="btn btn-primary" type="button"
                  data-value="${dadosProc.numPro}" id="correios">Salvar</button>
          </div>
      </div>
  </div>
</div> --%>

    <label class="col-sm-2 text-right">INPI:</label>
    <p class="col-sm-10">${dadosProc.protocolo}&nbsp</p>
  <label class="col-xs-2 text-right">Assunto:</label>
  <p class="col-xs-10">${dadosProc.descAssunto}&nbsp</p>
  <%-- <label class="col-xs-2 text-right">Orgão destino:</label>
  <p class="col-xs-10">${dadosProc.orgaoDestDesc}&nbsp;</p>
  <label class="col-xs-2 text-right">Local destino:</label>
  <p class="col-xs-10">${dadosProc.localDestDesc}&nbsp;</p> --%>

  <label class="col-xs-2 text-right">Responsável:</label>
  <p class="col-xs-10">${dadosProc.emailRes}&nbsp;</p>
  
  <label class="col-xs-2 text-right">Marca:</label>
  <p class="col-xs-10">${dadosProc.campoMarca}&nbsp;</p>

  <%-- <label class="col-xs-2 text-right">Orgão Origem:</label>
  <p class="col-xs-10">${dadosProc.orgaoRespDesc}&nbsp;</p>
  <label class="col-xs-2 text-right">Local Origem:</label>
  <p class="col-xs-10">${dadosProc.localRespDesc}&nbsp;</p> --%>


  <label class="col-xs-2 text-right">Data Início:</label> <label
        class="col-xs-1 text-left">${dadosProc.dataTextIni}&nbsp;</label>
  <label class="col-xs-2 text-right">Data Fim:</label> <label
        class="col-xs-1 text-left">${dadosProc.dataTextFim}&nbsp;</label>
  <label class="col-xs-6">&nbsp;</label>

  <%-- <label class="col-xs-2 text-right">Unidade de Negócio:</label>
<p class="col-xs-10">${dadosProc.unidadeDesc}&nbsp;</p> --%>

</div>


<br>
<c:if test="${not empty juntadaList}">
  <p class="breadcrumb-ged" id="cabecalhoListJuntada">
    Juntada
    <button class="btn btn-default btn-xs" id="juntadaList"
            data-value="${dadosProc.numPro}">
      <i class="fa fa-refresh "></i> Atualizar
    </button>
      <%-- <span class="pull-right">Total de registros: ${contador}</span> --%>
  </p>
  <div id="listaJuntada">
    <%@ include file="../processoListAjaxJuntada.jsp" %>
  </div>
  <br/>
</c:if>


<c:if test="${not empty dadosProc.galpaoGuarda}">

  <div class="breadcrumb-ged">Guarda de Espaços</div>
  <div class="container-fluid">

    <label class="col-sm-2 text-right">Localização:</label>
    <p class="col-sm-10">
      <b>Galpão:</b>${dadosProc.galpaoGuarda} -
        ${dadosProc.descGalpao} / <b>Rua:</b>${dadosProc.ruaGuarda} -
        ${dadosProc.descRua} <b> / Bloco:</b>${dadosProc.blocoGuarda}
      - ${dadosProc.descBloco} / <b><br/> Andar:</b>${dadosProc.andarGuarda}
      - ${dadosProc.descAndar} <b> / Pilha/Palete:</b>${dadosProc.paleteGuarda}
      - ${dadosProc.descPalete} / <b>Caixa:</b>${dadosProc.caixaGuarda}
      - ${dadosProc.descCaixa}
    </p>

    <label class="col-sm-2 text-right">Organizador:</label>
    <p class="col-sm-10">${dadosProc.nomeOrganizador}&nbsp</p>
    <label class="col-xs-2 text-right">RFID:</label> <label
          class="col-xs-1 text-left">${dadosProc.rfid}&nbsp</label> <label
          class="col-xs-2 text-right">Caixa Física:</label> <label
          class="col-xs-1 text-left">${dadosProc.caixaFisica}&nbsp</label>
    <label class="col-xs-2 text-right">Status Guarda:</label>
    <c:choose>
      <c:when test="${dadosProc.statusGuarda == 0}">
        <font class="col-xs-1 label label-success">Armazenado</font>
      </c:when>
      <c:when test="${dadosProc.statusGuarda == 1}">
        <font class="col-xs-1 label label-success">Em cliente</font>
      </c:when>
      <c:when test="${dadosProc.statusGuarda == 2}">
        <font class="col-xs-1 label label-info">Digitalizado</font>
      </c:when>
      <c:when test="${dadosProc.statusGuarda == 9}">
        <span class="col-xs-1 label label-danger">Descartado</span>
      </c:when>
    </c:choose>


  </div>
</c:if>


<div class="breadcrumb-ged clearfix">
  Observação &nbsp | &nbsp
  <button class="btn btn-default btn-xs" type="button"
          onclick="cont();">
    <i class="fa fa-file-pdf-o" aria-hidden="true"></i> Imprimir
  </button>
</div>
<div class="container-fluid">

  <label class="col-sm-1 text-right"></label>

  <div id="print" class="conteudo col-sm-10">${dadosProc.obs}&nbsp</div>
</div>