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
    <c:when test="${PropostaExists}">
        <form class="form-horizontal" method="post">
            <input type="hidden" id="codProposta" value="${proposta.codProposta}">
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
            <p class="breadcrumb-ged">Dados da Ordem de Servi&ccedil;o</p>

            <div class="form-horizontal">
                <div class="form-group">
                    <label class="col-xs-2 text-right">Tipo de Proposta:</label>
                    <div class="col-sm-10">
                            ${propostaTipo.descTipo}
                    </div>
                </div>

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
                    <%--                <p class="breadcrumb-ged">Importações de dados:</p>--%>
                    <%--                <div class="form-group">--%>
                    <%--                    <label class="col-sm-2 control-label">Importar dados do--%>
                    <%--                        Atendimento:</label>--%>
                    <%--                    <div class="col-sm-2">--%>
                    <%--                        <input type="text" name="numAtendimento" id="numAtendimento" class="form-control input-sm">--%>
                    <%--                    </div>--%>
                    <%--                    <div class="col-sm-2 col-xs-2">--%>
                    <%--                        <button type="button"--%>
                    <%--                                onclick="importarMarcas(document.getElementById('numAtendimento').value,${dadosProc.numPro})">--%>
                    <%--                            Importar--%>
                    <%--                        </button>--%>
                    <%--                    </div>--%>
                    <%--                </div>--%>
                    <%--                <c:if test="${propostaReadOnly == false}">--%>
                    <%--                    <p class="breadcrumb-ged">Importar marca da pesquisa de marcas</p>--%>
                    <%--                    <div class="form-group">--%>
                    <%--                        <label class="col-sm-2 control-label">Marcas Encontradas:</label>--%>
                    <%--                        <div class="col-sm-2">--%>
                    <%--                            <select name="marcas_find" class="form-control" id="marcas_find">--%>
                    <%--                                <option value="">------------------</option>--%>
                    <%--                                <c:forEach var="marca" items="${marcaList}">--%>
                    <%--                                    <option value="${marca.seqMarca}">${marca.marca} - ${marca.classeInt}</option>--%>
                    <%--                                </c:forEach>--%>
                    <%--                            </select>--%>
                    <%--                        </div>--%>
                    <%--                        <div class="col-sm-2 col-xs-2">--%>
                    <%--                            <button onclick="functionsProposta.marca.migrar()" type="button"--%>
                    <%--                                    id="btnMigrarMarcaProposta">--%>
                    <%--                                Adicionar--%>
                    <%--                            </button>--%>
                    <%--                        </div>--%>
                    <%--                    </div>--%>
                    <%--                </c:if>--%>
                <p class="breadcrumb-ged">Listagem de Marcas:
                        <%--                    | <a href="#" data-toggle="modal"--%>
                        <%--                                                                   data-target="#modalIncluirServico"--%>
                        <%--                                                                   class="btn btn-default btn-xs">Incluir</a>--%>
                </p>
                <table class="table" id="tabela" width="100%">
                    <thead>
                    <tr>
                        <th class="text-center">ID</th>
                        <th class="text-center">Processo</th>
                        <th class="text-center">Marca</th>
                        <th class="text-center">Classifica&ccedil;&atilde;o</th>
                        <th class="text-center">Apresenta&ccedil;&atilde;o</th>
                    </tr>
                    </thead>
                    <tbody class='borderless' id="bodyMarcasProposta"></tbody>
                </table>

                <p class="breadcrumb-ged">Ocorrencias da Proposta | <c:if test="${propostaReadOnly == false}"><a
                        href="#" data-toggle="modal"
                        data-target="#modalIncluirHistorico"
                        class="btn btn-default btn-xs">Incluir</a></c:if></p>
                <table class="table" width="100%">
                    <thead>
                    <tr>
                        <th class="text-center" style="border-right: #ccc solid 2px;">Data</th>
                        <th class="text-center" style="border-right: #ccc solid 2px;">Atendente</th>
                        <th class="text-center" style="border-right: #ccc solid 2px;">Hist&oacute;rico</th>
                        <th class="text-center">Contato</th>
                    </tr>
                    </thead>
                    <tbody class='' id="bodyHistoricoProposta"></tbody>
                </table>
                <p class="breadcrumb-ged">Taxas do INPI | <c:if test="${propostaReadOnly == false}"><a href="#"
                                                                                                       data-toggle="modal"
                                                                                                       data-target="#modalIncluirTaxa"
                                                                                                       class="btn btn-default btn-xs">Incluir</a></c:if>
                </p>
                <table class="table" width="100%">
                    <thead>
                    <tr>
                        <th class="text-center">Descri&ccedil;&atilde;o</th>
                        <th class="text-center">Valor</th>
                        <th class="text-center">A&ccedil;&atilde;o</th>
                    </tr>
                    </thead>
                    <tbody class='borderless' id="bodyTaxasProposta"></tbody>
                    <tfoot>
                    <tr>
                        <td class="text-right"><Strong>Total:</Strong></td>
                        <td class="text-center" id="totalTaxasProposta"></td>
                        <td></td>
                    </tr>
                    </tfoot>
                </table>
            </div>
        </form>
        <p class="breadcrumb-ged">Observa&ccedil;&otilde;es Importantes</p>
        <div class="form-group row">
            <div class="col-sm-12">
                <textarea
                        <c:if test="${propostaReadOnly}">readonly</c:if>
                        name="obsProposta"
                        class="ckeditor">${proposta.observacao}</textarea>
            </div>
        </div>
        <div class="form-group row">
            <label class="col-xs-2 text-right">Status:</label>
            <div class="col-sm-2">
                <select name="statusProposta" class="form-control" id="statusProposta">
                    <option value="">Selecione</option>
                    <option value="0" <c:if test="${proposta.statusNeg == 0}">selected</c:if>>ATIVA</option>
                    <option value="1" <c:if test="${proposta.statusNeg == 1}">selected</c:if>>RENEGOCIADA</option>
                    <option value="2" <c:if test="${proposta.statusNeg == 2}">selected</c:if>>INATIVA</option>
                </select>
            </div>
        </div>
        <c:if test="${propostaReadOnly == false}">
            <div class="form-group row">
                <div class="col-sm-12  text-center">
                    <button class="btn btn-success" type="button"
                            onclick="functionsProposta.extra.atualizarProposta();">
                        Atualizar
                    </button>
                </div>
            </div>
        </c:if>
        <p class="breadcrumb-ged">Negocia&ccedil;&atilde;o da Proposta <c:if test="${propostaReadOnly == true}"> |
            <input onclick="functionsProposta.extra.liberarAlteracaoHonorario()" type="button" value="Alterar"
                   class="btn btn-default btn-xs"></c:if></p>
        <div class="form-horizontal">


            <div class="form-group">
                <label class="col-sm-2 control-label">CNPJ Faturamento:</label>
                <div class="col-sm-3">
                    <input type="text" class="form-control input-sm" name="cnpj_faturamento" readonly
                           value="${orgEmpFaturamento.nomeFantasia} - ${orgEmpFaturamento.cnpj}">
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 text-right">Contagem de Assinaturas:</label>
                <div class="col-sm-10" style="padding-left: 0px;">
                    <div class="col-sm-1" style="">
                        <input type="text" name="countAssinaturas" class="form-control" readonly
                               value="${countSelosOrdemServico}/${countSocios+2}">
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label class="col-xs-2 text-right">Valor salário mínimo %:</label>
                <div class="col-sm-10" style="padding-left: 0px;">
                    <div class="col-sm-1" style="">
                        <input type="text" id="percentual_salario_minimo" name="percentual_salario_minimo"
                               class="form-control number" value="">
                    </div>
                    <div class="col-sm-2" style="">
                        <input type="text" id="valor_salario_minimo_atual" name="valor_salario_minimo_atual"
                               class="form-control number" readonly value="${valorSalarioMinimoAtual}">
                    </div>
                    <div class="col-sm-2" style="">
                        <input type="text" id="valor_salario_minimo" name="valor_salario_minimo"
                               class="form-control number" readonly value="">
                    </div>
                    <script>
                        $(document).ready(function () {
                            // Format the initial value of valor_salario_minimo_atual
                            // formatInitialValue();

                            $('#percentual_salario_minimo').keyup(function () {
                                var percentual = parseFloat($('#percentual_salario_minimo').val());
                                var valorAtual = parseFloat($('#valor_salario_minimo_atual').val());

                                if (!isNaN(percentual) && !isNaN(valorAtual)) {
                                    var percentualDecimal = percentual / 100;
                                    var novoValor = percentualDecimal * valorAtual;
                                    $('#valor_salario_minimo').val(novoValor.toFixed(2));
                                    //$('#valor_salario_minimo').val(formatMoney(novoValor));
                                } else {
                                    $('#valor_salario_minimo').val('');
                                }
                            });
                        });

                        function formatMoney(amount) {
                            return 'R$ ' + amount.toFixed(2).replace(/\d(?=(\d{3})+\.)/g, '$&,');
                        }

                        function formatInitialValue() {
                            var valorAtual = parseFloat($('#valor_salario_minimo_atual').val());
                            if (!isNaN(valorAtual)) {
                                $('#valor_salario_minimo_atual').val(formatMoney(valorAtual));
                            }
                        }
                    </script>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-xs-2 text-right">Petição:</label>
                <div class="col-sm-2">
                    <select name="peticao" class="form-control">
                        <option value="0">Aplicável</option>
                        <option value="1">Não aplicavel</option>
                    </select>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-xs-2 text-right">Multa recisão:</label>
                <div class="col-sm-2">
                    <select name="multa_recisao" class="form-control">
                        <option value="0">Aplicável</option>
                        <option value="1">Não aplicavel</option>
                    </select>
                </div>
            </div>


            <div class="form-group">
                <label class="col-xs-2 text-right">Total de honor&aacute;rios de pesquisa:</label>
                <div class="col-sm-10" style="padding-left: 0px;">
                    <div class="col-sm-1" style=""><input
                            type="text"
                            id="propostaHonorarios" class="form-control number" value="${proposta.honorarioWettor}">
                    </div>
                    <div class="col-sm-2">
                        <input type="button" class="btn-success btn"
                               <c:if test="${propostaReadOnly == true}">style="display: none;"</c:if>
                               id="btnAtualizarHonorarios" value="Atualizar"
                               onclick="functionsProposta.extra.atualizarHonorarios()">
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 text-right">Valor Negociado:</label>
                <div class="col-sm-2">
                    <div class="input-group col-sm-8" style="padding-left: 0px;">
                        <fmt:formatNumber var="valorNegociado" type="number" maxFractionDigits="2" minFractionDigits="2"
                                          value="${proposta.valorNegociado}"/>
                        <input
                                type="text"
                                data-mask="#.##0,00" id="valorProposta" name="valorProposta"
                                class="form-control input-sm" value="${valorNegociado}">
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-xs-2 text-right">N&ordm; de parcelas:</label>
                <div class="col-sm-10" style="padding-left: 0px;">
                    <div class="col-sm-1" style=""><input
                            type="text" size="3"
                            maxlength="2" id="numParcelas" class="form-control number" value="${proposta.qtdeParcela}">
                    </div>
                    <div class="col-sm-2">
                        <c:if test="${propostaReadOnly == false}">
                            <input type="button" id="calcularParcelas" class="btn-primary btn"
                                   value="Parcelar"
                                   onclick="functionsProposta.extra.montarTabelaParcelamento('bodyParcelamento',document.getElementById('numParcelas').value,document.getElementById('valorProposta').value)">
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-xs-2"></div>
            <div class="col-xs-8">
                <div class="panel panel-default">
                    <div class="panel-heading">Parcelamento</div>
                    <div class="panel-body" id="bodyParcelamento"></div>
                </div>
            </div>
            <div class="col-xs-2"></div>
        </div>
        <div class="row text-center">
            <input type="button"
                   <c:if test="${propostaReadOnly == true}">style="display: none;"</c:if> value="Cadastrar"
                   id="btnNegociacaoProposta" class="btn btn-success"
                   onclick="functionsProposta.extra.cadastrarNegociacao()">

            <c:if test="${propostaReadOnly == false}">
                <%--                <input type="button" value="Migrar Ordem de Servi&ccedil;o (RegistraFacil)"--%>
                <%--                       id="btnNegociacaoPropostaMigrar"--%>
                <%--                       class="btn btn-warning" onclick="functionsProposta.extra.migrarProposta()">--%>


            </c:if>

            <c:if test="${usuarioSessao.descLocal == 'FINANCEIRO'}">

                <input type="button" value="Salvar API Financeiro"
                       id="submitBtn"
                       class="btn btn-primary">

            </c:if>
            <script>
                function transformCodContrato(codContrato) {
                    var parts = codContrato.split('/');
                    if (parts[1].length > 2) {
                        parts[1] = parts[1].slice(-2);
                    }
                    return parts.join('/');
                }

                $(document).ready(function () {

                    $clienteNome = "${dadosCliente.nome}";
                    $clienteCnpjCpf = "${dadosCliente.cpfCnpj}";
                    $clienteCelular = "${listaContatos[0].telefone1}";
                    $clienteEmail = "${listaContatos[0].email}";
                    $codContrato = transformCodContrato("${dadosProc.numero}");
                    $dataContrato = "${dataCadastroProcesso}";
                    $tipoServico = "${dadosProc.codAss}";
                    $valorNegociado =  ${proposta.valorNegociado};
                    $codGrupo = "${usuSessao.cpfCnpjEmpresa}";
                    $pocSalarioMinimo = 1;
                    $qtdeParcela = "${proposta.qtdeParcela}";
                    $dataProcessos = ${dataServicos};

                    $('#submitBtn').click(function () {
                        var jsonData = {
                            "token": "8uijzh8h12Z40LQQLtSML1vHn9TTZleyAjJT0srVDaW2P7wZNm",
                            "cliente": {
                                "nome": $clienteNome,
                                "cnpj_cpf": $clienteCnpjCpf,
                                "celular": $clienteCelular,
                                "email1": $clienteEmail
                            },
                            "contrato": {
                                "cod_contrato": $codContrato,
                                // "cod_contrato": "0031/21",
                                "data_contrato": $dataContrato,
                                "cod_servico_tipo": $tipoServico,
                                "valor_negociado": $valorNegociado,
                                "cod_grupo": $codGrupo,
                                "poc_salario_minimo": $pocSalarioMinimo,
                                "qtde_parcela": $qtdeParcela,
                            },
                            "processos": $dataProcessos
                        };

                        $.ajax({
                            type: 'POST',
                            url: 'https://www.sistema.wettor.com.br/api/adicionarContrato',
                            contentType: 'application/json',
                            data: JSON.stringify(jsonData),
                            success: function (response) {
                                console.log(response);
                                $("#msFinText").text(response.retorno_texto);
                                $("#msFinAlert").show();
                            },
                            error: function (xhr, status, error) {
                                console.error('Error:', xhr.responseText);
                                // Handle error response here
                            }
                        });
                    });
                });
            </script>


            <div class="alerta animated bounceInRight" id="msFinAlert" style="display: none;">
                <p class="alerta-fechar text-right">×</p>
                <p class="alerta-mensagem" id="msFinText"></p>
            </div>


        </div>
        <br>
        <br>
        <c:if test="${propostaReadOnly != false}">
            <div class="row text-center">
                <form target="_blank" method="post"
                      action="http://189.112.15.202/registrafacil/proposta/listagem_dataged.asp">
                    <input type="hidden" name="token"
                           value="IWezvwG08MDbJgdPc7JHVHlm1GvQEvep7zoIGrjD4JtnBp+d5t3mPdflgBd/h2/JTH+Smt9bA/AP">
                    <input type="hidden" name="a.cod_proposta" value="${proposta.numContratoRF}">
                    <input type="hidden" name="cnpj_cpf" value="${usuSessao.cpfCnpj}">
                    <input type="submit" value="Visualizar RegistraFacil (Proposta ${proposta.numContratoRF})"
                           class="btn btn-success">
                </form>
            </div>
            <br>
            <c:if test="${fn:contains(permissoesPerfil, 111)}">
                <div class="row text-center">
                    <form target="_blank" method="post"
                          action="http://189.112.15.202/registrafacil/financeiro/contrato_geral.asp">
                        <input type="hidden" name="token"
                               value="IWezvwG08MDbJgdPc7JHVHlm1GvQEvep7zoIGrjD4JtnBp+d5t3mPdflgBd/h2/JTH+Smt9bA/AP">
                        <input type="hidden" name="cod_proposta" value="${proposta.numContratoRF}">
                        <input type="hidden" name="cod_contrato" value="${proposta.numContratoRF}">
                        <input type="hidden" name="cnpj_cpf" value="${usuSessao.cpfCnpj}">
                        <input type="submit" value="Visualizar Financeiro (Proposta ${proposta.numContratoRF})"
                               class="btn btn-success">
                    </form>
                </div>
            </c:if>
        </c:if>
    </c:when>
    <c:otherwise>
        <form class="form-horizontal" method="post"
              action="#">
            <input type="hidden" name="os" value="${dadosProc.numero}">
            <input type="hidden" name="registro" id="registro" value="${dadosProc.numPro}">
            <input type="hidden" name="queryString" id="queryString" value="${queryString}">
            <br>

            <div class="form-group">
                <label class="col-sm-2 control-label">Cliente:</label>
                <div class="col-sm-5">
                    <input type="text" value="${dadosCliente.nome}" class="form-control" readonly>
                    <input type="hidden" name="cnpj_cpf" id="cnpj_cpf" value="${dadosCliente.cpfCnpj}">
                </div>
            </div>
            <div class="form-group">
                <label class="col-sm-2 control-label">Empresa:</label>
                <div class="col-sm-5">
                    <input type="text" value="${orgList[0].razaoSocial}" class="form-control" readonly>
                    <input type="hidden" name="cod_grupo" id="cod_grupo" value="${orgList[0].codGrupo}">
                        <%--<select readonly="readonly" aria-disabled="true" class="form-control input-sm" name="cod_grupo"
                                id="cod_grupo" onchange="functionsProposta.extra.loadUsers(this.value)" required>
                            <c:forEach var="slList" items="${orgList}">
                                <option value="${slList.codGrupo}">${slList.razaoSocial}</option>
                            </c:forEach>
                        </select>--%>
                </div>
            </div>
            <div class="form-group">
                <label class="col-sm-2 control-label">Solicitante:</label>
                <div class="col-sm-5">
                    <input type="text" value="${osSolicitante.nome}" class="form-control" readonly>
                    <input type="hidden" name="cod_sub" id="cod_sub" value="${osSolicitante.idUsuario}">
                        <%--<select readonly="readonly" aria-disabled="true" class="form-control input-sm" name="cod_sub"
                                id="cod_sub" required>
                            <option value="${osSolicitante.idUsuario}">${osSolicitante.nome}</option>
                        </select>--%>
                </div>
            </div>
            <div class="form-group">
                <label class="col-sm-2 control-label">SDR:</label>
                <div class="col-sm-5">
                    <input type="text" value="${osTelemarketing.nome}" class="form-control" readonly>
                    <input type="hidden" name="tlmk" id="tlmk" value="${osTelemarketing.idUsuario}">
                        <%--<select readonly="readonly" aria-disabled="true" class="form-control input-sm" name="tlmk" id="tlmk"
                                required>
                            <option value="${osTelemarketing.idUsuario}">${osTelemarketing.nome}</option>
                        </select>--%>
                </div>
            </div>
            <div class="form-group">
                <label class="col-sm-2 control-label">Tipo de Proposta:</label>
                <div class="col-sm-5">
                    <select class="form-control input-sm" name="COD_TIPO" id="COD_TIPO" required>
                        <option value="">--</option>
                        <c:forEach var="slList" items="${propostTipoList}">
                            <option value="${slList.codTipo}">${slList.descTipo}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <div class="col-sm-12  text-center">
                    <button class="btn btn-success" type="button"
                            onclick="functionsProposta.extra.sendFormProposta1();">Salvar
                    </button>
                </div>
            </div>
        </form>
    </c:otherwise>
