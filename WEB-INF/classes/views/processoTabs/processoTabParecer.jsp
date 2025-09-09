<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 10:11
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<br>
<div class="col-sm-12">
    <div class="row">
        <p class="breadcrumb-ged">Lista de Marcas &nbsp|&nbsp <a href="#"
                                                                 onclick="functionsParecer.marca.atualizarLista(${dadosProc.numPro});"
                                                                 class="btn btn-default btn-xs">Atualizar </a>
        </p>
        <div class="col-sm-12">
            <input type="hidden" id="parecerCNPJ" value="${dadosCliente.cpfCnpj}">
            <table id="tabelaParecerMarcas" class="table table-striped">
                <thead>
                <tr>
                    <th class="text-center">N°</th>
                    <th>Nome</th>
                    <th class="text-center">Status</th>
                    <th class="text-center">NCL</th>
                    <th class="text-center">Valor</th>
                    <th>Parecerista</th>
                    <th class="text-center">Data Execu&ccedil;&atilde;o</th>
                    <th class="text-center">Apresentaçao</th>
                    <th class="text-center">Op&ccedil;&otilde;es</th>
                </tr>
                </thead>
                <tbody id="listaMarcasParecer"></tbody>
            </table>
        </div>
    </div>
    <c:if test="${noSetorPesquisa == true && existeParecerLiberado == true}">
        <div class="row">
            <form method="post" action="sistema?page=workflow" id="form-retornarPesq">
                <p class="breadcrumb-ged">Despacho</p>
                <div class="col-sm-12">
                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label text-right">Local de retorno:</label>
                        <div class="form-group col-sm-4">
                            <div class="input-group">
                              <span class="input-group-addon">
                                <input type="radio" name="localDesRadio" onclick="selectLocal(this.value);" value="localNovo" aria-label="...">
                              </span>
                                <select class="form-control" onclick="selectLocal(document.getElementById('form-retornarPesq').elements['localDesRadio'].value);" name="locDes2" id="locDes2">
                                    <option value="" selected>--</option>
                                    <c:if test="${dadosCliente.marca != null && not empty marcaNome}">
                                        <option value="${marcaLocal}">Marca (${marcaNome})</option>
                                    </c:if>
                                    <c:if test="${dadosCliente.patente != null && not empty patentNome}">
                                        <option value="${patenteLocal}">Patente (${patenteNome})</option>
                                    </c:if>
                                    <c:if test="${dadosCliente.avaliacao != null && not empty avaliacaoNome}">
                                        <option value="${avaliacaoLocal}">Avali&ccedil;&#227;o
                                            (${avaliacaoNome})
                                        </option>
                                    </c:if>
                                    <c:if test="${dadosCliente.internacional != null && not empty internacionalNome}">
                                        <option value="${internacionalLocal}">Internacial
                                            (${internacionalNome})
                                        </option>
                                    </c:if>
                                    <c:if test="${dadosCliente.software != null && not empty softwareNome}">
                                        <option value="${softwareLocal}">Software (${softwareNome})</option>
                                    </c:if>
                                    <c:if test="${dadosCliente.dautoral != null && not empty dautorialNome}">
                                        <option value="${dautoralLocal}">D. Autoral (${dautoralNome})</option>
                                    </c:if>
                                    <c:if test="${dadosCliente.assistente != null && not empty assistenteNome}">
                                        <option value="${assistenteLocal}">SDR (${assistenteNome})
                                        </option>
                                    </c:if>
                                    <c:if test="${dadosCliente.backoffice != null && not empty backofficeNome}">
                                        <option value="${backofficeLocal}">Backoffice (${backofficeNome})
                                        </option>
                                    </c:if>
                                    <c:if test="${dadosCliente.cobrador != null && not empty cobradorNome}">
                                        <option value="${cobradorLocal}">Cobrador (${cobradorNome})</option>
                                    </c:if>
                                </select>
                            </div>
                        </div>
                        <div class="form-group col-sm-4">
                            <div class="input-group">
                              <span class="input-group-addon">
                                <input type="radio"  name="localDesRadio" onclick="selectLocal(this.value);" value="retornar" aria-label="..." checked>
                              </span>
                                <input type="text" value="${nomeSetorRetorno} (Local Anterior)" class="form-control" readonly
                                       aria-label="...">
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-sm-12">
                    <input type="hidden" name="action" value="salvarDespachoVariosSetores">
                    <input type="hidden" name="locDes" id="locDes" value="${setorRetorno}">
                    <input type="hidden" name="locRetorno" id="locRetorno" value="${setorRetorno}">
                    <input type="hidden" name="numPro" value="${numPro}">
                    <input type="hidden" name="processo" value="${dadosProc.numero}">
                    <input type="hidden" name="idTrami" value="${idTrami}">
                    <input type="hidden" name="sequencial" value="${sequencial}">
                    <input type="hidden" name="assunto" value="${dadosProc.descAssunto}">
                    <input type="hidden" name="Cliente" value="${dadosProc.nomeCli}">
                    <input type="hidden" name="prioridade" id="prioridade" value="0">
                    <input type="hidden" name="flag" value="1">
                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label text-right">Despacho:</label>
                        <div class="col-sm-8">
                            <textarea class="ckeditor" name="texto"></textarea>
                        </div>
                    </div>
                    <div class="form-group col-sm-12">
                        <div class="col-sm-12 text-center">
                            <button type="button" class="btn btn-warning"
                                    onclick="functionsParecer.parecer.retornar();">Despachar
                            </button>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </c:if>
    <div class="modal fade" id="modalShowMarcaOS" tabindex="-1" role="dialog" aria-labelledby="modalLabel"
         aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h3 class="modal-title" id="modalLabel">Visualizar Marca</h3>
                </div>
                <div class="modal-body" style="height: 510px;">
                    <div class="form-group col-sm-12" id="modalInputmarcaOS">
                        <label class="col-sm-3 control-label text-right">Marca:</label>
                        <div class="col-sm-9" id="textShowMarcaMarca"></div>
                    </div>
                    <div class="form-group col-sm-12" id="modalInputNcl">
                        <label class="col-sm-3 control-label text-right">NCL:</label>
                        <div class="col-sm-9" id="textShowMarcaNCL"></div>
                    </div>
                    <div class="form-group col-sm-12">
                        <label class="col-sm-3 control-label text-right">Área de interesse:</label>
                        <div class="col-sm-9" id="textShowMarcaAreaInt"></div>
                    </div>
                    <div class="form-group col-sm-12" id="modalInputValor">
                        <label class="col-sm-3 control-label text-right">Valor:</label>
                        <div class="input-group col-sm-9" id="textShowMarcaValor"></div>
                    </div>

                    <div class="form-group col-sm-12" id="modalInputIdioma">
                        <label class="col-sm-3 control-label text-right">Idioma:</label>
                        <div class="col-sm-9" id="textShowMarcaIdioma"></div>
                    </div>

                    <div class="form-group col-sm-12" id="modalInputTraducao">
                        <label class="col-sm-3 control-label text-right">Tradução:</label>
                        <div class="col-sm-9" id="textShowMarcaTraducao"></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
                </div>
            </div>
        </div>
    </div>
    <div class="modal fade bd-example-modal-xl" tabindex="-1" role="dialog" aria-labelledby="parecerPDFView"
         id="parecerPDFView" aria-hidden="true">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">
                <div class="modal-header">
                    <h3 class="modal-title"><strong>PDF Parecer</strong></h3>
                </div>
                <div class="modal-body container" style="font-size: 13px;">
                    <iframe src="" id="parecerPDF" width="100%" height="500px"></iframe>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
                </div>
            </div>
        </div>
    </div>
    <c:if test="${noSetorPesquisa == false}">
        <div class="modal fade bd-example-modal-xl" tabindex="-1" role="dialog" aria-labelledby="parecerViewModal"
             id="parecerViewModal" aria-hidden="true">
            <div class="modal-dialog modal-xl">
                <div class="modal-content">
                    <div class="modal-header">
                        <h3 class="modal-title" id="exampleModalCenterTitle">
                            <small><strong>Parecer marca: </strong></small><span id="titleModalParecer"></span></span>
                        </h3>
                    </div>
                    <div class="modal-body container" style="font-size: 13px;">
                        <div class="row">
                            <div class="form-group col-sm-12">
                                <table class="table table-striped table-condensed">
                                    <thead>
                                    <tr>
                                        <th>Processo</th>
                                        <th>Marca</th>
                                        <th>Classe</th>
                                        <th>Situa&ccedil;&atilde;o</th>
                                        <th>Titular</th>
                                    </tr>
                                    </thead>
                                    <tbody id="listProcParecer"></tbody>
                                </table>
                            </div>
                        </div>
                        <div class="row">
                            <p class="breadcrumb-ged">Conclus&atilde;o</p>
                            <div class="form-group col-sm-12">
                                <table class="table table-striped table-striped" id="txtParecerList"></table>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
    <c:if test="${noSetorPesquisa == true}">
        <div class="modal fade bd-example-modal-xl" tabindex="-1" role="dialog" aria-labelledby="parecerAltModal"
             id="parecerAltModal" aria-hidden="true">
            <div class="modal-dialog modal-xl" style=" overflow-y: initial !important">
                <div class="modal-content">
                    <div class="modal-header">
                        <h3 class="modal-title" id="exampleModalCenterTitle"><small><strong>Parecer
                            marca: </strong></small><span
                                id="titleModalParecer"></span></h3>
                    </div>
                    <div class="modal-body" style="font-size: 13px;padding-left: 32px;padding-right: 32px;  overflow-y: auto;">
                        <div class="row">
                            <p class="breadcrumb-ged">Importar Dados</p>
                            <div class="form-group col-sm-12">
                                <label class="col-sm-3 control-label text-right" for="numParecerImport">N&uacute;mero
                                    Parecer:</label>
                                <div class="col-sm-2">
                                    <input type="text" onchange="functionsParecer.parecer.getMarcasImport();"
                                           class="form-control" id="numParecerImport"  maxlength="9"  placeholder="9 Caracteres"
                                           data-mask="0000/0000" data-mask-reverse="true" placeholder="####/####">
                                </div>
                            </div>
                            <div class="form-group col-sm-12">
                                <label class="col-sm-3 control-label text-right"
                                       for="marcasParecerImport">Marca:</label>
                                <div class="col-sm-7">
                                    <select id="marcasParecerImport" class="form-control"></select>
                                </div>
                            </div>
                            <div class="form-group col-sm-12 text-center">
                                <button type="button" class="btn btn-primary"
                                        onclick="functionsParecer.parecer.importarMarcaInfor();">Importar
                                </button>
                                <button type="button" class="btn btn-primary"
                                        onclick="functionsParecer.parecer.importarMarcaInforTudo();">Importar Tudo
                                </button>
                            </div>
                        </div>
                        <div class="row">
                            <p class="breadcrumb-ged">Adiconar Textos e Processos</p>
                            <div class="form-group col-sm-12">
                                <label class="col-sm-3 control-label text-right" for="seq_texto">Escolha o
                                    texto:</label>
                                <div class="col-sm-1">
                                    <select name="seq_texto"  maxlength="1" class="form-control" id="seq_texto"
                                            onchange="functionsParecer.texto.preview(this.value,document.getElementById('artigo').value)">
                                        <option value="" selected>--</option>
                                        <c:forEach items="${listaTextos}" var="texto">
                                            <option value="${texto.seqTexto}">${texto.seqTexto}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group col-sm-12">
                                <label class="col-sm-3 control-label text-right" for="artigo">Selecione o
                                    artigo:</label>
                                <div class="col-sm-6">
                                    <select name="artigo" class="form-control" id="artigo"
                                            onchange="functionsParecer.texto.preview(document.getElementById('seq_texto').value,this.value);">
                                        <option value="" selected>SEM ARTIGO</option>
                                        <option value="INCISO I, ARTIGO 124">INCISO I, ARTIGO 124</option>
                                        <option value="INCISO II, ARTIGO 124">INCISO II, ARTIGO 124</option>
                                        <option value="INCISO III, ARTIGO 124">INCISO III, ARTIGO 124</option>
                                        <option value="INCISO IV, ARTIGO 124">INCISO IV, ARTIGO 124</option>
                                        <option value="INCISO V, ARTIGO 124">INCISO V, ARTIGO 124</option>
                                        <option value="INCISO VI, ARTIGO 124">INCISO VI, ARTIGO 124</option>
                                        <option value="INCISOS VI E VII, ARTIGO 124">INCISOS VI E VII, ARTIGO 124
                                        </option>
                                        <option value="INCISO VII, ARTIGO 124">INCISO VII, ARTIGO 124</option>
                                        <option value="INCISO VIII, ARTIGO 124">INCISO VIII, ARTIGO 124</option>
                                        <option value="INCISO IX, ARTIGO 124">INCISO IX, ARTIGO 124</option>
                                        <option value="INCISO X, ARTIGO 124">INCISO X, ARTIGO 124</option>
                                        <option value="INCISO XI, ARTIGO 124">INCISO XI, ARTIGO 124</option>
                                        <option value="INCISO XII, ARTIGO 124">INCISO XII, ARTIGO 124</option>
                                        <option value="INCISO XIII, ARTIGO 124">INCISO XIII, ARTIGO 124</option>
                                        <option value="INCISO XIV, ARTIGO 124">INCISO XIV, ARTIGO 124</option>
                                        <option value="INCISO XV, ARTIGO 124">INCISO XV, ARTIGO 124</option>
                                        <option value="INCISO XVI, ARTIGO 124">INCISO XVI, ARTIGO 124</option>
                                        <option value="INCISO XVII, ARTIGO 124">INCISO XVII, ARTIGO 124</option>
                                        <option value="INCISO XVIII, ARTIGO 124">INCISO XVIII, ARTIGO 124</option>
                                        <option value="INCISO XIX, ARTIGO 124">INCISO XIX, ARTIGO 124</option>
                                        <option value="INCISO XX, ARTIGO 124">INCISO XX, ARTIGO 124</option>
                                        <option value="INCISO XXI, ARTIGO 124">INCISO XXI, ARTIGO 124</option>
                                        <option value="INCISO XXII, ARTIGO 124">INCISO XXII, ARTIGO 124</option>
                                        <option value="INCISO XXIII, ARTIGO 124">INCISO XXIII, ARTIGO 124</option>
                                        <option value="INCISO VII e XXIII DO ART. 124">INCISO VII e XXIII DO ART. 124
                                        </option>
                                        <option value="PARAGRAFO 1&ordm;, ARTIGO 128.">PARAGRAFO 1&ordm;, ARTIGO 128.
                                        </option>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group col-sm-12">
                                <label class="col-sm-3 control-label text-right" for="seq_texto">Pr&eacute;-visualiza&ccedil;&atilde;o
                                    do texto:</label>
                                <div class="col-sm-9" id="modalParecerTxtPreview"></div>
                            </div>
                            <div class="form-group col-sm-12 text-center">
                                <button type="button" class="btn btn-primary" id="btnAddParecerTxt" onclick="">Incluir
                                    Texto
                                </button>
                            </div>

                            <div class="form-group col-sm-12">
                                <table class="table table-striped table-condensed">
                                    <thead>
                                    <tr>
                                        <th>Processo</th>
                                        <th>Marca</th>
                                        <th>Classe</th>
                                        <th>Situa&ccedil;&atilde;o</th>
                                        <th>Titular</th>
                                    </tr>
                                    </thead>
                                    <tbody id="listProcParecer"></tbody>
                                </table>
                            </div>
                            <div class="form-group col-sm-12 text-center">
                                <button type="button" class="btn btn-primary" id="btnAddParecerProcesso"
                                        onclick="functionsParecer.processo.cleanModal();$('#typeAction').val('insert');$('#modalAltProcessoParecer').modal();">
                                    Incluir Processo
                                </button>
                            </div>
                        </div>
                        <div class="row">
                            <p class="breadcrumb-ged">Conclus&atilde;o</p>
                            <div class="form-group col-sm-12">
                                <table class="table table-striped table-striped" id="txtParecerList"></table>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
                        <button type="button" class="btn btn-success" onclick="functionsParecer.parecer.liberar();">
                            Liberar
                        </button>
                    </div>
                </div>
            </div>
        </div>
        <div class="modal fade" id="modalAltProcessoParecer" tabindex="-1" role="dialog" aria-labelledby="modalLabel"
             aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h3 class="modal-title">Processo Marca</h3>
                    </div>
                    <div class="modal-body" style="height: 264px;">
                        <input type="hidden" id="typeAction">
                        <input type="hidden" id="numParecer">
                        <div class="form-group col-sm-12">
                            <label class="col-sm-3 control-label text-right"
                                   for="txtProcParacerProcesso">Processo:</label>
                            <div class="col-sm-9">
                                <input type="text" class="form-control number" maxlength="9"  placeholder="9 Dígitos" id="txtProcParacerProcesso">
                            </div>
                        </div>
                        <div class="form-group col-sm-12">
                            <label class="col-sm-3 control-label text-right" for="txtProcParacerMarca">Marca:</label>
                            <div class="col-sm-9">
                                <input type="text" class="form-control"  maxlength="75"  placeholder="75 caracteres" id="txtProcParacerMarca">
                            </div>
                        </div>
                        <div class="form-group col-sm-12">
                            <label class="col-sm-3 control-label text-right" for="txtProcParacerClasse">Classe:</label>
                            <div class="col-sm-9">
                                <input type="text" class="form-control number"  maxlength="20"  placeholder="20 Caracteres" id="txtProcParacerClasse">
                            </div>
                        </div>
                        <div class="form-group col-sm-12">
                            <label class="col-sm-3 control-label text-right" for="txtProcParacerSituacao">Situa&ccedil;&atilde;o</label>
                            <div class="col-sm-9">
                                <input type="text"  maxlength="30" placeholder="30 Caracteres" class="form-control" id="txtProcParacerSituacao">
                            </div>
                        </div>
                        <div class="form-group col-sm-12">
                            <label class="col-sm-3 control-label text-right"
                                   for="txtProcParacerTitular">Titular:</label>
                            <div class="input-group col-sm-9">
                                <input type="text" class="form-control"  maxlength="60" placeholder="60 Caracteres" id="txtProcParacerTitular">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-success" data-dismiss="modal"
                                onclick="functionsParecer.processo.save();">
                            Salvar
                        </button>
                        <button type="button" class="btn btn-danger" data-dismiss="modal" numProcesso=""
                                id="btnDelProcParecer"
                                onclick="functionsParecer.processo.delete(this.getAttribute('numProcesso'));">
                            Excluir
                        </button>
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
    <div class="modal fade" id="sendMainParecer" tabindex="-1" role="dialog" aria-labelledby="modalLabel"
         aria-hidden="true">
        <div class="modal-dialog modal-xl" role="document">
            <div class="modal-content" id="conteudoMailParecer"></div>
        </div>
    </div>
    <script type="text/javascript" src="web-files-new/js-pages/processoTabParecer.js"></script>
</div>