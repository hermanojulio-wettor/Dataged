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
                        <i class="fa fa-fw fa-inbox"></i> Cliente <small>Cadastro</small>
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

                    <form class="form-horizontal" method="post" id="form-cliente" action="sistema?page=cliente">
                        <input type="hidden" name="action" value="salvarCadastro">

                        <p class="breadcrumb-ged">Dados cadastrais</p>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Nome/Empresa:</label>
                            <div class="col-sm-7">
                                <input type="text" name="nome" value="${dados.nome}"
                                       class="form-control input-sm">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-2 control-label">Nome Fantasia:</label>
                            <div class="col-sm-7">
                                <input type="text" name="nomeFantasia" value="${dados.nomeFantasia}"
                                       class="form-control input-sm">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-2 control-label">Inscrição:</label>
                            <div class="col-sm-2">
                                <input type="text" value="${dados.rgInscricao}" style='text-transform: uppercase'
                                       style='text-transform:uppercase'
                                       name="rgInscricao" class="form-control input-sm">
                            </div>
                            <div class="form-group">
                                <label class="col-sm-2 control-label">CNPJ/CPF:</label>
                                <div class="col-sm-2">
                                    <input type="text" style='text-transform: uppercase'
                                           style='text-transform:uppercase'
                                           name="cpfCnpj" id="cpfCnpjAjax"
                                           maxlength="18" oninput="formatCPFOrCNPJ(this)"
                                           class="form-control input-sm checkCpfCnpjAjax" value="${dados.cpfCnpj}">
                                </div>
                                <div class="col-sm-4 checkCpfCnpj"></div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Tipo:</label>
                            <div class="col-sm-2">
                                <select class="form-control input-sm" name="tipoEmpresa">
                                    <c:choose>
                                        <c:when test="${dados.tipoEmpresa eq 1}">
                                            <option value="2">Prospect</option>
                                        </c:when>
                                        <c:when test="${dados.tipoEmpresa eq 2}">
                                            <option value="2" selected>Prospect</option>
                                        </c:when>
                                        <c:otherwise>
                                            <option value="2">Prospect</option>
                                        </c:otherwise>
                                    </c:choose>
                                </select>
                            </div>

                            <div class="form-group">
                                <label class="col-sm-2 control-label">Tipo de Empresa:</label>
                                <div class="col-sm-2">
                                    <select class="form-control input-sm" name="tipo">
                                        <option value="">--</option>
                                        <option value="PF">PF</option>
                                        <option value="MEI">MEI</option>
                                        <option value="ME">ME</option>
                                        <option value="EPP">EPP</option>
                                        <option value="LTDA-ME">LTDA-ME</option>
                                        <option value="LTDA-EPP">LTDA-EPP</option>
                                        <option value="SS">SS</option>
                                        <option value="SA">SA</option>
                                        <option value="SC">SC</option>
                                        <option value="ENTIDADE SEM FINS LUCRATIVOS">ENTIDADE SEM FINS
                                            LUCRATIVOS
                                        </option>
                                    </select>
                                </div>
                            </div>

                        </div>
                        <%--                        <div class="form-group">--%>
                        <%--                            <label class="col-sm-2 control-label">Inscrição Municipal:</label>--%>
                        <%--                            <div class="col-sm-2"--%>

                        <%--                            >--%>
                        <%--                                <input type="text"--%>
                        <%--                                       class="form-control input-sm">--%>
                        <%--                            </div>--%>
                        <%--                        </div>--%>


                        <p class="breadcrumb-ged">Tipos de Serviço</p>

                        <div class="form-group">


                            <label class="col-sm-2 control-label">Tipo Serviço:</label>
                            <c:choose>
                                <c:when test="${fn:contains(dados.tipoClienteString,'0')}">
                                    <input type="checkbox" name="tipoClienteString" id="tipoMarca"
                                           onclick="updateTiposMarca();" value="0" checked> Marca
                                </c:when>
                                <c:otherwise>
                                    <input type="checkbox" name="tipoClienteString" id="tipoMarca"
                                           onclick="updateTiposMarca();" value="0"> Marca
                                </c:otherwise>
                            </c:choose>
                            <c:choose>
                                <c:when test="${fn:contains(dados.tipoClienteString,'1')}">
                                    <input type="checkbox" name="tipoClienteString" id="tipoPatente"
                                           onclick="updateTiposMarca();" value="1" checked> Patente
                                </c:when>
                                <c:otherwise>
                                    <input type="checkbox" name="tipoClienteString" id="tipoPatente"
                                           onclick="updateTiposMarca();" value="1"> Patente
                                </c:otherwise>
                            </c:choose>
                            <c:choose>
                                <c:when test="${fn:contains(dados.tipoClienteString,'2')}">
                                    <input type="checkbox" name="tipoClienteString" id="tipoAvaliacao"
                                           onclick="updateTiposMarca();" value="2" checked> Avaliação
                                </c:when>
                                <c:otherwise>
                                    <input type="checkbox" name="tipoClienteString" id="tipoAvaliacao"
                                           onclick="updateTiposMarca();" value="2"> Avaliação
                                </c:otherwise>
                            </c:choose>
                            <c:choose>
                                <c:when test="${fn:contains(dados.tipoClienteString,'3')}">
                                    <input type="checkbox" name="tipoClienteString" id="tipoSoftware"
                                           onclick="updateTiposMarca();" value="3" checked> Software
                                </c:when>
                                <c:otherwise>
                                    <input type="checkbox" name="tipoClienteString" id="tipoSoftware"
                                           onclick="updateTiposMarca();" value="3"> Software
                                </c:otherwise>
                            </c:choose>
                            <c:choose>
                                <c:when test="${fn:contains(dados.tipoClienteString,'4')}">
                                    <input type="checkbox" name="tipoClienteString" id="tipoInternacional"
                                           onclick="updateTiposMarca();" value="4" checked> Internacional
                                </c:when>
                                <c:otherwise>
                                    <input type="checkbox" name="tipoClienteString" id="tipoInternacional"
                                           onclick="updateTiposMarca();" value="4"> Internacional
                                </c:otherwise>
                            </c:choose>
                            <c:choose>
                                <c:when test="${fn:contains(dados.tipoClienteString,'5')}">
                                    <input type="checkbox" name="tipoClienteString" id="tipoDAutoral"
                                           onclick="updateTiposMarca();" value="5" checked> D.Autoral
                                </c:when>
                                <c:otherwise>
                                    <input type="checkbox" name="tipoClienteString" id="tipoDAutoral"
                                           onclick="updateTiposMarca();" value="5"> D.Autoral
                                </c:otherwise>
                            </c:choose>
                            <c:choose>
                                <c:when test="${fn:contains(dados.tipoClienteString,'6')}">
                                    <input type="checkbox" name="tipoClienteString" id="tipoJuridico"
                                           onclick="updateTiposMarca();" value="6" checked> Jurídico
                                </c:when>
                                <c:otherwise>
                                    <input type="checkbox" name="tipoClienteString" id="tipoJuridico"
                                           onclick="updateTiposMarca();" value="6"> Jurídico
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <div class="form-group" id="dvMarca">
                            <label class="col-sm-2 control-label">Marca:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="Marca" id="Marca">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListMarca}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        
                                                <div class="form-group" id="dvPatente">
                            <label class="col-sm-2 control-label">Patente:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="Patente" id="Patente">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListMarca}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        
                        <div class="form-group" id="dvAvaliacao">
                            <label class="col-sm-2 control-label">Avaliação:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="Avaliacao" id="Avaliacao">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListMarca}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="form-group" id="dvSoftware">
                            <label class="col-sm-2 control-label">Software:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="Software" id="Software">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListMarca}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        
                        <div class="form-group" id="dvInternacional">
                            <label class="col-sm-2 control-label">Internacional:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="Internacional" id="Internacional">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListMarca}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        
                        <div class="form-group" id="dvdautoral">
                            <label class="col-sm-2 control-label">D.Autoral:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="dautoral" id="dautoral">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListMarca}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        
                        <div class="form-group" id="dvJuridico">

                            <label class="col-sm-2 control-label">Jurídico:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="Juridico" id="Juridico">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListJuridico}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>                                                                     

                        <div class="form-group">
                            <label class="col-sm-2 control-label">SDR:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="Assistente">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListSDR}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Backoffice:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="Backoffice">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListBackoffice}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Financeiro:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="financeiro">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListFinanceiro}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Cobrador:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="Cobrador">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${usuListCobranca}">
                                        <option value="${slList.idUsuario}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <%--						<div class="form-group" id="dvMarca">--%>
                        <%--							<label class="col-sm-2 control-label">Telemarketing:</label>--%>
                        <%--							<div class="col-sm-6">--%>
                        <%--								<select class="form-control input-sm" name="telemarketing" id="telemarketing">--%>
                        <%--									<option value="">--</option>--%>
                        <%--									<c:forEach var="slList" items="${usuList}">--%>
                        <%--										<option value="${slList.idUsuario}">${slList.nome}</option>--%>
                        <%--									</c:forEach>--%>
                        <%--								</select>--%>
                        <%--							</div>--%>
                        <%--						</div>--%>


                        <div class="form-group">
                            <label class="col-sm-2 control-label">Grupo Cliente:</label>
                            <div class="col-sm-6">
                                <select class="form-control input-sm" name="GrupoCliente">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${listaGrupos}">
                                        <option value="${slList.id}">${slList.nome}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Gaveta/Pasta:</label>
                            <div class="col-sm-2">
                                <input type="text" class="form-control input-sm" name="gavetaPasta"
                                       value="${dados.GAVETA_PASTA}">
                            </div>
                        </div>

                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Fund/Nasc:</label>
                            <div class="col-sm-5">
                                <input type="text" name="fundacao" id="datepicker1"
                                class="form-control input-sm" value="${dados.fundacao}">
                            </div>
                        </div> --%>
                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Razão Social:</label>
                            <div class="col-sm-5">
                                <input type="text" style='text-transform: uppercase' name="razaoSocial"
                                    class="form-control input-sm" value="${dados.razaoSocial}">
                            </div>
                        </div> --%>
                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Nome fantasia:</label>
                            <div class="col-sm-5">
                                <input type="text" style='text-transform: uppercase' name="nomeFantasia"
                                    class="form-control input-sm" value="${dados.nomeFantasia}">
                            </div>
                        </div> --%>

                        <%--Lista Enderecos--%>
                        <p class="breadcrumb-ged">Endereço </p>
                        <table class="table table-striped table-hover" id="tabEndereco">
                            <input type="hidden" value="${dados.enderecoC}" name="enderecoC" id="enderecoC"/>
                            <input type="hidden" value="${dados.complementoC}" name="complementoC" id="complementoC"/>
                            <input type="hidden" value="${dados.bairroC}" name="bairroC" id="bairroC"/>
                            <input type="hidden" value="${dados.cepC}" name="cepC" id="cepC"/>
                            <input type="hidden" value="${dados.cidadeC}" name="cidadeC" id="cidadeC"/>
                            <input type="hidden" value="${dados.estadoC}" name="estadoC" id="estadoC"/>

                            <input type="hidden" value="${dados.enderecoR}" name="enderecoR" id="enderecoR"/>
                            <input type="hidden" value="${dados.complementoR}" name="complementoR" id="complementoR"/>
                            <input type="hidden" value="${dados.bairroR}" name="bairroR" id="bairroR"/>
                            <input type="hidden" value="${dados.cepR}" name="cepR" id="cepR"/>
                            <input type="hidden" value="${dados.cidadeR}" name="cidadeR" id="cidadeR"/>
                            <input type="hidden" value="${dados.estadoR}" name="estadoR" id="estadoR"/>

                            <input type="hidden" value="${dados.enderecoINPI}" name="enderecoINPI" id="enderecoINPI"/>
                            <input type="hidden" value="${dados.complementoINPI}" name="complementoINPI"
                                   id="complementoINPI"/>
                            <input type="hidden" value="${dados.bairroINPI}" name="bairroINPI" id="bairroINPI"/>
                            <input type="hidden" value="${dados.cepINPI}" name="cepINPI" id="cepINPI"/>
                            <input type="hidden" value="${dados.cidadeINPI}" name="cidadeINPI" id="cidadeINPI"/>
                            <input type="hidden" value="${dados.estadoINPI}" name="estadoINPI" id="estadoINPI"/>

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
                                    <tr id="endFaturamento" ondblclick="changeEndereco('alterar','faturamento');"
                                        title="Clique duas vezes para editar">

                                        <td>${dados.enderecoC}</td>
                                        <td>${dados.complementoC}</td>
                                        <td>${dados.bairroC}</td>
                                        <td>${dados.cepC}</td>
                                        <td>${dados.cidadeC}</td>
                                        <td>${dados.estadoC}</td>
                                        <td>FATURAMENTO</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <tr id="endFaturamento" ondblclick="changeEndereco('incluir','faturamento');"
                                        title="Clique duas vezes para editar">
                                        <td colspan="7" align="center">Adicionar endereço Faturamento</td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                            <c:choose>
                                <c:when test="${not empty dados.enderecoR}">
                                    <tr id="endPrincipal" ondblclick="changeEndereco('alterar','principal');"
                                        title="Clique duas vezes para editar">
                                        <td>${dados.enderecoR}</td>
                                        <td>${dados.complementoR}</td>
                                        <td>${dados.bairroR}</td>
                                        <td>${dados.cepR}</td>
                                        <td>${dados.cidadeR}</td>
                                        <td>${dados.estadoR}</td>
                                        <td>PRINCIPAL</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <tr id="endPrincipal" ondblclick="changeEndereco('incluir','principal');"
                                        title="Clique duas vezes para editar">
                                        <td colspan="7" align="center">Adicionar endereço Principal</td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                            <c:choose>
                                <c:when test="${not empty dados.enderecoINPI}">
                                    <tr id="endINPI" ondblclick="changeEndereco('alterar','inpi');"
                                        title="Clique duas vezes para editar">
                                        <td>${dados.enderecoINPI}</td>
                                        <td>${dados.complementoINPI}</td>
                                        <td>${dados.bairroINPI}</td>
                                        <td>${dados.cepINPI}</td>
                                        <td>${dados.cidadeINPI}</td>
                                        <td>${dados.estadoINPI}</td>
                                        <td>INIP</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <tr id="endINPI" ondblclick="changeEndereco('incluir','inpi');"
                                        title="Clique duas vezes para editar">
                                        <td colspan="7" align="center">Adicionar endereço INPI</td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                            </tbody>
                        </table>


                        <%-- <div style="display:none;">
                       <p class="page-header header-inter">Endereço Comercial</p>

                       <div class="form-group">
                           <label class="col-sm-2 control-label">Endereço:</label>
                           <div class="col-sm-5">
                               <input type="text" style='text-transform: uppercase' name="enderecoR"
                                   class="form-control input-sm" value="${dados.enderecoR}">
                           </div>
                           <label class="col-sm-1 control-label">Nº:</label>
                           <div class="col-sm-1">
                               <input type="text" style='text-transform: uppercase' name="numeroR"
                                   class="form-control input-sm" value="${dados.numeroR}">
                           </div>
                       </div>
                       <div class="form-group">
                           <label class="col-sm-2 control-label">Complemento:</label>
                           <div class="col-sm-5">
                               <input type="text" style='text-transform: uppercase' name="complementoR"
                                   class="form-control input-sm" value="${dados.complementoR}">
                           </div>
                       </div>
                       <div class="form-group">
                           <label class="col-sm-2 control-label">Bairro:</label>
                           <div class="col-sm-3">
                               <input type="text" style='text-transform: uppercase' name="bairroR"
                                   class="form-control input-sm" value="${dados.bairroR}">
                           </div>
                           <label class="col-sm-1 control-label">Cep:</label>
                           <div class="col-sm-3">
                               <input type="text" style='text-transform: uppercase' name="cepR"
                                   class="form-control input-sm cep" value="${dados.cepC}">
                           </div>
                       </div>
                       <div class="form-group">
                           <label class="col-sm-2 control-label">Estado:</label>
                           <div class="col-sm-3">
                               <select class="form-control input-sm" name="estadoR" id="selectCidadeCliente">
                                   <option value="${dados.estadoRid}">${dados.estadoR}</option>
                                   <option value="0">--</option>
                                   <c:forEach var="estado" items="${listaEstado}">
                                       <option value="${estado.idEstado}">${estado.nomeEstado}</option>
                                   </c:forEach>
                               </select>
                           </div>
                           <label class="col-sm-1 control-label">Cidade:</label>
                           <div class="col-sm-3">
                               <select class="form-control input-sm" name="cidadeR" id="cidadesCliente">
                                   <option value="${dados.cidadeRid}">${dados.cidadeR}</option>
                                   <option value="0">--</option>
                               </select>
                           </div>
                       </div>
                       <hr>
                       </div> --%>

                        <!-- <p class="breadcrumb-ged">Atendimento</p> -->

                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Perfil:</label>
                            <div class="col-sm-5">
                                <input type="text" style='text-transform: uppercase' name="perfilVisita"
                                    class="form-control input-sm" value="${dados.perfil}">
                            </div>
                        </div> --%>
                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Origem:</label>
                            <div class="col-sm-5">
                                <input type="text" style='text-transform: uppercase' name="origemVisita"
                                    class="form-control input-sm" value="${dados.origem}">
                            </div>
                        </div> --%>
                        <%-- 	<div class="form-group">
                                <label class="col-sm-2 control-label">Segmento Mercadológico:</label>
                                <div class="col-sm-5">
                                    <input type="text" style='text-transform: uppercase' name="segmentoVisita"
                                        class="form-control input-sm" value="${dados.segmento}">
                                </div>
                            </div> --%>

                        <%--		<p class="breadcrumb-ged">Telefones</p>

                         <div class="form-group">
                                <label class="col-sm-2 control-label">Tel. Residencial:</label>
                                <div class="col-sm-3">
                                    <input type="text" style='text-transform: uppercase' name="telefoneR"
                                        class="form-control input-sm celular" value="${dados.telefoneRes}">
                                </div>
                                <label class="col-sm-1 control-label"><i class="fa fa-whatsapp"></i> WhatsApp:</label>
                                <div class="col-sm-3">
                                    <input type="text" style='text-transform: uppercase' name="whats"
                                        class="form-control input-sm celular" value="${dados.whatsapp}">
                                </div>
                            </div>
                             <div class="form-group">
                                <label class="col-sm-2 control-label">Tel. Comercial:</label>
                                <div class="col-sm-3">
                                    <input type="text" style='text-transform: uppercase' name="telefoneC"
                                        class="form-control input-sm celular" value="${dados.telefoneCom}">
                                </div>
                                <label class="col-sm-1 control-label">Celular:</label>
                                <div class="col-sm-3">
                                    <input type="text" style='text-transform: uppercase' name="celular"
                                        class="form-control input-sm celular" value="${dados.celular}">
                                </div>
                            </div>

                            <%-- <p class="breadcrumb-ged">Comunicação Eletrônica</p>

                             <div class="form-group">
                                <label class="col-sm-2 control-label">Email 1:</label>
                                <div class="col-sm-5">
                                    <input type="text" name="email" class="form-control input-sm" value="${dados.email}">
                                </div>
                            </div>

                             <div class="form-group">
                                <label class="col-sm-2 control-label">Email 2:</label>
                                <div class="col-sm-5">
                                    <input type="text" name="email" class="form-control input-sm" value="${dados.email}">
                                </div>
                            </div>

                            <%-- <div class="form-group">
                                <label class="col-sm-2 control-label">Email para Informações sobre Pagamentos:</label>
                                <div class="col-sm-5">
                                    <input type="text" name="emailPag" class="form-control input-sm" value="${dados.emailPag}">
                                </div>
                            </div> --%>
                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Email 1:</label>
                            <div class="col-sm-5">
                                <input type="text" name="email1" class="form-control input-sm" value="${dados.email1}">
                            </div>
                        </div> --%>
                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Email 2:</label>
                            <div class="col-sm-5">
                                <input type="text" name="email2" class="form-control input-sm" value="${dados.email2}">
                            </div>
                        </div> --%>
                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Site:</label>
                            <div class="col-sm-5">
                                <input type="text" name="site" class="form-control input-sm" value="${dados.site}">
                            </div>
                        </div> --%>
                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Redes Sociais:</label>
                            <div class="col-sm-5">
                                <input type="text" name="redesSociais" class="form-control input-sm" value="${dados.redesSociais}">
                            </div>
                        </div> --%>


                        <!-- <hr> -->
                        <div class="form-group">
                            <div class="col-sm-6 col-xs-9">
                                <button class="btn btn-success" type="submit">Cadastrar cliente</button>
                            </div>
                        </div>

                        <br>

                    </form>
                </div>

            </div>


        </div>
        <!-- /.container-fluid -->

    </div>
    <!-- /#page-wrapper -->

