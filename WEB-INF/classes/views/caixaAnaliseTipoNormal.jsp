<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>


<script src="web-files-new/js/jquery.min.js"></script>
<%@ include file="//includes/scriptText.jsp" %>

<script type="text/javascript">
    $(document).ready(function () {
        $('#abrirBtnDespacho').click(function () {
            var numberOfChecked = $('input:checkbox:checked').length;
            $("#divbtndespacho").slideDown();
            for (i = 0; i < 1111; i++) {
                $('#abrirLote-' + i).show();
            }

        });
    });

    $(document).ready(function () {
        $('input').click(function () {
            $('#despachoLote').prop('disabled', false);
            $('#prazoLote').prop('disabled', false);
            $('#arquivarLote').prop('disabled', false);
            var numberOfChecked = $('input:checkbox:checked').length;
            $('#count-checked-checkboxes').text(numberOfChecked);
        });
    });

    $(document).ready(function () {
        $('#selecionarTodos').click(function () {
            $('input:checkbox').each(function () {
                $('input:checkbox').not(this).prop('checked', this.checked);
                $('#despachoLote').prop('disabled', false);
                $('#prazoLote').prop('disabled', false);
                $('#arquivarLote').prop('disabled', false);
                var numberOfChecked = $('input:checkbox:checked').length;
                $('#count-checked-checkboxes').text(numberOfChecked);
            });
        });
    });

</script>

