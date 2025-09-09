/**
 *
 */

//$('form').click($(".alert").fadeIn("slow", function() {
//	$('.alert').addClass('on')
//}));

$(function () {
    $('[data-hover="tooltip"]').tooltip()
})

$('#myTabs a').click(function (e) {
    e.preventDefault()
    $(this).tab('show')
})

$(document).ready(function () {
    $('#datepicker1').datepicker({
        format: "dd/mm/yyyy",
        todayBtn: "linked",
        language: "pt-BR",
        orientation: "top left",
        autoclose: true,
        todayHighlight: true
    });
});
$(document).ready(function () {
    $('#datepicker2').datepicker({
        format: "dd/mm/yyyy",
        todayBtn: "linked",
        language: "pt-BR",
        orientation: "top left",
        autoclose: true,
        todayHighlight: true
    });
});
$(document).ready(function () {
    $('#datepicker3').datepicker({
        format: "dd/mm/yyyy",
        todayBtn: "linked",
        language: "pt-BR",
        orientation: "top left",
        autoclose: true,
        todayHighlight: true
    });
    $('#datepicker4').datepicker({
        format: "dd/mm/yyyy",
        todayBtn: "linked",
        language: "pt-BR",
        orientation: "top left",
        autoclose: true,
        todayHighlight: true
    });
});

$(document).ready(function () {
    $('#datepicker5').datepicker({
        format: "dd/mm/yyyy",
        todayBtn: "linked",
        language: "pt-BR",
        orientation: "top left",
        autoclose: true,
        todayHighlight: true
    });
    $('#datepicker6').datepicker({
        format: "dd/mm/yyyy",
        todayBtn: "linked",
        language: "pt-BR",
        orientation: "top left",
        autoclose: true,
        todayHighlight: true
    });
    $('#datepicker7').datepicker({
        format: "dd/mm/yyyy",
        todayBtn: "linked",
        language: "pt-BR",
        orientation: "top left",
        autoclose: true,
        todayHighlight: true
    });
    $('#datepicker8').datepicker({
        format: "dd/mm/yyyy",
        todayBtn: "linked",
        language: "pt-BR",
        orientation: "top left",
        autoclose: true,
        todayHighlight: true
    });
});

$(document).ready(function () {
    $('#cpfCnpj').focusout(function () {
        $.ajax({
            url: 'ajax', data: {
                consultaCpfCnpj: $('#cpfCnpj').val()
            }, success: function (dados) {
                $('#nomeRequerente').val(dados);
                $('#nomeRequerenteHidden').val(dados);
            }
        });
    });
});
$(document).ready(function () {
    $('#cpfCnpjComOrgao').focusout(function () {
        $varOrgao = $(this).data('orgao');
        $.ajax({
            url: 'ajax', data: {
                cpfCnpjComOrgao: $('#cpfCnpjComOrgao').val(), orgaoAjax: $varOrgao
            }, success: function (dados) {
                $('#nomeRequerente').val(dados);
                $('#nomeRequerenteHidden').val(dados);
            }
        });
    });
});

$(document).ready(function () {
    $('.checkCpfCnpjAjax').focusout(function () {
        $.ajax({
            url: 'ajax', data: {
                validaCpfCnpj: $('#cpfCnpjAjax').val()
            }, beforeSend: function () {
                $(".checkCpfCnpj").fadeIn();
                $(".checkCpfCnpj").html("Verificando...");
            }, success: function (dados) {
                $(".checkCpfCnpj").html(dados);
                $('#cadReqButton').prop('disabled', false);
            }, error: function (request, status, error) {
                $(".checkCpfCnpj").html(request.responseText);
                $('#cadReqButton').prop('disabled', true);
            }
        });
    });
});

$(document).ready(function () {
    $('#consultaCnpjOrgao').focusout(function () {
        $.ajax({
            url: 'ajax', data: {
                consultaCnpjOrgao: $('#consultaCnpjOrgao').val()
            }, beforeSend: function () {
                $(".checkCpfCnpj").fadeIn();
                $(".checkCpfCnpj").html("Verificando...");
            }, success: function (dados) {
                $(".checkCpfCnpj").html(dados);
            }
        });
    });
});

$(document).ready(function () {
    $('#validaCpf').focusout(function () {
        $.ajax({
            url: 'ajax', data: {
                validaCpf: $('#validaCpf').val()
            }, beforeSend: function () {
                $(".checkCpfCnpj").fadeIn();
                $(".checkCpfCnpj").html("Verificando...");
            }, success: function (dados) {
                $(".checkCpfCnpj").html(dados);
            }
        });
    });
});