</div>
<!-- /#wrapper -->
<%--Modal Endereco--%>
<div class="modal fade" id="editarEndereco" tabindex="-1" role="dialog"
     aria-labelledby="editarEnderecoLabel">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal"
                        aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
                <h4 class="modal-title" id="editarEnderecoLabel">
                    <span class="fa fa-inbox"></span> Editar Endereço
                </h4>
            </div>
            <div class="modal-body" style="height: 300px;">
                <form class="form-horizontal">
                    <div class="form-group">
                        <label for="inputCep" class="col-sm-2 control-label">CEP: </label>
                        <div class="col-sm-3">
                            <input type="text" name="cep" id="inputCep" class="form-control input-sm" value="" size="10"
                                   maxlength="9"
                                   onblur="pesquisacep(this.value);">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="inputEndereco" class="col-sm-2 control-label">Endereço: </label>
                        <div class="col-sm-10">
                            <input type="text" name="endereco" id="inputEndereco" class="form-control input-sm"
                                   value="">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="inputComplemento" class="col-sm-2 control-label">Complemento: </label>
                        <div class="col-sm-10">
                            <input type="text" name="complemento" id="inputComplemento" class="form-control input-sm"
                                   value="">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="inputBairro" class="col-sm-2 control-label">Bairro: </label>
                        <div class="col-sm-10">
                            <input type="text" name="bairro" id="inputBairro" class="form-control input-sm" value="">
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="inputEstado" class="col-sm-2 control-label">Estado: </label>
                        <div class="col-sm-5">
                            <select class="form-control input-sm" name="estado" id="inputEstado"
                                    onchange="loadCidades(this.value)">
                                <c:forEach var="slList" items="${listaEstado}">
                                    <option value="${slList.idEstado}">${slList.nomeEstado}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="inputCidade" class="col-sm-2 control-label">Cidade: </label>
                        <div class="col-sm-5">
                            <select class="form-control input-sm" name="cidade" id="inputCidade">
                                <option value=''>Selecione o Estado</option>
                            </select>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button class="btn btn-success" id="btnAddEndereco" type="button" tipoEndereco=""
                        onclick="salvarEndereco(this.getAttribute('tipoEndereco'));" type="button" data-dismiss="modal">
                    Salvar
                </button>
                <button class="btn btn-danger" id="btnDelEndereco" tipoEndereco=""
                        onclick="deleteEndereco(this.getAttribute('tipoEndereco'));" type="button" data-dismiss="modal">
                    Deletar
                </button>
                <button class="btn btn-default" id="btnCancelEndereco" type="button" data-dismiss="modal">Cancelar
                </button>
            </div>
        </div>
    </div>
