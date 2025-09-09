<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
    <%@ include file="//includes/head.jsp" %>
    <style>
        /* Tooltip container */
        .tooltip {
            position: relative;
            display: inline-block;
            border-bottom: 1px dotted black; /* If you want dots under the hoverable text */
        }

        /* Tooltip text */
        .tooltip .tooltiptext {
            visibility: hidden;
            width: 120px;
            background-color: black;
            color: #fff;
            text-align: center;
            padding: 5px 0;
            border-radius: 6px;

            /* Position the tooltip text - see examples below! */
            position: absolute;
            z-index: 1;
        }

        /* Show the tooltip text when you mouse over the tooltip container */
        .tooltip:hover .tooltiptext {
            visibility: visible;
        }
    </style>
</head>

<body onload="updateTiposMarca();">
<div id="wrapper">

    <%@ include file="//includes/navbar.jsp" %>

    <div id="page-wrapper">

        <div class="container-fluid">


            <!-- Page Heading -->
            <div class="row">
                <div class="col-lg-12">
                    <h3 class="page-header">
                        <i class="fa fa-fw fa-inbox"></i> Cliente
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

                    <form class="form-horizontal" method="post">

                        <p class="breadcrumb-ged">Dados cadastrais</p>

                        <div class="form-group">
                            <label class="col-sm-2 text-right">STATUS: </label>
                            <div class="col-sm-4">
                                <div class="onoffswitch">
                                    <c:choose>
                                        <c:when test="${dados.status eq 1}">
                                            Ativo
                                        </c:when>
                                        <c:when test="${dados.status eq 0}">
                                            Inativo
                                        </c:when>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-2 text-right">Ultima Atualização: </label>
                            <div class="col-sm-4">
                                ${dados.dataAlteracao}
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-2 text-right">Nome/Empresa:</label>
                            <div class="col-sm-7">
                                ${dados.nome}
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-2 text-right">Nome Fantasia:</label>
                            <div class="col-sm-7">
                                ${dados.nomeFantasia}
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-2 text-right">Inscrição:</label>
                            <div class="col-sm-2">
                                ${dados.rgInscricao}
                            </div>
                            <div class="form-group">
                                <label class="col-sm-2 text-right">CNPJ/CPF:</label>
                                <div class="col-sm-2">
                                    ${dados.cpfCnpj}
                                </div>
                                <div class="col-sm-4 checkCpfCnpj"></div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 text-right">Tipo:</label>
                            <div class="col-sm-2">
                                <c:choose>
                                    <c:when test="${dados.tipoEmpresa eq 1}">
                                        Cliente
                                    </c:when>
                                    <c:when test="${dados.tipoEmpresa eq 2}">
                                        Prospect
                                    </c:when>
                                </c:choose>
                            </div>

                            <div class="form-group">
                                <label class="col-sm-2 text-right">Tipo de Empresa:</label>
                                <div class="col-sm-2">
                                    ${dados.tipo}
                                </div>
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
                        <p class="breadcrumb-ged">Tipos de Serviços</p>

                        <div class="form-group">

                            <label class="col-sm-2 text-right">Tipo Serviços:</label>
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
                                ${clienteTelemarketing}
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
                                ${clienteFinanceiro}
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
                                ${dados.GAVETA_PASTA}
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
                                <c:when test="${not empty dados.enderecoC}">
                                    <tr id="endFaturamento">

                                        <td>${dados.enderecoC}</td>
                                        <td>${dados.complementoC}</td>
                                        <td>${dados.bairroC}</td>
                                        <td>${dados.cepC}</td>
                                        <td>${dados.cidadeC}</td>
                                        <td>${dados.estadoC}</td>
                                        <td>FATURAMENTO</td>
                                    </tr>
                                </c:when>
                            </c:choose>
                            <c:choose>
                                <c:when test="${not empty dados.enderecoR}">
                                    <tr id="endPrincipal">
                                        <td>${dados.enderecoR}</td>
                                        <td>${dados.complementoR}</td>
                                        <td>${dados.bairroR}</td>
                                        <td>${dados.cepR}</td>
                                        <td>${dados.cidadeR}</td>
                                        <td>${dados.estadoR}</td>
                                        <td>PRINCIPAL</td>
                                    </tr>
                                </c:when>
                            </c:choose>
                            <c:choose>
                                <c:when test="${not empty dados.enderecoINPI}">
                                    <tr id="endINPI">
                                        <td>${dados.enderecoINPI}</td>
                                        <td>${dados.complementoINPI}</td>
                                        <td>${dados.bairroINPI}</td>
                                        <td>${dados.cepINPI}</td>
                                        <td>${dados.cidadeINPI}</td>
                                        <td>${dados.estadoINPI}</td>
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
                            <c:forEach var="contato" items="${contatos}">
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
                        <p class="breadcrumb-ged"></p>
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
                            <c:forEach var="socio" items="${dados.socios}">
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
                        <p class="breadcrumb-ged">Ficha Financeira </p>
                        <div class="form-group">
                            <label class="col-sm-6 control-label">Emitir Nota Fiscal?</label>
                            <div class="col-sm-6">
                               <c:if test="${dados.emitirNotaFiscal == 'true'}">Sim</c:if><c:if test="${dados.emitirNotaFiscal == 'false'}">Nao</c:if>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-6 control-label">ISS retido na fonte?</label>
                            <div class="col-sm-6">
                                <c:if test="${dados.issRetidoNaFonte == 'true'}">Sim</c:if>
                                <c:if test="${dados.issRetidoNaFonte == 'false'}">Nao</c:if>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-6 control-label">Boleto e Nota fiscal somente na mesma
                                competência?</label>
                            <div class="col-sm-6">
                                <c:if test="${dados.boletoNotaMesmaCompetencia == 'true'}">Sim</c:if>
                                <c:if test="${dados.boletoNotaMesmaCompetencia == 'false'}">Nao</c:if>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <!-- /.container-fluid -->
    </div>
    <!-- /#page-wrapper -->
</div>
<!-- /#wrapper -->

<script type="text/javascript" src="web-files-new/js-pages/clienteUpd.js"></script>

<%@ include file="//includes/scriptText.jsp" %>
</body>

</html>

<!--

-->