$(document).ready(function () {
    $('#nomeRequerenteConsult').keyup(function () {
        $.ajax({
            url: 'ajax', data: {
                nomeRequerente: $('#nomeRequerenteConsult').val()
            }, success: function (dados) {
                $('#conteudoAjaxModal').html(dados);
            }
        });
    });
});

$(document).on('click', '.selecReq', function () {
    $varName = $(this).data('name');
    $varValue = $(this).data('value');

    $('#nomeRequerente').val($varName);
    $('#nomeRequerenteHidden').val($varName);
    $('#nomeRequerente-two').val($varName);
    $('#cpfCnpj').val($varValue);
    $('#cpfCnpj-two').val($varValue);

    $('.selecReq').not(this).removeClass("tdSelected");
    $(this).addClass("tdSelected");

});

$(document).ready(function () {
    $('.consultbox').keyup(function () {
        $.ajax({
            url: 'ajax', data: {
                clienteBox: $('.consultbox').val()
            }, success: function (dados) {
                $(".comboboxClose").show();
                $(".combobox").show();
                $('#conteudoAjax').html(dados);
            }
        });
    });

    $('.comboboxClose').click(function () {
        $(".combobox").hide();
        $(".comboboxClose").hide();
    });
});

$(document).keyup(function (e) {
    if (e.keyCode == 27) {
        $(".combobox").hide();
        $(".comboboxClose").hide();
    }
});

$(document).ready(function () {
    $('#selectSubtipo').change(function () {
        $.ajax({
            url: 'ajax', data: {
                subtipo: $('#selectSubtipo').val()
            }, success: function (dados) {
                $('#subtipos').html(dados);
            }
        });
    });
});

$(document).ready(function () {
    $('#selectSubtipoPeticionamento').change(function () {
        $.ajax({
            url: 'ajax', data: {
                subtipoPeticionamento: $('#selectSubtipoPeticionamento').val()
            }, success: function (dados) {
                $('#subtipos').html(dados);
            }
        });
    });
});

$(document).ready(function () {
    $('#clienteCadAjaxButton').click(function () {
        $.ajax({
            url: 'ajax', data: {
                cadReq: "true"
            }, success: function (dados) {
                $('#clienteCadAjax').html(dados);
            }
        });
    });
});
$(document).ready(function () {
    $('#clienteCadAjaxButtonCertidao').click(function () {
        $.ajax({
            url: 'ajax', data: {
                cadReq: "true", tipoCerdicao: "true"
            }, success: function (dados) {
                $('#clienteCadAjax').html(dados);
            }
        });
    });
});

$(document).ready(function () {
    $('#selectCidade').click(function () {
        $.ajax({
            url: 'ajax', data: {
                selectCidade: $('#selectCidade').val()
            }, success: function (dados) {
                $('#cidades').html(dados);
            }
        });
    });
});

$(document).ready(function () {
    $('#selectLocal').change(function () {
        $.ajax({
            url: 'ajax', data: {
                selectLocal: $('#selectLocal').val()
            }, success: function (dados) {
                $('#locais').html(dados);
            }
        });
        $.ajax({
            url: 'ajax', data: {
                selectPerfil: $('#selectLocal').val()
            }, success: function (dados) {
                $('#perfis').html(dados);
            }
        });
    });
});

$(document).ready(function () {
    $('#selectCidadeCliente').click(function () {
        $.ajax({
            url: 'ajax', data: {
                selectCidade: $('#selectCidadeCliente').val()
            }, success: function (dados) {
                $('#cidadesCliente').html(dados);
            }
        });
    });
});

$(document).ready(function () {
    $('#processoBox').keyup(function () {
        $.ajax({
            url: 'ajax', data: {
                processoBox: $('#processoBox').val()
            }, success: function (dados) {
                $(".combobox").show();
                $('#conteudoAjax').html(dados);
            }
        });
    });

    $(document).on('click', '#numProLink', function () {
        $varName = $(this).data('name');
        $varValue = $(this).data('value');

        $.ajax({
            url: 'ajax', data: {
                dadosProcesso: $varName
            }, success: function (dados) {
                $('#valueNumPro').val($varName);
                $('#processoBox').val($varValue);
                $(".combobox").hide();
                $(".dadosbox").show();
                $('#dadosAjax').html(dados);
            }
        });

    });

    $('#numProLink').focusout(function () {
        $(".combobox").hide();
    });

});

