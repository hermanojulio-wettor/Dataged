<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 10:10
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<c:choose>
    <c:when test="${OsExists}">
        <form class="form-horizontal" method="post"
              action="sistema?page=tramita">
            <input type="hidden" name="action" value="os">
            <input type="hidden" name="cpfCnpj" id="cpfCnpj" value="${dadosCliente.cpfCnpj}">
            <input type="hidden" name="registro" id="registro" value="${dadosProc.numPro}">
            <input type="hidden" name="queryString" id="queryString" value="${queryString}">
            <input type="hidden" name="os"
                   value="${dadosProc.numero}"> <input type="hidden"
                                                       name="assunto"
                                                       value="${dadosProc.codAss}">
            <input
                    type="hidden" name="registro" value="${dadosProc.numPro}">
            <br>
            <p class="breadcrumb-ged">Cadastro de Pesquisa de marca | <a
                    href="sistema?page=parecer&action=gerarPDFPesquisaMarca&numPro=${dadosProc.numPro}" target="_blank"
                    class="btn btn-default btn-xs">Gerar PDF</a></p>

            <div class="form-horizontal">
                <div class="form-group">
                    <label class="col-xs-2 text-right">Cliente:</label>
                    <div class="col-sm-10">
                            ${dadosCliente.nome}
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 text-right">Número da OS: </label>
                    <div class="col-sm-10">
                            ${dadosProc.numero}
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 text-right">SDR: </label>
                    <div class="col-sm-10">
                            ${osTelemarketing.nome}
                    </div>
                </div>

                <div class="form-group">
                    <label class="col-sm-2 text-right">Solicitante: </label>
                    <div class="col-sm-10">
                            ${osSolicitante.nome}
                    </div>
                </div>
                <c:if test="${(noSetorPesquisa == false && not empty despacharProcesso  && existeParecer == false) || editarPesquisaMarca == true}">
                <p class="breadcrumb-ged">Importações de dados:</p>
                <div class="form-group">
                    <label class="col-sm-2 control-label">Importar dados do
                        Atendimento:</label>
                    <div class="col-sm-2">
                        <input type="text" name="numAtendimento" id="numAtendimento" class="form-control input-sm">
                    </div>
                    <div class="col-sm-2 col-xs-2">
                        <button type="button"
                                onclick="functionsOs.marca.importar(document.getElementById('numAtendimento').value,${dadosProc.numPro})">
                            Importar
                        </button>
                    </div>
                </div>
                </c:if>
                <p class="breadcrumb-ged">Cadastro de Pesquisas:</p>
                <table class="table" style="display:nome;" id="tabela" width="100%">
                    <thead>
                    <tr>
                        <th>Marca</th>
                        <th class="text-center">NCL</th>
                        <th class="text-center">Valor</th>
                        <th>Nº Processo</th>
                        <th>Apresentaçao</th>
                        <th>Nº Marca:</th>
                    </tr>
                    </thead>
                    <tbody class='borderless' id="bodyMarcasOS"></tbody>
                </table>
                <c:if test="${(noSetorPesquisa == false && not empty despacharProcesso  && existeParecer == false) || editarPesquisaMarca == true}">
                <p class="breadcrumb-ged">Inclusão de nova marca</p>
                    <%--                <div class=" col-sm-6">--%>
                <p>A(S) MARCA(S) DEVE(M) SER TRANSCRITA(S) DA FORMA INFORMADA PELO
                    CLIENTE, INCLUINDO ABREVIATURAS E TERMOS COMUNS</p>

                <div class="form-group col-sm-12" id="inputmarcaOS">
                    <label class="col-sm-2 control-label" for="marca">Marca:</label>
                    <div class="col-sm-8">
                        <input type="text" id="marca"
                               onchange="functionsOs.marca.checkExists(this.value,${dadosProc.numPro})" name="marca"
                               class="form-control input-sm">
                    </div>
                </div>
                <div class="form-group col-sm-12" id="inputNcl">
                    <label class="col-sm-2 control-label" for="classe_int">NCL:</label>
                    <div class="col-sm-2">
                        <select id="classe_int" class="form-control" name="classe_int"
                                onchange="functionsOs.form.loadNCLDesc(this.value);$('#area_int').val('');">
                            <option value="">---</option>
                            <% for (int i = 1; i <= 45; i += 1) { %>
                            <% if (i < 10) {%>
                            <option value="0<%=i%>">0<%=i%>
                            </option>
                            <%} else {%>
                            <option value="<%=i%>"><%=i%>
                            </option>
                            <%}%>
                            <% } %>
                        </select>
                    </div>
                </div>
                <div class="form-group col-sm-12" id="inputDescNCL">
                    <label class="col-sm-2 control-label" for="DescNCL"></label>
                    <div class="col-sm-8" style="margin-bottom: 10px;">
                        <select id="DescNCL" class="form-control" name="DescNCL" multiple
                                onclick="functionsOs.form.Exibir_Classe(this.value);">
                        </select>
                    </div>
                </div>
                <div class="form-group col-sm-12">
                    <div class="col-sm-2 text-right">
                        <label for="area_int">Área de interesse:</label>
                    </div>
                    <div class="col-sm-8">
                        <textarea id="area_int" class="form-control" name="area_int" rows="5" cols="50"></textarea>
                    </div>
                </div>
                <div class="form-group col-sm-12">
                    <div class="col-sm-2 text-right">
                        <label for="apresentacao">Apresentaçao:</label>
                    </div>
                    <div class="col-sm-3">
                        <select name="apresentacao" id="apresentacao" class="form-control">
                            <c:forEach var="apresentacao" items="${apresentacoes}">
                                <option value="${apresentacao}">${apresentacao.descricao}</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>
                <div class="form-group col-sm-12" id="inputValor">
                    <label class="col-sm-2 control-label" for="valor">Valor:</label>
                    <div class="input-group col-sm-2" style="padding-left: 16px;">
                        <span class="input-group-addon">$</span>
                        <input type="text" data-mask="#.##0,00" data-mask-reverse="true" id="valor" name="valor"
                               class="form-control input-sm">
                    </div>
                </div>

                <div class="form-group col-sm-12">
                    <label class="col-sm-2 control-label" for="marca_processo">Processo:</label>
                    <div class="col-sm-4" style="margin-bottom: 10px;">
                        <input type="text" id="marca_processo" name="marca_processo" class="form-control input-sm">
                    </div>
                </div>
                <div class="form-group col-sm-12" id="inputIdioma">
                    <label class="col-sm-2 control-label">Idioma:</label>
                    <div class="col-sm-3" style="margin-bottom: 10px;">
                        <input type="text" id="idioma" name="idioma" class="form-control input-sm">
                    </div>
                </div>

                <div class="form-group col-sm-12" id="inputTraducao">
                    <label class="col-sm-2 control-label" for="traducao">Tradução:</label>
                    <div class="col-sm-4" style="margin-bottom: 10px;">
                        <input type="text" id="traducao" name="traducao" class="form-control input-sm">
                    </div>
                </div>


                <div class="form-group col-sm-12">
                    <label class="col-sm-2 control-label"></label>
                    <div class="col-sm-4" style="display:none"
                         style="margin-bottom: 10px;">
                        <input type="text" class="form-control input-sm" id="ghost">
                    </div>
                </div>
                    <%--                </div>--%>
                    <%--                <div class="col-sm-6">--%>

                    <%--                </div>--%>

                <div class="form-group col-sm-12 text-center">
                    <button class="btn btn-success" type="button" onclick="functionsOs.marca.save(${numPro})">
                        Incluir
                    </button>
                </div>
                <div class="form-group"></div>
                </c:if>
                <p class="breadcrumb-ged">Forma de pagamento</p>
                <div class="form-group">
                    <c:choose>
                    <c:when test="${(noSetorPesquisa == false && not empty despacharProcesso  && existeParecer == false) || editarPesquisaMarca == true}">
                    <label class="col-sm-2 control-label">Forma Pagamento:</label>
                    <div class="col-sm-10">
                        <input type="radio" name="forma_pgto" value="1"
                        <c:if test="${os.formaPgto == 1}">
                               checked
                        </c:if>
                               onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Cartão de Credito Maquininha
                        <input type="radio" name="forma_pgto" value="2"
                        <c:if test="${os.formaPgto == 2}">
                               checked
                        </c:if>
                               onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Dinheiro
                        <input type="radio" name="forma_pgto" value="3"
                        <c:if test="${os.formaPgto == 3}">
                               checked
                        </c:if>
                               onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Debito
                        <input type="radio" name="forma_pgto" value="4"
                        <c:if test="${os.formaPgto == 4}">
                               checked
                        </c:if>
                               onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Pix
                        <input type="radio" name="forma_pgto" value="5"
                        <c:if test="${os.formaPgto == 5}">
                               checked
                        </c:if>
                               onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Cartão de Credito Link
                        <input type="radio" name="forma_pgto"
                        <c:if test="${os.formaPgto == 6}">
                               checked
                        </c:if>
                               value="6" onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Transferencia Bancaria
                        <input type="radio" name="forma_pgto"
                        <c:if test="${os.formaPgto == 7}">
                               checked
                        </c:if>
                               value="7" onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Boleto
                        <input type="radio" name="forma_pgto"
                        <c:if test="${os.formaPgto == 8}">
                               checked
                        </c:if>
                               value="8" onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Cortesia
                        <input type="radio" name="forma_pgto" value="9"
                        <c:if test="${os.formaPgto == 9}">
                               checked
                        </c:if>
                               onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Desc Honorários
                        </c:when>
                        <c:otherwise>
                            <label class="col-sm-2 text-right">Forma Pagamento:</label>
                            <div class="col-sm-10">
                                <c:choose>
                                    <c:when test="${os.formaPgto == 1}">
                                        Cartão de Credito Maquininha
                                    </c:when>
                                    <c:when test="${os.formaPgto == 2}">
                                        Dinheiro
                                    </c:when>
                                    <c:when test="${os.formaPgto == 3}">
                                        Debito
                                    </c:when>
                                    <c:when test="${os.formaPgto == 4}">
                                        Pix
                                    </c:when>
                                    <c:when test="${os.formaPgto == 5}">
                                        Cartão de Credito Link
                                    </c:when>
                                    <c:when test="${os.formaPgto == 6}">
                                        Transferencia Bancaria
                                    </c:when>
                                    <c:when test="${os.formaPgto == 7}">
                                        Boleto
                                    </c:when>
                                    <c:when test="${os.formaPgto == 8}">
                                        Cortesia
                                    </c:when>
                                    <c:when test="${os.formaPgto == 9}">
                                        Desc Honorários
                                    </c:when>
                                </c:choose>
                            </div>
                        </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="form-group" id="vencimento"
                         style="<c:if test="${os.formaPgto == 6}">display: none </c:if>">
                        <c:choose>
                            <c:when test="${(noSetorPesquisa == false && not empty despacharProcesso && existeParecer == false) || editarPesquisaMarca == true}">
                                <label class="col-sm-2 control-label">Vencimento:</label>
                                <div class="col-sm-2">
                                    <input type="text"
                                           class="form-control input-sm data" name="vencimentoBoleto"
                                           id="vencimentoBoleto"
                                           value="${dataVencimentoOS}"
                                           placeholder="DD/MM/AAAA">

                                </div>
                            </c:when>
                            <c:otherwise>
                                <label class="col-sm-2 text-right">Vencimento:</label>
                                <div class="col-sm-2">
                                        ${dataVencimentoOS}
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <p class="breadcrumb-ged">Observações</p>
                    <div class="form-group">
                        <div class="col-sm-12">
                            <c:choose>
                                <c:when test="${(noSetorPesquisa == false && not empty despacharProcesso && existeParecer == false) || editarPesquisaMarca == true}">
                        <textarea id="texto" class="richEditor" name="texto"
                                  rows="5" cols="100%">
                                ${os.obsOrd}
                        </textarea>
                                </c:when>
                                <c:otherwise>
                                    ${os.obsOrd}
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>

                    <div class="form-group">
                        <div class="col-sm-12 text-center">
                            <c:if test="${(noSetorPesquisa == false && not empty despacharProcesso && existeParecer == false) || editarPesquisaMarca == true}">
                                <button class="btn btn-success" id="btnAltOS" type="button"
                                        onclick="functionsOs.pesquisaMarca.update()">Salvar
                                </button>
                                <button class="btn btn-warning" id="btnSendOS" type="button"
                                        onclick="functionsOs.pesquisaMarca.enviar()">
                                    Enviar
                                </button>
                            </c:if>
                        </div>
                    </div>
                </div>
        </form>
        <form method="post" action="sistema?page=workflow" id="form-despacharPesq">
            <input type="hidden" name="action" value="despacharPesquisa">
            <input type="hidden" name="numPro" value="${numPro}">
            <input type="hidden" name="processo" value="${dadosProc.numero}">
            <input type="hidden" name="idTrami" value="${idTrami}">
            <input type="hidden" name="sequencial" value="${sequencial}">
            <input type="hidden" name="assunto" value="${dadosProc.descAssunto}">
            <input type="hidden" name="Cliente" value="${dadosProc.nomeCli}">
            <input type="hidden" name="prioridade" id="prioridade" value="0">
            <input type="hidden" name="flag" value="1">
        </form>
    </c:when>
    <c:otherwise>
        <form class="form-horizontal" method="post"
              action="#">
            <input type="hidden" name="os" value="${dadosProc.numero}">
            <input type="hidden" name="cpfCnpj" id="cpfCnpj" value="${dadosCliente.cpfCnpj}">
            <input type="hidden" name="registro" id="registro" value="${dadosProc.numPro}">
            <input type="hidden" name="queryString" id="queryString" value="${queryString}">
            <br>
            <div class="form-group">
                <label class="col-sm-2 control-label">Empresas:</label>
                <div class="col-sm-5">
                    <select readonly="readonly" aria-disabled="true" class="form-control input-sm" name="cod_grupo"
                            id="cod_grupo"
                            onchange="functionsOs.form.loadUsers(this.value)" required>
                        <c:forEach var="slList" items="${orgList}">
                            <option value="${slList.codGrupo}">${slList.razaoSocial}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label class="col-sm-2 control-label">Solicitante:</label>
                <div class="col-sm-5">
                    <select readonly="readonly" aria-disabled="true" class="form-control input-sm" name="cod_sub"
                            id="cod_sub" required>
                        <option value="${dadosCliente.marca}">${clienteMarca}</option>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label class="col-sm-2 control-label">SDR:</label>
                <div class="col-sm-5">
                    <select readonly="readonly" aria-disabled="true" class="form-control input-sm" name="tlmk" id="tlmk"
                            required>
                        <option value="${dadosCliente.assistente}">${clienteTelemarketing.nome}</option>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label class="col-sm-2 control-label">Forma Pagamento:</label>
                <div class="col-sm-10">
                    <input type="radio" name="forma_pgto" value="1"
                           onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Cartão de Credito Maquininha&nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="radio" name="forma_pgto" value="2"
                            onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Dinheiro&nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="radio" name="forma_pgto" value="3"
                            onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Debito&nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="radio" name="forma_pgto" value="4"
                            onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Pix&nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="radio" name="forma_pgto" value="5"
                            onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Cartão de Credito Link&nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="radio" name="forma_pgto" value="6"
                            onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Transferencia Bancaria&nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="radio" name="forma_pgto" value="7"
                            onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Boleto&nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="radio" name="forma_pgto" value="8"
                            onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Cortesia&nbsp;&nbsp;&nbsp;&nbsp;
                    <input type="radio" name="forma_pgto" value="9"
                            onclick="functionsOs.form.mantemVencimentoBoleto(this)"> Desc Honorários&nbsp;&nbsp;&nbsp;&nbsp;
                </div>
            </div>
            <div class="form-group" id="vencimento" style="display: none">
                <label class="col-sm-2 control-label">Vencimento:</label>
                <div class="col-sm-2">
                    <input type="text"
                           class="form-control input-sm data" name="vencimentoBoleto" id="vencimentoBoleto" value=""
                           placeholder="DD/MM/AAAA">
                </div>
            </div>
            <div class="form-group">
                <label class="col-sm-2 control-label">Observação:</label>
                <div class="col-sm-10">
                    <textarea name="texto" class="ckeditor"></textarea>
                </div>
            </div>
            <div class="form-group">
                <div class="col-sm-12  text-center">
                    <button class="btn btn-success" type="button" id="sendFormOS1" onclick="functionsOs.form.sendFormOS1();">Salvar
                    </button>
                </div>
            </div>
        </form>
    </c:otherwise>