</div>
<%--Modal Contato--%>
<div class="modal fade" id="editarContato" tabindex="-1" role="dialog"
     aria-labelledby="editarContatoLabel">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal"
                        aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
                <h4 class="modal-title" id="editarContatoLabel">
                    <span class="fa fa-inbox"></span> Editar Contato
                </h4>
            </div>
            <div class="modal-body">
                <form class="form-horizontal">
                    <div class="form-group">
                        <label for="nomeContato" class="col-sm-2 control-label">Nome: </label>
                        <div class="col-sm-10">
                            <input type="text" name="nomeContato" id="nomeContato" class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="cargoContato" class="col-sm-2 control-label">Cargo/Setor:</label>
                        <div class="col-sm-10">
                            <input type="text" name="cargoContato" id="cargoContato" class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="emailContato" class="col-sm-2 control-label">Email:</label>
                        <div class="col-sm-10">
                            <input type="text" name="emailContato" id="emailContato" class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="telefoneContato1" class="col-sm-2 control-label">Telefone 1:</label>
                        <div class="col-sm-10">
                            <input type="text" name="telefoneContato1" id="telefoneContato1"
                                   class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="telefoneContato2" class="col-sm-2 control-label">Telefone 2:</label>
                        <div class="col-sm-10">
                            <input type="text" name="telefoneContato2" id="telefoneContato2"
                                   class="form-control input-sm">
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button class="btn btn-success" id="btnAddContato" type="button" tipoContato=""
                        onclick="salvarContato(this.getAttribute('tipoContato'));" type="button" data-dismiss="modal">
                    Salvar
                </button>
                <button class="btn btn-danger" id="btnDelContato" tipoContato=""
                        onclick="deleteContato(this.getAttribute('tipoContato'));" type="button" data-dismiss="modal">
                    Deletar
                </button>
                <button class="btn btn-default" id="btnCancelContato" type="button" data-dismiss="modal">Cancelar
                </button>
            </div>
        </div>
    </div>