function sortSelect(selElem) {
    let i;
    const tmpAry = [];
    for (i = 0; i < selElem.options.length; i++) {
        tmpAry[i] = [];
        tmpAry[i][0] = selElem.options[i].text;
        tmpAry[i][1] = selElem.options[i].value;
    }
    tmpAry.sort();
    while (selElem.options.length > 0) {
        selElem.options[0] = null;
    }
    for (i = 0; i < tmpAry.length; i++) {
        selElem.options[i] = new Option(tmpAry[i][0], tmpAry[i][1]);
    }

}

$(document).on('click', '#selectModelo', function () {
    $varNumPro = $(this).data('value');
    $nomeCampo = "texto";
    if ($(this).attr("camponome")) $nomeCampo = $(this).attr("camponome");
    $.ajax({
        url: 'ajax', data: {
            modelo: $('#modelos').val(), numberPro: $varNumPro, nomeCampo: $nomeCampo
        }, success: function (dados) {
            $("#loadModelo").html(dados);
        }
    });
});

$(document).ready(function () {
    $(document).on('click', '#tempPdf', function () {
        $varNumber = $(this).data('number');
        $varProcess = $(this).data('process');
        $varValue = $(this).data('value');
        $.ajax({
            url: 'ajax', data: {
                openTempPdfTrami: $varValue, process: $varProcess, number: $varNumber,
            }, success: function (dados) {
                $('#conteudoPdf').html(dados);
            }
        });

    });
});

$(document).ready(function () {
    $(document).on('click', '#openPdfObs', function () {
        $.ajax({
            url: 'ajax', data: {
                openPdfObs: $(this).data('value'), number: $(this).data('number')
            }, success: function (dados) {
                $('#conteudoPdf').html(dados);
            }
        });

    });
});


$(document).ready(function () {
    $(document).on('click', '#atualizarMovimentacao', function () {
        $.ajax({
            url: 'ajax', data: {
                atualizarMovimentacao: $(this).data('value'),
                number: $(this).data('number'),
                process: $(this).data('process')
            }, success: function (dados) {
                $('#listaMovimentacao').html(dados);
            }
        });

    });
});

$(document).ready(function () {
    $(document).on('click', '#atualizarTramitacao', function () {
        $.ajax({
            url: 'ajax', data: {
                atualizarTramitacao: $(this).data('value'),
                number: $(this).data('number'),
                process: $(this).data('process')
            }, success: function (dados) {
                $('#listaTramitacao').html(dados);
            }
        });

    });
});

$(document).ready(function () {
    $(document).on('click', '#viewDisables', function () {
        $.ajax({
            url: 'ajax', data: {
                viewDisables: $(this).data('value'), number: $(this).data('number'), process: $(this).data('process')
            }, success: function (dados) {
                $('#listaMovimentacao').html(dados);
            }
        });

    });
});


$(document).ready(function () {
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
            url: 'ajax', data: {
                process: $varProcess, desativarTramiMov: $varValue
            }, success: function (dados) {
                $("#infoTramiDesativar").hide();
                $('#returnAjaxTramiDesativar').html(dados);
                $('#returnAjaxTramiDesativar').fadeIn();
            }
        });

    });
});

$(document).ready(function () {
    $(document).on('click', '#desativarJuntada', function () {

        $("#returnAjaxJuntadaDesativar").hide();
        $("#infoJuntadaDesativar").show();

        //alert("here!");

        $varIdJuntada = $(this).data('juntada');
        $varUser = $(this).data('user');
        $varProcess = $(this).data('process');
        $varValue = $(this).data('value');
        $input = "<input type='hidden' data-process='" + $varProcess + "' data-value='" + $varValue + "' id='hiddenModalDesativarJuntada'/>";
        $('#infoJuntadaDesativar').html("Tem certeza que deseja desativar a juntada:<br><br><b> ID Juntada:" + $varIdJuntada + "</b><br><br>" + $input);
    });

    $(document).on('click', '#desativarJuntadaNew', function () {
        $varProcess = $("#hiddenModalDesativarJuntada").data('process');
        $varValue = $("#hiddenModalDesativarJuntada").data('value');
        $.ajax({
            url: 'ajax', data: {
                desativarJuntada: $varValue
            }, success: function (dados) {
                $("#infoJuntadaDesativar").hide();
                $('#returnAjaxJuntadaDesativar').html(dados);
                $('#returnAjaxJuntadaDesativar').fadeIn();
            }
        });

    });
});


$(document).ready(function () {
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
            url: 'ajax', data: {
                process: $varProcess, ativarTramiMov: $varValue
            }, success: function (dados) {
                $("#infoTramiAtivar").hide();
                $('#returnAjaxTramiAtivar').html(dados);
                $('#returnAjaxTramiAtivar').fadeIn();
            }
        });

    });
});