</c:choose>
<c:if test="${(noSetorPesquisa == false && not empty despacharProcesso  && existeParecer == false) || editarPesquisaMarca == true}">
    <div class="modal fade" id="modalAltOS" tabindex="-1" role="dialog" aria-labelledby="modalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                    <h4 class="modal-title" id="modalLabel">Alterar Marca</h4>
                </div>
                <div class="modal-body" style="height: 510px;">
                    <div class="form-group col-sm-12" id="modalInputmarcaOS">
                        <label class="col-sm-2 control-label" for="modalMarca">Marca:</label>
                        <div class="col-sm-10">
                            <input type="text" id="modalMarca"
                                   onchange="functionsOs.marca.checkExists(this.value,${numPro})"
                                   name="marca" class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group col-sm-12" id="modalInputNcl">
                        <label class="col-sm-2 control-label" for="modalClasse_int">NCL:</label>
                        <div class="col-sm-4">
                            <select id="modalClasse_int" class="form-control" name="modalClasse_int"
                                    onchange="functionsOs.form.loadNCLDesc(this.value,'modalDescNCL');$('#modalArea_int').val('');">
                                <option value="">---</option>
                                <% for (int i = 1; i <= 45; i += 1) { %>
                                <% if (i < 10) {%>
                                <option value="0<%=i%>">0<%=i%>
                                </option>
                                <%} else {%>
                                <option value="<%=i%>"><%=i%>
                                </option>
                                <%}%>
                                <% } %>
                            </select>
                        </div>
                    </div>
                    <div class="form-group col-sm-12" id="modalInputDescNCL">
                        <label class="col-sm-2 control-label" for="modalDescNCL"></label>
                        <div class="col-sm-10" style="margin-bottom: 10px;">
                            <select id="modalDescNCL" class="form-control" name="modalDescNCL" multiple
                                    onclick="functionsOs.form.Exibir_Classe(this.value,'modalArea_int');">
                            </select>
                        </div>
                    </div>
                    <div class="form-group col-sm-12">
                        <div class="col-sm-2 text-right">
                            <label for="modalArea_int">Área de interesse:</label>
                        </div>
                        <div class="col-sm-10">
                            <textarea id="modalArea_int" class="form-control" name="modalArea_int" rows="5"
                                      cols="50"></textarea>
                        </div>
                    </div>
                    <div class="form-group col-sm-12">
                        <div class="col-sm-2 text-right">
                            <label for="modalprocesso">Processo:</label>
                        </div>
                        <div class="col-sm-10">
                            <input id="modalprocesso" class="form-control" name="modalprocesso" type="text"/>
                        </div>
                    </div>
                    <div class="form-group col-sm-12">
                        <div class="col-sm-2 text-right">
                            <label for="modalapresentacao">Apresentaçao:</label>
                        </div>
                        <div class="col-sm-10">
                            <select name="modalapresentacao" id="modalapresentacao" class="form-control">
                                <c:forEach var="apresentacao" items="${apresentacoes}">
                                    <option value="${apresentacao}">${apresentacao.descricao}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    <div class="form-group col-sm-12" id="modalInputValor">
                        <label class="col-sm-2 control-label" for="modalValor">Valor:</label>
                        <div class="input-group col-sm-4" style="padding-left: 16px;">
                            <span class="input-group-addon">$</span>
                            <input type="text" data-mask="#.##0,00" data-mask-reverse="true" id="modalValor"
                                   name="modalValor" class="form-control input-sm">
                        </div>
                    </div>

                    <div class="form-group col-sm-12" id="modalInputIdioma">
                        <label class="col-sm-2 control-label">Idioma:</label>
                        <div class="col-sm-8" style="margin-bottom: 10px;">
                            <input type="text" id="modalIdioma" name="modalIdioma" class="form-control input-sm">
                        </div>
                    </div>

                    <div class="form-group col-sm-12" id="modalInputTraducao">
                        <label class="col-sm-2 control-label" for="modalTraducao">Tradução:</label>
                        <div class="col-sm-8" style="margin-bottom: 10px;">
                            <input type="text" id="modalTraducao" name="modalTraducao" class="form-control input-sm">
                        </div>
                    </div>
                    <input type="hidden" id="modalOsSeq">

                </div>
                <div class="modal-footer">
                    <button type="button" id="btnDelMarca" class="btn btn-danger">Excluir</button>
                    <button type="button" id="btnAltMarca" class="btn btn-success">Salvar</button>
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
                </div>
            </div>
        </div>
    </div>
</c:if>

<script type="text/javascript" src="web-files-new/js-pages/processoTabOs.js?v=8"></script>


<script>
	window.onload = function() {
	    document.getElementsByName("forma_pgto")[3].checked = true;
	    
	    document.getElementById("sendFormOS1").click();
	};
</script>