</c:choose>

<!-- Modal Inclusao Marca -->
<div class="modal fade bd-example-modal-xl" id="modalIncluirServico" tabindex="-1" role="dialog"
     aria-labelledby="modalIncluirServicoTitle" aria-hidden="true">
    <div class="modal-dialog modal-xl" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalIncluirServicoTitle">Inclus&atilde;o de Marca</h5>
            </div>
            <div class="modal-body">
                <div class="form-horizontal" style="
                        height: 600px;
                    ">
                    <div class="form-group col-sm-12" id="inputmarcaProposta">
                        <label class="col-sm-2 control-label" for="incluirMarcaProposta">Marca:</label>
                        <div class="col-sm-8">
                            <input type="text" id="incluirMarcaProposta"
                                   onchange="functionsOs.marca.checkExists(this.value,${numPro},'incluirMarcaProposta', 'inputmarcaProposta')"
                                   name="marca"
                                   class="form-control input-sm">
                        </div>
                    </div>
                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label" for="nclProposta">Classifica&ccedil;&atilde;o:</label>
                        <div class="col-sm-2">
                            <select name="ncl" class="form-control" id="nclProposta">
                                <option value="NCL(7)">NCL(7)</option>
                                <option value="NCL(8)">NCL(8)</option>
                                <option value="NCL(9)">NCL(9)</option>
                                <option value="NCL(10)">NCL(10)</option>
                                <option value="NCL(11)" selected="">NCL(11)</option>
                                <option value="Nacional">NACIONAL</option>
                            </select>
                        </div>
                    </div>
                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label" for="classeIntProposta">Classe:</label>
                        <div class="col-sm-2">
                            <select id="classeIntProposta" class="form-control" name="classeIntProposta"
                                    onchange="functionsOs.form.loadNCLDesc(this.value,'DescNCLProposta');$('#area_int').val('');">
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
                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label" for="incSubClasseProposta">Sub-Classe:</label>
                        <div class="col-sm-2">
                            <input name="incSubClasseProposta" type="text" class="form-control number"
                                   id="incSubClasseProposta" size="9"
                                   maxlength="8">
                        </div>
                    </div>
                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label" for="DescNCLProposta"></label>
                        <div class="col-sm-8" style="margin-bottom: 10px;">
                            <select id="DescNCLProposta" class="form-control" name="DescNCL" multiple
                                    onclick="functionsOs.form.Exibir_Classe(this.value,'areaIntProposta');">
                            </select>
                        </div>
                    </div>
                    <div class="form-group col-sm-12">
                        <div class="col-sm-2 text-right">
                            <label for="areaIntProposta">Área de interesse:</label>
                        </div>
                        <div class="col-sm-8">
                            <textarea id="areaIntProposta" class="form-control" name="areaIntProposta" rows="5"
                                      cols="50"></textarea>
                        </div>
                    </div>
                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label" for="valorMarcaProposta">Valor:</label>
                        <div class="input-group col-sm-2" style="padding-left: 16px;">
                            <span class="input-group-addon">$</span>
                            <input type="text" data-mask="#.##0,00" data-mask-reverse="true" id="valorMarcaProposta"
                                   name="valorMarcaProposta"
                                   class="form-control input-sm money">
                        </div>
                    </div>

                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label">Idioma:</label>
                        <div class="col-sm-3" style="margin-bottom: 10px;">
                            <input type="text" id="idiomaMarcaProposta" name="idiomaMarcaProposta"
                                   class="form-control input-sm">
                        </div>
                    </div>

                    <div class="form-group col-sm-12">
                        <label class="col-sm-2 control-label" for="traducaoMarcaProposta">Tradução:</label>
                        <div class="col-sm-4" style="margin-bottom: 10px;">
                            <input type="text" id="traducaoMarcaProposta" name="traducaoMarcaProposta"
                                   class="form-control input-sm">
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
                <button type="button" class="btn btn-primary" onclick="modalProposta.marca.incluir.save()">Incluir
                </button>
            </div>
        </div>
    </div>