$(document).ready(function () {
//	$('.ciaMask').mask('0000000000');
//	$('.oabMask').mask('000000');
//	$('.cpfMask').mask('000.000.000-00');
//	$('.cnpjMask').mask('00.000.000/0000-00');
    $('.celular').mask('(00) 000000000');
    $('.cep').mask('00.000-000');
    $('.data').mask('00/00/0000');
});

$(document).on('click', '#radioCpf', function () {
//	$('#cpfCnpj').attr("placeholder", "CPF");
//	$('#cpfCnpj').mask('000.000.000-00');
});
$(document).on('click', '#radioCnpj', function () {
//	$('#cpfCnpj').attr("placeholder", "CNPJ");
//	$('#cpfCnpj').mask('00.000.000/0000-00');
});

$(document).on('click', '#radioOAB', function () {
//	$('#cpfCnpj').attr("placeholder", "OAB");
//	$('#cpfCnpj').mask('000000');
});

$(document).on('click', '#radioCIA', function () {
//	$('#cpfCnpj').attr("placeholder", "CIA");
//	$('#cpfCnpj').mask('0000000000');
});


$(document).on('click', '#radioOabAjax', function () {
//	$('#cpfCnpjAjax').attr("placeholder", "OAB");
//	$('#cpfCnpjAjax').mask('000000');
});

$(document).on('click', '#radioCiaAjax', function () {
//	$('#cpfCnpjAjax').attr("placeholder", "CIA");
//	$('#cpfCnpjAjax').mask('0000000000');
});


$(document).on('click', '#radioCpfAjax', function () {
//	$('#cpfCnpjAjax').attr("placeholder", "CPF");
//	$('#cpfCnpjAjax').mask('000.000.000-00');
});

$(document).on('click', '#radioCnpjAjax', function () {
//	$('#cpfCnpjAjax').attr("placeholder", "CNPJ");
//	$('#cpfCnpjAjax').mask('00.000.000/0000-00');
});

$(document).ready(function () {
    $('#processoCheckAjax').focusout(function () {
        $.ajax({
            url: 'ajax', data: {
                validaProcesso: $('#processoCheckAjax').val()
            }, beforeSend: function () {
                $(".checkProcess").fadeIn();
                $(".checkProcess").html("Verificando...");
            }, success: function (dados) {
                $(".checkProcess").html(dados);
            }
        });
    });
});

$(document).ready(function () {
    $('#emailCheckAjax').keyup(function () {
        $.ajax({
            url: 'ajax', data: {
                validaEmailUsuario: $('#emailCheckAjax').val()
            }, beforeSend: function () {
                $(".checkEmail").fadeIn();
                $(".checkEmail").html("Verificando...");
            }, success: function (dados) {
                $(".checkEmail").html(dados);
            }
        });
    });
});


$(document).ready(function () {
    $('#processoCheckJuntada').focusout(function () {
        $.ajax({
            url: 'ajax', data: {
                validaJuntada: $('#processoCheckJuntada').val()
            }, beforeSend: function () {
                $(".checkJuntada").fadeIn();
                $(".checkJuntada").html("Verificando...");
            }, success: function (dados) {
                $(".checkJuntada").html(dados);
            }
        });
    });
});


$(document).ready(function () {
    $(document).on('click', '#modeloOficio', function () {
        $varModelo = $(this).data('modelo');
        $.ajax({
            url: 'ajax', data: {
                modeloOficio: $varModelo
            }, success: function (dados) {
                $('#conteudoModelo').html(dados);
            }
        });

    });
});

$(document).ready(function () {
    $(document).on('click', '#observacaoConvenio', function () {
        $varModelo = $(this).data('obs');
        $('#conteudoOBS').html($varModelo);
    });
});


$(document).ready(function () {
    $(document).on('click', '#fluxoAssunto', function () {
        $varModelo = $(this).data('value');
        $.ajax({
            url: 'ajax', data: {
                fluxoAssunto: $varModelo
            }, success: function (dados) {
                $('#conteudoFluxoAssunto').html(dados);
            }
        });

    });
});

$(document).ready(function () {
    $('#gerarCaixa').on('click', function () {
        $.ajax({
            url: 'ajax', data: {
                gerarCaixa: $('#caixaAjax').val()
            }, success: function (dados) {
                $('#caixaAjax').val(dados);

            }
        });
    });
});

$(document).ready(function () {
    $('.alerta-fechar').click(function () {
        $('.alerta').addClass('bounceOutRight')
    });
});