<form action="sistema?page=workflow?action=despachoLote" method="post">

    <div class="col-sm-12 text-center" id="divbtndespacho"
         style="display: none;">
        <button href="#" class="btn btn-primary btn-sm" id="despachoLote"
                disabled="disabled" type="submit">
            Despachar em lote
        </button>
        <button href="#" class="btn btn-primary btn-sm" id="prazoLote"
                disabled="disabled" type="submit" formaction="sistema?page=lote&action=prazoLote">
            Prazo em lote
        </button>
        <button href="#" class="btn btn-primary btn-sm" id="arquivarLote"
                disabled="disabled" type="submit" formaction="sistema?page=lote&action=arquivarLote">
            Arquivar em lote
        </button>
        <button href="#" class="btn btn-primary btn-sm" id="selecionarTodos"
                type="button">
            Selecionar Todos
        </button>
        <b id="count-checked-checkboxes"
           style="font-size: 14px;">0</b> documento(os) selecionado(os)
        <br> <br>
    </div>

    <c:choose>
        <c:when test="${empty dadosList}">
            <div class="text-center">
                <i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
                Nenhum resultado encontrado para a pesquisa realizada!
            </div>
        </c:when>
        <c:otherwise>

            <table class="table">
                <thead>
                <tr>
                    <th>Documento</th>
                    <th class="text-center">Prazo SLA</th>
                    <th class="text-center">Cliente</th>
                    <th class="text-center">Assunto</th>
                    <th class="col-sm-1 text-center">Abertura</th>
                    <th class="col-sm-1 text-center">Recebido</th>
                    <th class="col-sm-1 text-center">Dias</th>
                    <th class="col-sm-1 text-center">Ação</th>
                </tr>
                </thead>
                <tbody class='borderless'>
                <c:forEach items="${dadosList}" var="dados" varStatus="i">
                    <c:choose>
                        <c:when test="${i.count % 2 == 0}">
                            <c:set var='cor' value='#EEEEEE'/>
                        </c:when>
                        <c:otherwise>
                            <c:set var='cor' value='#FFFFFF'/>
                        </c:otherwise>
                    </c:choose>

                    <c:choose>
                        <c:when test="${dados.flagTrami == 0}">
                            <c:set var='negrito' value='bold'/>
                        </c:when>
                            <c:when test="${dados.flagTrami == 9}">
    						    <c:set var="negrito" value="bold"/>
							</c:when> 
                        <c:otherwise>
                            <c:set var='negrito' value='normal'/>
                        </c:otherwise>
                    </c:choose>

                    <tr style="background: ${cor}; font-weight: ${negrito};">
                        <td>

                            <input type="checkbox"
                                   name="loteCheck"
                                   value="${dados.numPro},${dados.numero},${dados.prioridade},${dados.idGedTramita},${dados.sequencial},${dados.flagTrami}"
                                   id="abrirLote-${i.count}" style="display: none;">

                            <!--
								<c:choose>
									<c:when test="${dados.slaId == 1}">
										<span class="label label-danger">${dados.slaHs}h - ${dados.slaDesc}</span>&nbsp;
									</c:when>
									<c:when test="${dados.slaId == 2}">
										<span class="label label-warning">${dados.slaHs}h - ${dados.slaDesc}</span>&nbsp;
									</c:when>
									<c:when test="${dados.slaId == 3}">
										<span class="label label-primary">${dados.slaHs}h - ${dados.slaDesc}</span>&nbsp;
									</c:when>
									<c:when test="${dados.slaId == 4}">
										<span class="label label-default">A definir - ${dados.slaDesc}</span>&nbsp;
									</c:when>
								</c:choose> 
								-->

                            <c:if test="${dados.prioridade == 1}">
                                <span class="fa fa-star" style="color: #f0ad4e;"></span>
                            </c:if>

                                <%-- <c:choose>
                                    <c:when test="${dados.assinatura != null }">
                                        <i style="color: green" class="fa fa-check-circle fa-1x"
                                            data-hover="tooltip" title="Assinado Digitalmente"></i>
                                    </c:when>
                                    <c:otherwise>
                                        <i style="color: red" class="fa fa-exclamation-circle fa-1x"
                                            data-hover="tooltip" title="Assinatura Digital Pendente"></i>
                                    </c:otherwise>
                                </c:choose> --%>

                            <a style="color: #337ab7;font-weight: 900;"
                               href="sistema?page=processo
									&action=visualizar
									&registro=${dados.numPro}
									&tramitacao=true&numPro=${dados.numPro}
									&processo=${dados.numero}
									&cliente=${dados.nomeCli}
									&assunto=${dados.descAssunto}
									&idTrami=${dados.idGedTramita}
									&flag=${dados.flagTrami}
									&despacharProcesso=true"
                            >
                                    ${dados.numero}
                                <c:if test="${dados.numPro == dados.documentoPrincipalCliente}">
                                    &nbsp<i class="fa fa-bookmark"></i>
                                </c:if>
                            </a>

                        </td>
                        <td class="text-center">
                            <span id="prazo-${dados.numPro}"></span>&nbsp;
                        </td>
                        <td style="text-align: center">${dados.nomeCli}</td>
                        <td class="text-center">${dados.descAssunto}</td>
                        <td class="col-sm-1 text-center">${dados.dataTextIni}</td>
                        <td class="col-sm-2 text-center">
                            <fmt:formatDate value="${dados.dataRec}" type="date" pattern="dd/MM/yyyy HH:mm"/>
                        </td>


                        <td class="text-center">${dados.dias}</td>
                        <!-- *** -->

                        <td class="col-sm-1 text-center">
                            <div class="btn-group">
                                <button type="button"
                                        class="btn btn-default btn-xs dropdown-toggle"
                                        data-toggle="dropdown">
                                    &nbsp<i class="fa fa-bars"></i>&nbsp
                                </button>
                                <ul class="dropdown-menu">
                                    <li style="display: none;">
                                        <form action="#" method="post">
                                            <!-- FORMS FILHOS NÃO FUNCIONAM SE NAO TIVER ESSE FORM NULL -->
                                            <button type="submit">...</button>
                                        </form>
                                    </li>
                                    <c:if test="${fn:contains(permissoesPerfil, 102)}">
                                        <li>
                                            <form action="sistema?page=emcliente" method="post">
                                                <input type="hidden" name="action" value="alterarStatus">
                                                <input type="hidden" name="numPro" value="${dados.numPro}">
                                                <input type="hidden" name="processo" value="${dados.numero}">
                                                <input type="hidden" name="statusGuarda" value="1">
                                                <button class="btn btn-default btn-sm btn-block btn-menu"
                                                        type="submit" data-placement="top" data-hover="tooltip"
                                                        title="Setar esse processo para guarda em cliente">
                                                    <i class="fa fa-user"></i>&nbsp Setar item cliente
                                                </button>
                                            </form>
                                        </li>
                                    </c:if>

                                    <c:if test="${dados.usuario_proc == 0}">
                                        <li>
                                            <form action="sistema?page=workflow" method="post">
                                                <input type="hidden" name="action" value="vincularUsuario"> <input
                                                    type="hidden" name="numPro" value="${dados.numPro}"> <input
                                                    type="hidden"
                                                    name="processo" value="${dados.numero}">
                                                <button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
                                                        data-placement="top" data-hover="tooltip"
                                                        title="Setar esse processo para um usuário em específico">
                                                    <i class="fa fa-user"></i>&nbsp Setar usuário
                                                </button>
                                            </form>
                                        </li>
                                    </c:if>

                                    <c:if test="${dados.usuario_proc > 0}">
                                        <li>
                                            <form action="sistema?page=workflow" method="post">
                                                <input type="hidden" name="action" value="processoDevolverSetor"> <input
                                                    type="hidden" name="numPro" value="${dados.numPro}"> <input
                                                    type="hidden"
                                                    name="usuario" value="0">
                                                <input type="hidden"
                                                       name="processo" value="${dados.numero}">
                                                <button class="btn btn-default btn-sm btn-block btn-menu" type="submit"
                                                        data-placement="top" data-hover="tooltip"
                                                        title="Processo na caixa de usuário deseja puxar para caixa de análise do setor">
                                                    <i class="fa fa-user"></i>&nbsp Processo em análise por:
                                                    <b>${dados.usuario_procDescricao}</b>, deseja retorná-lo à caixa de
                                                    análise
                                                </button>
                                            </form>
                                        </li>
                                    </c:if>

                                    <c:if test="${fn:contains(permissoesPerfil, 47)}">
                                        <li>
                                            <form action="sistema?page=workflow" method="post">
                                                <input type="hidden" name="action" value="despacharProc">
                                                <input type="hidden" name="numPro" value="${dados.numPro}">
                                                <input type="hidden" name="processo" value="${dados.numero}">
                                                <input type="hidden" name="assunto" value="${dados.descAssunto}">
                                                <input type="hidden" name="cliente" value="${dados.nomeCli}">
                                                <input type="hidden" name="prioridade" value="${dados.prioridade}">
                                                <input type="hidden" name="idTrami" value="${dados.idGedTramita}">
                                                <input type="hidden" name="sequencial" value="${dados.sequencial}">
                                                <input type="hidden" name="flag" value="${dados.flagTrami}">

                                                <button class="btn btn-default btn-sm btn-block btn-menu"
                                                        type="submit" data-placement="top" data-hover="tooltip"
                                                        title="Despachar esse processo: ${dados.numero}">
                                                    <i class="fa fa-send"></i>&nbsp Despachar
                                                </button>
                                            </form>
                                        </li>
                                    </c:if>
                                    
                                    <c:if test="${fn:contains(permissoesPerfil, 47)}">
                                        <li>
                                            <form action="sistema?page=workflow" method="post">
                                                <input type="hidden" name="action" value="despacharVariosSetores">
                                                <input type="hidden" name="numPro" value="${dados.numPro}">
                                                <input type="hidden" name="processo" value="${dados.numero}">
                                                <input type="hidden" name="assunto" value="${dados.descAssunto}">
                                                <input type="hidden" name="cliente" value="${dados.nomeCli}">
                                                <input type="hidden" name="prioridade" value="${dados.prioridade}">
                                                <input type="hidden" name="idTrami" value="${dados.idGedTramita}">
                                                <input type="hidden" name="sequencial" value="${dados.sequencial}">
                                                <input type="hidden" name="flag" value="${dados.flagTrami}">

                                                <button class="btn btn-default btn-sm btn-block btn-menu"
                                                        type="submit" data-placement="top" data-hover="tooltip"
                                                        title="Despachar esse processo: ${dados.numero}">
                                                    <i class="fa fa-send"></i>&nbsp Despachar para vários setores
                                                </button>
                                            </form>
                                        </li>
                                    </c:if>

                                    <c:if test="${fn:contains(permissoesPerfil, 48)}">
                                        <c:if test="${dados.numPro != dados.documentoPrincipalCliente}">
                                            <li>
                                                <form action="sistema?page=workflow" method="post">
                                                    <input type="hidden" name="action" value="arquivar">
                                                    <input type="hidden" name="numPro" value="${dados.numPro}">
                                                    <input type="hidden" name="processo" value="${dados.numero}">
                                                    <input type="hidden" name="assunto" value="${dados.codAss}">
                                                    <input type="hidden" name="idTrami" value="${dados.idGedTramita}">
                                                    <input type="hidden" name="flag" value="${dados.flagTrami}">
                                                    <input type="hidden" name="cliente" value="${dados.nomeCli}">
                                                    <input type="hidden" name="assuntoDesc"
                                                           value="${dados.descAssunto}">
                                                    <button class="btn btn-default btn-sm btn-block btn-menu"
                                                            type="submit" data-placement="top" data-hover="tooltip"
                                                            title="Arquivar esse processo: ${dados.numero}">
                                                        <i class="fa fa-hdd-o"></i>&nbsp Arquivar
                                                    </button>
                                                </form>
                                            </li>
                                        </c:if>
                                    </c:if>

                                    <c:if test="${fn:contains(permissoesPerfil, 49)}">
                                        <li>
                                            <form action="sistema?page=workflow" method="post">
                                                <input type="hidden" name="action" value="arquivarPermanente">
                                                <input type="hidden" name="numPro" value="${dados.numPro}">
                                                <input type="hidden" name="processo" value="${dados.numero}">
                                                <input type="hidden" name="assunto" value="${dados.codAss}">
                                                <input type="hidden" name="idTrami"
                                                       value="${dados.idGedTramita}"> <input type="hidden"
                                                                                             name="flag"
                                                                                             value="${dados.flagTrami}">
                                                <button class="btn btn-default btn-sm btn-block btn-menu"
                                                        type="submit" data-placement="top" data-hover="tooltip"
                                                        title="Arquivar permanente esse processo: ${dados.numero}">
                                                    <i class="fa fa-exclamation-circle"></i>&nbsp Enviar Arquivo
                                                    Permanente
                                                </button>
                                            </form>
                                        </li>
                                    </c:if>

                                    <c:if test="${fn:contains(permissoesPerfil, 50)}">
                                        <li>
                                            <form action="sistema?page=fase" method="post">
                                                <input type="hidden" name="action" value="setarFase">
                                                <input type="hidden" name="numPro" value="${dados.numPro}">
                                                <input type="hidden" name="processo" value="${dados.numero}">
                                                <input type="hidden" name="idTrami"
                                                       value="${dados.idGedTramita}"> <input type="hidden"
                                                                                             name="sequencial"
                                                                                             value="${dados.sequencial}">
                                                <input
                                                        type="hidden" name="flag" value="${dados.flagTrami}">
                                                <button class="btn btn-default btn-sm btn-block btn-menu"
                                                        type="submit" data-placement="top" data-hover="tooltip"
                                                        title="Despachar esse processo: ${dados.numero}">
                                                    <i class="fa fa-bullhorn"></i>&nbsp Prazo
                                                </button>
                                            </form>
                                        </li>
                                    </c:if>

                                    <c:if test="${fn:contains(permissoesPerfil, 51)}">
                                        <li>
                                            <form action="sistema?page=processo" method="post">
                                                <input type="hidden" name="action" value="visualizar">

                                                <input type="hidden" name="tramitacao" value="true">
                                                <input type="hidden" name="registro" value="${dados.numPro}">
                                                <input type="hidden" name="numPro" value="${dados.numPro}">
                                                <input type="hidden" name="processo" value="${dados.numero}">
                                                <input type="hidden" name="assunto" value="${dados.codAss}">
                                                <input type="hidden" name="idTrami" value="${dados.idGedTramita}">
                                                <input type="hidden" name="flag" value="${dados.flagTrami}">
                                                <input type="hidden" name="cliente" value="${dados.nomeCli}">
                                                <input type="hidden" name="prioridade" value="${dados.prioridade}">
                                                <input type="hidden" name="sequencial" value="${dados.sequencial}">
                                                <input type="hidden" name="flag" value="${dados.flagTrami}">

                                                <input type="hidden" name="despacharProcesso" value="true">

                                                <button class="btn btn-default btn-sm btn-block btn-menu"
                                                        type="submit" data-placement="top" data-hover="tooltip"
                                                        title="Visualizar e Movimentar esse processo: ${dados.numero}">
                                                    <i class="fa fa-eye"></i>&nbsp Visualizar documentação
                                                </button>
                                            </form>
                                        </li>
                                    </c:if>

                                    <c:if test="${fn:contains(permissoesPerfil, 52)}">
                                        <li>
                                            <form action="sistema?page=mesclagem" method="post">
                                                <input type="hidden" name="action" value="juntada"> <input
                                                    type="hidden" name="numProOri" value="${dados.numPro}">
                                                <input type="hidden" name="processoOri" value="${dados.numero}">
                                                <input type="hidden" name="prioridade"
                                                       value="${dados.prioridade}"> <input type="hidden"
                                                                                           name="idTrami"
                                                                                           value="${dados.idGedTramita}">
                                                <input
                                                        type="hidden" name="sequencial" value="${dados.sequencial}">
                                                <input type="hidden" name="flag" value="${dados.flagTrami}">
                                                <button class="btn btn-default btn-sm btn-block btn-menu"
                                                        type="submit" data-placement="top" data-hover="tooltip"
                                                        title="Juntada de processo">
                                                    <i class="fa fa-files-o"></i>&nbsp Juntada
                                                </button>
                                            </form>
                                        </li>
                                    </c:if>
                                    <c:if test="${fn:contains(permissoesPerfil, 80)}">
                                        <li>
                                            <form action="sistema?page=processo" method="post">
                                                <input type="hidden" name="action" value="editar">
                                                <input type="hidden" name="registro"
                                                       value="${dados.numPro}">
                                                <button class="btn btn-default btn-sm btn-block btn-menu"
                                                        type="submit" data-placement="top" data-hover="tooltip"
                                                        title="Editar informações do processo">
                                                    <i class="fa fa-pencil-square-o"></i> Editar processo
                                                </button>
                                            </form>
                                        </li>
                                    </c:if>


                                    <li>
                                        <script>
                                            $(document).ready(function () {
                                                $('#sendMailChamado-${dados.numPro}').click(function () {
                                                    $('#returnSendMail').hide();
                                                    $('#corpoEmail').show();
                                                    $.ajax({
                                                        url: 'email',
                                                        data: {
                                                            emailChamado: true,
                                                            email: "${dados.emailCliente}",
                                                            processo: "${dados.numero}",
                                                            numPro: "${dados.numPro}"
                                                        },
                                                        success: function (dados) {
                                                            $('#conteudoMail').html(dados);
                                                        }
                                                    });
                                                });
                                            });
                                        </script>
                                        <script type="text/javascript">
                                            if (${dados.slaHs>0} &&
                                            ${dados.flagTrami != 0})
                                            {
                                                var today = Date.now();
                                                var inicio = new Date("${dados.dataRec}");
                                                document.getElementById("prazo-${dados.numPro}").innerHTML = (${dados.slaHs}-(today - inicio) / 36e5).toFixed(0) + "h";
                                            }
                                            else
                                            {
                                                document.getElementById("prazo-${dados.numPro}").innerHTML = "";
                                            }
                                        </script>
                                        <a href="#" class="btn btn-default btn-sm btn-block btn-menu"
                                           style="padding: 5px 10px;" data-placement="top"
                                           data-hover="tooltip" title="Enviar e-mail"
                                           data-toggle="modal" data-target=".sendMail"
                                           data-value="${dados.emailCliente}"
                                           data-processo="${dados.numero}"
                                           id="sendMailChamado-${dados.numPro}">
                                            <i class="fa fa-envelope-o"></i> Enviar e-mail
                                        </a>
                                    </li>
                                    <li>
                                        <button class="btn btn-default btn-sm btn-block btn-menu" type="button"
                                                data-placement="top" data-number="${dados.numero}"
                                                data-process="${dados.numPro}"
                                                data-value="${dados.idGedTramita}" data-hover="tooltip"
                                                title="Tramitações do processo: ${dados.numero}"
                                                data-toggle="modal" data-target=".listaTrami"
                                                id="listaTrami-${dados.numPro}">
                                            <i class="fa fa-file-o"></i> Tramitações
                                        </button>
                                    </li>
                                </ul>
                            </div>

                        </td>
                    </tr>

                    <tr style="background: ${cor}; font-weight: ${negrito};">
                        <td colspan="5">
                            <!-- *** -->
                            <c:choose>
                                <c:when test="${dados.slaId == 1}">
                                    <span class="label label-danger">${dados.slaHs}h - ${dados.slaDesc}</span>&nbsp;
                                </c:when>
                                <c:when test="${dados.slaId == 2}">
                                    <span class="label label-warning">${dados.slaHs}h - ${dados.slaDesc}</span>&nbsp;
                                </c:when>
                                <c:when test="${dados.slaId == 3}">
                                    <span class="label label-primary">${dados.slaHs}h - ${dados.slaDesc}</span>&nbsp;
                                </c:when>
                                <c:when test="${dados.slaId == 4}">
                                    <span class="label label-default">A definir - ${dados.slaDesc}</span>&nbsp;
                                </c:when>
                            </c:choose>
                            <small>Último local:
                                    ${dados.locTramiDesc} &nbsp;-&nbsp;
                                <fmt:formatDate value="${dados.dataTrami}" type="date"
                                                pattern="dd/MM/yyyy HH:mm"/> &nbsp|&nbsp Enviado por:
                                    ${dados.usuTrami} &nbsp|&nbsp

                                <c:if test="${dados.codFase > 0}">
                                    <c:choose>
                                        <c:when test="${dados.qtdeDiasCorridos >= dados.qtdeDiasAviso && dados.qtdeDiasCorridos < dados.qtdeDiasVenc}">
                                            <i class="fa fa-flag fa-lg" style="color: #f0ad4e;"></i>
                                        </c:when>
                                        <c:when test="${dados.qtdeDiasCorridos >= dados.qtdeDiasVenc}">
                                            <i class="fa fa-flag fa-lg" style="color: #d9534f;"></i>
                                        </c:when>
                                        <c:otherwise>
                                            <i class="fa fa-flag fa-lg" style="color: #5cb85c;"></i>
                                        </c:otherwise>
                                    </c:choose>
                                    &nbsp;
                                    Prazo: ${dados.descricaoFase} &nbsp;&nbsp;
                                    Aviso: ${dados.dataAviso} &nbsp;&nbsp;
                                    Vencimento: ${dados.dataVenc} &nbsp;&nbsp;
                                </c:if>
                            </small>
                        </td>
                        <td></td>
                        <td colspan="2" class="text-right">
                            <script>
                                $(document).ready(function () {
                                    $(document).on('click', '#tempPdf-${dados.numPro}', function () {
                                        $varNumber = $(this).data('number');
                                        $varProcess = $(this).data('process');
                                        $varValue = $(this).data('value');
                                        $.ajax({
                                            url: 'ajax',
                                            data: {
                                                openTempPdfTrami: $varValue,
                                                process: $varProcess,
                                                number: $varNumber,
                                            },
                                            success: function (dados) {
                                                $('#conteudoPdf').html(dados);
                                            }
                                        });

                                    });


                                    $(document).on('click', '#tempObs-${dados.numPro}', function () {
                                        $varProcess = $(this).data('process');
                                        $.ajax({
                                            url: 'ajax',
                                            data: {
                                                obsByProccess: $varProcess,
                                            },
                                            success: function (dados) {
                                                var conteudo = "<h2><small>Documento:</small><br>${dados.numero}</h2><hr>" + dados;
                                                $('#conteudoObs').html(conteudo);
                                            }
                                        });


                                        $('#conteudoObs').html($(this).data('value'));
                                    });

                                    $(document).on('click', '#listaTrami-${dados.numPro}', function () {
                                        $varNumber = $(this).data('number');
                                        $varProcess = $(this).data('process');
                                        $varValue = $(this).data('value');
                                        $.ajax({
                                            url: 'ajax',
                                            data: {
                                                openListaTramitacoes: $varValue,
                                                process: $varProcess,
                                                number: $varNumber,
                                            },
                                            success: function (dados) {
                                                $('#conteudoListaTrami').html(dados);
                                            }
                                        });

                                    });

                                    $(document).on('click', '#tempPdf', function () {
                                        $varNumber = $(this).data('number');
                                        $varProcess = $(this).data('process');
                                        $varValue = $(this).data('value');
                                        $.ajax({
                                            url: 'ajax',
                                            data: {
                                                openTempPdfTrami: $varValue,
                                                process: $varProcess,
                                                number: $varNumber,
                                            },
                                            success: function (dados) {
                                                $('#conteudoPdf').html(dados);
                                                var nome = document.getEelementByID('nome').value;
                                                var Cargo
                                            /
                                                Setor = document.getEelementByID('CargoSetor').value;
                                                var Email = document.getEelementByID('email').value;
                                                var Telefone
                                                1 = document.getEelementByID('telefone1').value;
                                                var Telefone
                                                2 = document.getEelementByID('telefone2').value;
                                                var Aniv = document.getEelementByID('aniv').value;
                                                var table = document.getEelementByID('tabela');
                                                var row = table.insertRow(count);
                                                var cell1 = row.insertCell(0);
                                                var cell2 = row.insertCell(1);
                                                var cell3 = row.insertCell(2);
                                                cell1.innerHTML = nome;
                                                cell2.innerHTML = "NEW CELL2";
                                                cell3.innerHTML = "NEW CELL3";
                                                cell4.innerHTML = "NEW CELL4";
                                                cell5.innerHTML = "NEW CELL5";
                                                cell6.innerHTML = "NEW CELL6";
                                                table.style.visibility = visite;
                                                count++;
                                            }
                                        });
                                    });

                                    $(document).on('click', '#desativarTramiMovi', function () {

                                        $("#returnAjaxTramiDesativar").hide();
                                        $("#infoTramiDesativar").show();

                                        $varLocal = $(this).data('local');
                                        $varUser = $(this).data('user');
                                        $varProcess = $(this).data('process');
                                        $varValue = $(this).data('value');
                                        $input = "<input type='hidden' data-process='" + $varProcess + "' data-value='" + $varValue + "' id='hiddenModalDesativar'/>";
                                        $('#infoTramiDesativar').html("Tem certeza que deseja desativar:<br><br><b> " + $varLocal + " - " + $varUser + "</b><br><br>" + $input);
                                    });
                                    $(document).on('click', '#desativar', function () {
                                        $varProcess = $("#hiddenModalDesativar").data('process');
                                        $varValue = $("#hiddenModalDesativar").data('value');
                                        $.ajax({
                                            url: 'ajax',
                                            data: {
                                                process: $varProcess,
                                                desativarTramiMov: $varValue
                                            },
                                            success: function (dados) {
                                                $.ajax({
                                                    url: 'ajax',
                                                    data: {
                                                        openListaTramitacoes: "True",
                                                        process: $varProcess,
                                                    },
                                                    success: function (dados) {
                                                        $('#conteudoListaTrami').html(dados);
                                                    }
                                                });
                                                $("#infoTramiDesativar").hide();
                                                $('#returnAjaxTramiDesativar').html(dados);
                                                $('#returnAjaxTramiDesativar').fadeIn();
                                            }
                                        });

                                    });

                                    $(document).on('click', '#ativarTramiMovi', function () {

                                        $("#returnAjaxTramiAtivar").hide();
                                        $("#infoTramiAtivar").show();

                                        $varLocal = $(this).data('local');
                                        $varUser = $(this).data('user');
                                        $varProcess = $(this).data('process');
                                        $varValue = $(this).data('value');
                                        $input = "<input type='hidden' data-process='" + $varProcess + "' data-value='" + $varValue + "' id='hiddenModalAtivar'/>";
                                        $('#infoTramiAtivar').html("Tem certeza que deseja ativar:<br><br><b> " + $varLocal + " - " + $varUser + "</b><br><br>" + $input);
                                    });
                                    $(document).on('click', '#ativar', function () {
                                        $varProcess = $("#hiddenModalAtivar").data('process');
                                        $varValue = $("#hiddenModalAtivar").data('value');
                                        $.ajax({
                                            url: 'ajax',
                                            data: {
                                                process: $varProcess,
                                                ativarTramiMov: $varValue
                                            },
                                            success: function (dados) {
                                                $.ajax({
                                                    url: 'ajax',
                                                    data: {
                                                        openListaTramitacoes: "True",
                                                        process: $varProcess,
                                                    },
                                                    success: function (dados) {
                                                        $('#conteudoListaTrami').html(dados);
                                                    }
                                                });
                                                $("#infoTramiAtivar").hide();
                                                $('#returnAjaxTramiAtivar').html(dados);
                                                $('#returnAjaxTramiAtivar').fadeIn();
                                            }
                                        });

                                    });

                                    $(document).on('click', '#atualizarTramitacao', function () {
                                        $.ajax({
                                            url: 'ajax',
                                            data: {
                                                atualizarTramitacao: $(this).data('value'),
                                                number: $(this).data('number'),
                                                process: $(this).data('process')
                                            },
                                            success: function (dados) {
                                                $('#listaTramitacao').html(dados);
                                            }
                                        });

                                    });
                                });
                            </script>
                            <button class="btn btn-default btn-xs" type="button"
                                    data-placement="top" data-number="${dados.numero}"
                                    data-process="${dados.numPro}"
                                    data-value="${dados.idGedTramita}" data-hover="tooltip"
                                    title="Tramitação do processo: ${dados.numero}"
                                    data-toggle="modal" data-target=".tempPdf" id="tempPdf-${dados.numPro}">
                                <i class="fa fa-file-o"></i> Trami.
                            </button>
                            <button class="btn btn-default btn-xs" type="button"
                                    data-placement="top"
                                    data-process="${dados.numPro}"
                                    data-hover="tooltip"
                                    title="Observação do processo: ${dados.numero}"
                                    data-toggle="modal" data-target=".processoObs" id="tempObs-${dados.numPro}">
                                <i class="fa fa-file-o"></i> Obs.
                            </button>
                        </td>
                    </tr>

                </c:forEach>
                </tbody>
            </table>


            <%-- <div class="text-center">

                <b>${vlIni} - ${vlFim} de ${contador} &nbsp&nbsp|&nbsp&nbsp</b>

                <c:if test="${currentPage != 1}">
                    <a
                        href="sistema?page=workflow&action=${action}&tipo=${tipo}&abaNormal=${abaNormal}&abaAssunto=${abaAssunto}&abaFase=${abaFase}&abaUsuario=${abaUsuario}&abaLocal=${abaLocal}&paramPagination=true&pagina=${currentPage - 1}"
                        class="btn btn-sm btn-default">Anterior</a>

                </c:if>
                <c:if test="${currentPage lt numberOfPages}">
                    <a
                        href="sistema?page=workflow&action=${action}&tipo=${tipo}&abaNormal=${abaNormal}&abaAssunto=${abaAssunto}&abaFase=${abaFase}&abaUsuario=${abaUsuario}&abaLocal=${abaLocal}&paramPagination=true&pagina=${currentPage + 1}"
                        class="btn btn-sm btn-default">Próxima</a>
                </c:if>
            </div> --%>

        </c:otherwise>
    </c:choose>
</form>