</div>
<!-- Modal Inclusao Taxa -->
<div class="modal fade bd-example-modal-xl" id="modalIncluirTaxa" tabindex="-1" role="dialog"
     aria-labelledby="modalIncluirTaxaTitle" aria-hidden="true">
    <div class="modal-dialog modal-xl" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalIncluirTaxaTitle">Inclus&atilde;o de Taxa</h5>
            </div>
            <div class="modal-body">
                <div class="form-horizontal">
                    <div class="form-group">
                        <label class="col-sm-2 control-label">Descri&ccedil;&atilde;o:</label>
                        <div class="col-sm-9">
                            <select name="cod_taxa" size="1" onchange="modalProposta.taxa.getValor()" class="form-control" id="taxaProposta">
                                <option value="" selected="">-- SELECIONE --</option>
                                <c:forEach var="taxa" items="${listaTaxasProposta}">
                                    <option value="${taxa.codTaxa}">${taxa.descTaxa}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-sm-2 control-label">Enquadramento:</label>
                        <div class="col-sm-3">
                            <select name="tip_taxas" class="form-control" onchange="modalProposta.taxa.getValor()" id="tipoTaxaProposta">
                                <option value="" selected="">-- SELECIONE --</option>
                                <option value="1">E-MARCA NORMAL</option>
                                <option value="2">E-MARCA REDUZIDA</option>
                                <option value="3">LIVRE NORMAL</option>
                                <option value="4">LIVRE REDUZIDA</option>
                                <option value="5">PAPEL NORMAL</option>
                                <option value="6">PAPEL REDUZIDA</option>
                            </select>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-sm-2 control-label">Valor:</label>
                        <div class="col-sm-3">
                            <div class="input-group col-sm-8" style="padding-left: 0px;">
                                <span class="input-group-addon">$</span>
                                <input type="text" data-mask="#.##0,00" data-mask-reverse="true" id="valorTaxaProposta"
                                       name="valorTaxaProposta"
                                       class="form-control input-sm money" readonly>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
                <button type="button" class="btn btn-primary" onclick="modalProposta.taxa.incluir.save()">Incluir
                </button>
            </div>
        </div>
    </div>
