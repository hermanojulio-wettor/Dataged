<jsp:useBean id="dadosCliente" scope="request" type="dataged.model.ClienteModel"/>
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
<br>
<form class="form-horizontal" method="post">
  <p class="breadcrumb-ged">Dados cadastrais</p>

  <div class="form-group">
    <label class="col-sm-2 text-right">STATUS: </label>
    <div class="col-sm-10">
      <div class="onoffswitch">
        <c:choose>
          <c:when test="${dadosCliente.status eq 1}">
            Ativo
          </c:when>
          <c:when test="${dadosCliente.status eq 0}">
            Inativo
          </c:when>
        </c:choose>
      </div>
    </div>
  </div>
  <div class="form-group">
    <label class="col-sm-2 text-right">Nome/Empresa:</label>
    <div class="col-sm-7">
      ${dadosCliente.nome}
    </div>
  </div>
  <div class="form-group">
    <label class="col-sm-2 text-right">Nome Fantasia:</label>
    <div class="col-sm-7">
      ${dadosCliente.nomeFantasia}
    </div>
  </div>
  <div class="form-group">
    <label class="col-sm-2 text-right">Inscrição:</label>
    <div class="col-sm-2">
      ${dadosCliente.rgInscricao}
    </div>
    <div class="form-group">
      <label class="col-sm-2 text-right">CNPJ/CPF:</label>
      <div class="col-sm-2">
        ${dadosCliente.cpfCnpj}
      </div>
      <div class="col-sm-4 checkCpfCnpj"></div>
    </div>
  </div>
  <div class="form-group">
    <label class="col-sm-2 text-right">Tipo:</label>
    <div class="col-sm-2">
      <c:choose>
        <c:when test="${dadosCliente.tipoEmpresa eq 1}">
          Cliente
        </c:when>
        <c:when test="${dadosCliente.tipoEmpresa eq 2}">
          Prospect
        </c:when>
      </c:choose>
    </div>

    <div class="form-group">
      <label class="col-sm-2 text-right">Tipo de Empresa:</label>
      <div class="col-sm-2">
        ${dadosCliente.tipo}
      </div>
    </div>

    <div class="form-group">
      <label class="col-sm-2 text-right">Documento Principal:</label>
      <div class="col-sm-2">
        <c:if test="${not empty documentoPrincipal}">
          <a href="sistema?page=processo&action=visualizar&registro=${documentoPrincipal.numPro}&numPro=${documentoPrincipal.numPro}&processo=${documentoPrincipal.numero}&flag=1&assunto=${documentoPrincipal.codAss}">${documentoPrincipal.numero}</a>
        </c:if>
      </div>
    </div>
  </div>

  <p class="breadcrumb-ged">Tipos de Serviços</p>

  <div class="form-group">

    <label class="col-sm-2 text-right">Tipo Serviço:</label>
    <div class="col-sm-10">
      ${tipoClienteString}
    </div>
  </div>
  <c:if test="${not empty clienteMarca}">
    <div class="form-group" id="dvMarca">
      <label class="col-sm-2 text-right">Marca:</label>
      <div class="col-sm-6">
          ${clienteMarca}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clienteTelemarketing}">
    <div class="form-group" id="dvMarca">
      <label class="col-sm-2 text-right">SDR:</label>
      <div class="col-sm-6">
          ${clienteTelemarketing.nome}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clientePatente}">
    <div class="form-group" id="dvPatente">
      <label class="col-sm-2 text-right">Patente:</label>
      <div class="col-sm-6">
          ${clientePatente}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clienteAvaliacao}">
    <div class="form-group" id="dvAvaliacao">
      <label class="col-sm-2 text-right">Avaliação:</label>
      <div class="col-sm-6">
          ${clienteAvaliacao}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clienteInternacional}">
    <div class="form-group" id="dvInternacional">
      <label class="col-sm-2 text-right">Internacional:</label>
      <div class="col-sm-6">
          ${clienteInternacional}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clienteSoftware}">
    <div class="form-group" id="dvSoftware">
      <label class="col-sm-2 text-right">Software:</label>
      <div class="col-sm-6">
          ${clienteSoftware}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clienteDautoral}">
    <div class="form-group" id="dvdautoral">
      <label class="col-sm-2 text-right">D.Autoral:</label>
      <div class="col-sm-6">
          ${clienteDautoral}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clienteJuridico}">
    <div class="form-group" id="dvJuridico">
      <label class="col-sm-2 text-right">Jurídico:</label>
      <div class="col-sm-6">
          ${clienteJuridico}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clienteAssistente}">
    <div class="form-group" id="dvAssistente">
      <label class="col-sm-2 text-right">Assistente:</label>
      <div class="col-sm-6">
          ${clienteAssistente}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clienteBackoffice}">
    <div class="form-group" id="dvBackoffice">
      <label class="col-sm-2 text-right">Backoffice:</label>
      <div class="col-sm-6">
          ${clienteBackoffice}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clienteCobrador}">
    <div class="form-group" id="dvCobrador">
      <label class="col-sm-2 text-right">Cobrador:</label>
      <div class="col-sm-6">
          ${clienteCobrador}
      </div>
    </div>
  </c:if>
  <c:if test="${not empty clienteGrupoCliente}">
    <div class="form-group" id="dvGrupoCliente">
      <label class="col-sm-2 text-right">Grupo Cliente:</label>
      <div class="col-sm-6">
          ${clienteGrupoCliente}
      </div>
    </div>
  </c:if>

  <div class="form-group">
    <label class="col-sm-2 text-right">Gaveta/Pasta:</label>
    <div class="col-sm-2">
      ${dadosCliente.GAVETA_PASTA}
    </div>
  </div>

  <%--Lista Enderecos--%>
  <p class="breadcrumb-ged">Endereço </p>
  <table class="table table-striped table-hover" id="tabEndereco">
    <thead>
    <tr>
      <th>Endereço</th>
      <th>Complemento</th>
      <th>Bairro</th>
      <th>Cep</th>
      <th>Cidade</th>
      <th>Estado</th>
      <th>Tipo</th>
    </tr>
    </thead>
    <tbody id="enderecos">
    <c:choose>
      <c:when test="${not empty dadosCliente.enderecoC}">
      
        <tr id="endFaturamento">

          <td>${dadosCliente.enderecoC}</td>
          <td>${dadosCliente.complementoC}</td>
          <td>${dadosCliente.bairroC}</td>
          <td>${dadosCliente.cepC}</td>
          <td>${dadosCliente.cidadeC}</td>
          <td>${dadosCliente.estadoC}</td>
          <td>FATURAMENTO</td>
        </tr>
      </c:when>
    </c:choose>
    <c:choose>
      <c:when test="${not empty dadosCliente.enderecoR}">
        <tr id="endPrincipal">
          <td>${dadosCliente.enderecoR}</td>
          <td>${dadosCliente.complementoR}</td>
          <td>${dadosCliente.bairroR}</td>
          <td>${dadosCliente.cepR}</td>
          <td>${dadosCliente.cidadeR}</td>
          <td>${dadosCliente.estadoR}</td>
          <td>PRINCIPAL</td>
        </tr>
      </c:when>
    </c:choose>
    <c:choose>
      <c:when test="${not empty dadosCliente.enderecoINPI}">
        <tr id="endINPI">
          <td>${dadosCliente.enderecoINPI}</td>
          <td>${dadosCliente.complementoINPI}</td>
          <td>${dadosCliente.bairroINPI}</td>
          <td>${dadosCliente.cepINPI}</td>
          <td>${dadosCliente.cidadeINPI}</td>
          <td>${dadosCliente.estadoINPI}</td>
          <td>INIP</td>
        </tr>
      </c:when>
    </c:choose>
    </tbody>
  </table>

  <%--Lista Contatos--%>
  <p class="breadcrumb-ged">Contatos</p>
  <table class="table table-striped table-hover" id="tabContatos">
    <thead>
    <tr>
      <th>Nome</th>
      <th>Cargo</th>
      <th>Email</th>
      <th>Telefone 1</th>
      <th>Telefone 2</th>
      <th>Principal</th>
      <th>Envio de email</th>
    </tr>
    </thead>
    <tbody id="contatos">
    <c:forEach var="contato" items="${listaContatos}">
      <tr>
        <td>${contato.nome}</td>
        <td>${contato.cargo}</td>
        <td>${contato.email}</td>
        <td>${contato.telefone1}</td>
        <td>${contato.telefone2}</td>
        <td>${contato.principal ? "Sim" : "Não"}</td>
        <td>${contato.enviarEmail ? "Sim" : "Não"}</td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
  <%--Lista Socios--%>
  <p class="breadcrumb-ged">S&oacute;cio</p>
  <table class="table table-striped table-hover" id="tabela">
    <thead>
    <tr>
      <th>Nome</th>
      <th>Cargo/Setor</th>
      <th>Email</th>
      <th>profissão</th>
      <th>RG</th>
      <th>CPF</th>
      <th>Fund/Nasci</th>
    </tr>
    </thead>
    <tbody id="tabSocios">
    <c:forEach var="socio" items="${dadosCliente.socios}">
      <tr>
        <td>${socio.nomeSocio}</td>
        <td>${socio.cargo}</td>
        <td>${socio.email}</td>
        <td>${socio.profissao}</td>
        <td>${socio.rgSocio}</td>
        <td>${socio.cpfSocio}</td>
        <td>${socio.dtNascimentoFormatada}</td>
      </tr>
    </c:forEach>
    </tbody>
  </table>

  <p class="breadcrumb-ged">Pendências </p>
  <table class="table" id="tabela">
    <thead>
    <tr>
      <th>Pendências financeiras</th>
      <th>Cliente</th>
      <th>Situação</th>
      <th>valor</th>
    </tr>
    </thead>
    <tbody class='borderless'>
    </tbody>
  </table>
</form>