</div>
<%--Modal Socio--%>
<div class="modal fade" id="novoSocios" tabindex="-1" role="dialog"
     aria-labelledby="myModalLabel">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal"
                        aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
                <h4 class="modal-title" id="myModalLabel">
                    <span class="fa fa-inbox"></span> Socios / Representantes Legais
                </h4>
            </div>
            <div class="modal-body" id="sociosCadAjax">
                <form class="form-horizontal" id="form-socios">
                    <input type="hidden" name="clienteCNPJCPF" id="clienteCNPJCPF" value="${dados.cpfCnpj}">
                    <input type="hidden" name="socioCodigo" id="socioCodigo" value="">
                    <div class="form-group">
                        <label class="col-sm-2 control-label">Nome:</label>
                        <div class="col-sm-10">
                            <input type="text" name="cadSocioNome" size="60" id="cadSocioNome"
                                   class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-sm-2 control-label">Cargo:</label>
                        <div class="col-sm-10" id="cargoS">
                            <input type="text" name="cadSocioCargo" size="40" id="cadSocioCargo"
                                   class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-sm-2 control-label">Profissão:</label>
                        <div class="col-sm-10" id="profissaoS">
                            <input type="text" name="cadSocioProfissao" size="60" id="cadSocioProfissao"
                                   class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-sm-2 control-label">Email:</label>
                        <div class="col-sm-10" id="emailS">
                            <input type="email" name="cadSocioEmail" size="50" id="cadSocioEmail"
                                   class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-sm-2 control-label">CPF:</label>
                        <div class="col-sm-10" id="cpfS">
                            <input type="text" name="cadSocioCPF" onkeydown="this.value = cpf(this.value)" size="14"
                                   id="cadSocioCPF" class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-sm-2 control-label">RG:</label>
                        <div class="col-sm-10" id="rgS">
                            <input type="text" name="cadSocioRG" size="30" id="cadSocioRG"
                                   class="form-control input-sm">
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-sm-2 control-label">Fund/Nasci:</label>
                        <div class="col-sm-8" id="Fund">
                            <div class="col-sm-5">
                                <input type="text" id="cadSocioDTNascimento"
                                       class="form-control input-sm data" size="10" name="cadSocioDTNascimento"
                                       placeholder="DD/MM/AAAA">
                            </div>
                        </div>
                    </div>

                    <div id="msgReturn" style="display:none;">
                    </div>
                    <div class="form-group">
                        <div class="col-sm-6 col-xs-9">
                            <button class="btn btn-success" id="btnAddSocio" type="button" onclick="cadSocio();">
                                Incluir
                            </button>
                            <button class="btn btn-success" id="btnAltSocio" type="button" onclick="altSocio();">
                                Alterar
                            </button>
                            <button class="btn btn-danger" id="btnDelSocio" type="button" onclick="delSocio();">
                                Excluir
                            </button>
                            <button class="btn btn-default" type="button" data-dismiss="modal">Cancelar</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<jsp:useBean id="currentTime" class="java.util.Date"/>
<script type="text/javascript" src="web-files-new/js-pages/clienteUpd.js?v=${currentTime.time}"></script>

</body>

</html>

<!--

-->