</div>
<!-- Modal Inclusao Historico -->
<div class="modal fade" id="modalIncluirHistorico" tabindex="-1" role="dialog"
     aria-labelledby="modalIncluirHistoricoTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modalIncluirHistoricoTitle">Inclus&atilde;o de Hist&oacute;rico</h5>
            </div>
            <div class="modal-body">
                <div class="form-horizontal">
                    <div class="form-group">
                        <label class="col-sm-3 control-label">Atendente:</label>
                        <div class="col-sm-9">
                            <input type="text" class="form-control" value="${usuarioSessao.nome}" readonly>
                            <input type="hidden" id="usuPropostaHist" value="${usuarioSessao.idUsuario}">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-sm-3 control-label">Contato:</label>
                        <div class="col-sm-9">
                            <input type="text" class="form-control" id="propostaContatoHistorico" value="">
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-sm-3 control-label">Hist&oacute;rico:</label>
                        <div class="col-sm-9">
                            <textarea id="propostaHistoricoHistorico" class="form-control"></textarea>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
                <button type="button" class="btn btn-primary" onclick="modalProposta.historico.incluir.save()">Incluir
                </button>
            </div>
        </div>
    </div>
</div>
<!-- Modal Alterar Marca -->
<div class="modal fade" id="modalAltMarcaProposta" tabindex="-1" role="dialog" aria-labelledby="modalLabel"
     aria-hidden="true">
    <div class="modal-dialog modal-xl" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
                <h4 class="modal-title" id="modalLabel">Alterar Marca</h4>
            </div>
            <div class="modal-body" style="height: 600px;">
                <div class="form-group col-sm-12" id="modalInputmarcaOS">
                    <label class="col-sm-2 control-label" for="modalMarcaProposta">Marca:</label>
                    <div class="col-sm-10">
                        <input type="hidden" id="modalMarcaSeqProposta">
                        <input type="text" id="modalMarcaProposta"
                               onchange="functionsOs.marca.checkExists(this.value,${numPro})"
                               name="marca" class="form-control input-sm">
                    </div>
                </div>
                <div class="form-group col-sm-12">
                    <label class="col-sm-2 control-label" for="modalAltNclProposta">Classifica&ccedil;&atilde;o:</label>
                    <div class="col-sm-2">
                        <select name="modalAltNclProposta" class="form-control" id="modalAltNclProposta">
                            <option value="NCL(7)">NCL(7)</option>
                            <option value="NCL(8)">NCL(8)</option>
                            <option value="NCL(9)">NCL(9)</option>
                            <option value="NCL(10)">NCL(10)</option>
                            <option value="NCL(11)" selected="">NCL(11)</option>
                            <option value="Nacional">NACIONAL</option>
                        </select>
                    </div>
                </div>
                <div class="form-group col-sm-12" id="modalInputNcl">
                    <label class="col-sm-2 control-label" for="modalClasse_intProposta">Classe:</label>
                    <div class="col-sm-4">
                        <select id="modalClasse_intProposta" class="form-control" name="modalClasse_int"
                                onchange="functionsOs.form.loadNCLDesc(this.value,'modalDescNCLProposta');modalProposta.marca.alterar.inputs.areaInt.val('');">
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
                <div class="form-group col-sm-12">
                    <label class="col-sm-2 control-label" for="AltSubClasseProposta">Sub-Classe:</label>
                    <div class="col-sm-2">
                        <input name="AltSubClasseProposta" type="text" class="form-control number"
                               id="AltSubClasseProposta" size="9"
                               maxlength="8">
                    </div>
                </div>
                <div class="form-group col-sm-12" id="modalInputDescNCL">
                    <label class="col-sm-2 control-label" for="modalDescNCLProposta"></label>
                    <div class="col-sm-10" style="margin-bottom: 10px;">
                        <select id="modalDescNCLProposta" class="form-control" name="modalDescNCL" multiple
                                onclick="functionsOs.form.Exibir_Classe(this.value,'modalArea_intProposta');">
                        </select>
                    </div>
                </div>
                <div class="form-group col-sm-12">
                    <div class="col-sm-2 text-right">
                        <label for="modalArea_intProposta">Área de interesse:</label>
                    </div>
                    <div class="col-sm-10">
                            <textarea id="modalArea_intProposta" class="form-control" name="modalArea_int" rows="5"
                                      cols="50"></textarea>
                    </div>
                </div>
                <div class="form-group col-sm-12" id="modalInputValor">
                    <label class="col-sm-2 control-label" for="modalValorProposta">Valor:</label>
                    <div class="input-group col-sm-4" style="padding-left: 16px;">
                        <span class="input-group-addon">$</span>
                        <input type="text" data-mask="#.##0,00" data-mask-reverse="true" id="modalValorProposta"
                               name="modalValor" class="form-control input-sm money">
                    </div>
                </div>

                <div class="form-group col-sm-12" id="modalInputIdioma">
                    <label class="col-sm-2 control-label">Idioma:</label>
                    <div class="col-sm-8" style="margin-bottom: 10px;">
                        <input type="text" id="modalIdiomaProposta" name="modalIdioma" class="form-control input-sm">
                    </div>
                </div>

                <div class="form-group col-sm-12" id="modalInputTraducao">
                    <label class="col-sm-2 control-label" for="modalTraducaoProposta">Tradução:</label>
                    <div class="col-sm-8" style="margin-bottom: 10px;">
                        <input type="text" id="modalTraducaoProposta" name="modalTraducao"
                               class="form-control input-sm">
                    </div>
                </div>
                <input type="hidden" id="modalOsSeq">

            </div>
            <div class="modal-footer">
                <button type="button" id="btnDelMarca" class="btn btn-danger"
                        onclick="modalProposta.marca.alterar.delete()">Excluir
                </button>
                <button type="button" id="btnAltMarca" class="btn btn-success"
                        onclick="modalProposta.marca.alterar.save()">Salvar
                </button>
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Fechar</button>
            </div>
        </div>
    </div>
</div>
<script type="text/javascript">
    let parcelasProposta = ${parcelasProposta};
</script>
<script type="text/javascript" src="web-files-new/js-pages/processoTabProposta.js?v=15" charset="UTF-8"></script>
<script>
    <c:if test="${propostaReadOnly}">
    setTimeout(function () {
        carregarParcelas();
        $("#ordemDeServico tr").each(function () {
            $(this).removeAttr("ondblclick");
        });
        $("#ordemDeServico td").each(function () {
            $(this).removeAttr("ondblclick");
        });
        $("#ordemDeServico input").each(function () {
            $(this).attr("readonly", "readonly");
        });
        $("#ordemDeServico textarea").each(function () {
            $(this).attr("readonly", "readonly");
        });
        $("#ordemDeServico button").each(function () {
            $(this).remove();
        });
        $("#ordemDeServico select").each(function () {
            $(this).attr("readonly", "readonly");
            $(this).attr("aria-disabled", "true");
        });
    }, 2000);
    </c:if>
    functionsProposta.extra.setDadosPreCadastro(${os.codGrupo}, ${osSolicitante.idUsuario}, ${osTelemarketing.idUsuario});
</script>