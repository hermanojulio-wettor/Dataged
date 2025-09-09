<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 09:55
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%--<div id="visualizarDoc" style="display: none;">--%>
<%--    <br> Arquivo: <b class="nomeArquivo"></b>--%>
<%--    <button class="btn btn-default btn-xs pull-right"--%>
<%--            id="voltarListaArq">--%>
<%--        <i class="fa fa-angle-double-left "></i> Voltar para lista--%>
<%--    </button>--%>
<%--    <hr>--%>
<%--    <div id="viewArq" class="text-center"></div>--%>
<%--</div>--%>

<br>
<p class="breadcrumb-ged" id="cabecalhoList">Gerar contratos</p>
<br>
<button class="btn btn-default btn-sm" id="generateContratoUm"
        data-value="${dadosProc.numPro}"
        data-documentoprincipal="${documentoPrincipal.numero}"
        data-nomeempresa="${dadosCliente.nome}"
        data-cfpcnpjempresa="${dadosCliente.cpfCnpj}"
>
    <i class="fa fa-compress"></i> Termos gerais de contratação
</button>

&nbsp&nbsp&nbsp

<button class="btn btn-default btn-sm" id="generateContratoDois"

        data-value="${dadosProc.numPro}"

        data-numerocm="${documentoPrincipal.numero}"
        data-numeroos="${dadosProc.numero}"
        data-nomeempresaum="${dadosCliente.nome}"
        data-nomeempresadois="${dadosCliente.nome}"
        data-dataos="${dataCadastroProcesso}"
        data-cpfcnpjempresa="${dadosCliente.cpfCnpj}"
        data-enderecoempresa="${dadosCliente.enderecoC}"
        data-bairroempresa="${dadosCliente.bairroC}"
        data-cepempresa="${dadosCliente.cepC}"
        data-emailempresa="${dadosCliente.email}"
        data-cidadeempresa="${dadosCliente.cidadeC}"
        data-telefoneempresa="${dadosCliente.telefoneCom}"

        data-nomerepum="${dadosCliente.socios[0].nomeSocio}"
        data-profissaorepum="${dadosCliente.socios[0].profissao}"
        data-rgrepum="${dadosCliente.socios[0].rgSocio}"
        data-telefonerepum=""
        data-emailrepum="${dadosCliente.socios[0].email}"
        data-cpfrepum="${dadosCliente.socios[0].cnpjcpf}"

        data-nomerepdois="${dadosCliente.socios[1].nomeSocio}"
        data-profissaorepdois="${dadosCliente.socios[1].profissao}"
        data-rgrepdois="${dadosCliente.socios[1].rgSocio}"
        data-telefonerepdois=""
        data-emailrepdois="${dadosCliente.socios[1].email}"
        data-cpfrepdois="${dadosCliente.socios[1].cnpjcpf}"

        data-formapgto="${os.formaPgto}"
        data-valorhonorarios="${proposta.valorNegociado}"
        data-qtdeparcelas="${proposta.qtdeParcela}"
        data-datavencimentohonorarios="${dataVencimentoOS}"

        data-tabela_servicos_um="${tabelaServicosUm}"

        data-valor_manutencao_anual="${valorManutencaoAnual}"
        data-peticao_aplicavel="${peticaoAplicavel}"
        data-peticao_nao_aplicavel="${peticaoNaoAplicavel}"
        data-multa_aplicavel="${multaAplicavel}"
        data-multa_nao_aplicavel="${multaNaoAplicavel}"

        data-razao_social_org="${orgEmpFaturamento.razaoSocial}"
        data-cpf_cnpj_org="${orgEmpFaturamento.cnpj}"
        data-endereco_org="${orgEmpFaturamento.endereco} ${orgEmpFaturamento.numero}"
        data-cidade_uf_org="${orgEmpFaturamento.cidade}/${orgEmpFaturamento.estado}"
        data-telefone_org="${orgEmpFaturamento.telefone}"
        data-email_org="${orgEmpFaturamento.email}"
        data-bairro_org="${orgEmpFaturamento.bairro}"
        data-cep_org="${orgEmpFaturamento.cep}"
        data-site_org=" "


><i class="fa fa-compress"></i> Ordem de serviços
</button>

<br>
<br>
<div id="returnFile"></div>

<script>
    $(document).on('click', '#generateContratoUm', function () {
        $varValue = $(this).data('value');
        $documentoPrincipal = $(this).data('documentoprincipal');
        $nomeEmpresa = $(this).data('nomeempresa');
        $cfpCnpjEmpresa = $(this).data('cfpcnpjempresa');
        $.ajax({
            url: 'ajax',
            data: {
                generateContratoUm: $varValue,
                documentoPrincipal: $documentoPrincipal,
                nomeEmpresa: $nomeEmpresa,
                cfpCnpjEmpresa: $cfpCnpjEmpresa,
            },
            success: function (dados) {
                $('#returnFile').html(dados);
            }
        });
    });
    $(document).on('click', '#generateContratoDois', function () {

        $varValue = $(this).data('value');
        $numeroCm = $(this).data('numerocm');
        $numeroOs = $(this).data('numeroos');
        $nomeEmpresaUm = $(this).data('nomeempresaum');
        $nomeEmpresaDois = $(this).data('nomeempresadois');
        $dataOs = $(this).data('dataos');
        $cpfCnpjEmpresa = $(this).data('cpfcnpjempresa');
        $enderecoEmpresa = $(this).data('enderecoempresa');
        $bairroEmpresa = $(this).data('bairroempresa');
        $cepEmpresa = $(this).data('cepempresa');
        $emailEmpresa = $(this).data('emailempresa');
        $cidadeEmpresa = $(this).data('cidadeempresa');
        $telefoneEmpresa = $(this).data('telefoneempresa');
        $nomeRepUm = $(this).data('nomerepum');
        $profissaoRepUm = $(this).data('profissaorepum');
        $rgRepUm = $(this).data('rgrepum');
        $telefoneRepUm = $(this).data('telefonerepum');
        $emailRepUm = $(this).data('emailrepum');
        $cpfRepUm = $(this).data('cpfrepum');
        $nomeRepDois = $(this).data('nomerepdois');
        $profissaoRepDois = $(this).data('profissaorepdois');
        $rgRepDois = $(this).data('rgrepdois');
        $telefoneRepDois = $(this).data('telefonerepdois');
        $emailRepDois = $(this).data('emailrepdois');
        $cpfRepDois = $(this).data('cpfrepdois');

        $formaPgto = $(this).data('formapgto');
        $fmDinheiro = " ";
        $fmCheque = " ";
        $fmCartao = " ";
        $fmTransferencia = " ";
        $fmBoleto = " ";
        $fmCortesia = " ";
        $fmHonorarios = " ";
        if ($formaPgto == "3") {
            $fmCartao = "X";
        }
        if ($formaPgto == "4") {
            $fmTransferencia = "X";
        }
        if ($formaPgto == "5") {
            $fmBoleto = "X";
        }
        if ($formaPgto == "6") {
            $fmCortesia = "X";
        }
        if ($formaPgto == "7") {
            $fmHonorarios = "X";
        }

        $valorHonorarios = 'R$ ' + parseFloat($(this).data('valorhonorarios'), 10).toFixed(2).replace(/\B(?=(\d{3})+(?!\d))/g, ".").replace('.', ',');
        $qtdeParcelas = $(this).data('qtdeparcelas');
        $dataVencimentoHonorarios = $(this).data('datavencimentohonorarios');
        $tabela_servicos_um = $(this).data('tabela_servicos_um');

        $valorManutencaoAnual = $(this).data('valor_manutencao_anual');
        $peticaoAplicavel = $(this).data('peticao_aplicavel');
        $peticaoNaoAplicavel = $(this).data('peticao_nao_aplicavel');
        $multaAplicavel = $(this).data('multa_aplicavel');
        $multaNaoAplicavel = $(this).data('multa_nao_aplicavel');

        $razao_social_org = $(this).data('razao_social_org');
        $cpf_cnpj_org = $(this).data('cpf_cnpj_org');
        $endereco_org = $(this).data('endereco_org');
        $cidade_uf_org = $(this).data('cidade_uf_org');
        $telefone_org = $(this).data('telefone_org');
        $email_org = $(this).data('email_org');
        $bairro_org = $(this).data('bairro_org');
        $cep_org = $(this).data('cep_org');
        $site_org = $(this).data('site_org');


        $.ajax({
            url: 'ajax',
            data: {
                generateContratoDois: $varValue,
                numero_cm: $numeroCm,
                numero_os: $numeroOs,
                nome_empresa_um: $nomeEmpresaUm,
                nome_empresa_dois: $nomeEmpresaDois,
                data_os: $dataOs,
                cpf_cnpj_empresa: $cpfCnpjEmpresa,
                endereco_empresa: $enderecoEmpresa,
                bairro_empresa: $bairroEmpresa,
                cep_empresa: $cepEmpresa,
                email_empresa: $emailEmpresa,
                cidade_empresa: $cidadeEmpresa,
                telefone_empresa: $telefoneEmpresa,
                nome_rep_um: $nomeRepUm,
                profissao_rep_um: $profissaoRepUm,
                rg_rep_um: $rgRepUm,
                telefone_rep_um: $telefoneRepUm,
                email_rep_um: $emailRepUm,
                cpf_rep_um: $cpfRepUm,
                nome_rep_dois: $nomeRepDois,
                profissao_rep_dois: $profissaoRepDois,
                rg_rep_dois: $rgRepDois,
                telefone_rep_dois: $telefoneRepDois,
                email_rep_dois: $emailRepDois,
                cpf_rep_dois: $cpfRepDois,
                fm_dinheiro: $fmDinheiro,
                fm_cheque: $fmCheque,
                fm_cartao: $fmCartao,
                fm_transferencia: $fmTransferencia,
                fm_boleto: $fmBoleto,
                fm_cortesia: $fmCortesia,
                fm_honorarios: $fmHonorarios,
                valor_honorarios: $valorHonorarios,
                qtde_parcelas: $qtdeParcelas,
                data_vencimento_honorarios: $dataVencimentoHonorarios,
                tabela_servicos_um: $tabela_servicos_um,
                valor_manutencao_anual: $valorManutencaoAnual,
                peticao_aplicavel: $peticaoAplicavel,
                peticao_nao_aplicavel: $peticaoNaoAplicavel,
                multa_aplicavel: $multaAplicavel,
                multa_nao_aplicavel: $multaNaoAplicavel,

                razao_social_org: $razao_social_org,
                cpf_cnpj_org: $cpf_cnpj_org,
                endereco_org: $endereco_org,
                cidade_uf_org: $cidade_uf_org,
                telefone_org: $telefone_org,
                email_org: $email_org,
                bairro_org: $bairro_org,
                cep_org: $cep_org,
                site_org: $site_org

            },
            success: function (dados) {
                $('#returnFile').html(dados);
            }
        });
    });
</script>

<%--<br>--%>
<%--<br>--%>
<%--<form class="form-horizontal" id="fazerUpload" method="post" action="sistema?page=upload&action=salvarArquivo&proc=${dadosProc.numPro}" enctype="multipart/form-data">--%>
<%--    <input type="text" name="tipoDoc" value="658">--%>
<%--    <input type="text" name="subTipoDoc" value="">--%>
<%--    <input type="file" name="arquivo" src="C:\\ARQUIVOS_APP_JAVA\\temp.pdf" value="C:\\ARQUIVOS_APP_JAVA\\temp.pdf">--%>
<%--    <button class="btn btn-success btn-sm" id="fazerUploadButton">Fazer upload</button>--%>
<%--</form>--%>
<%--<script type="text/javascript">--%>
<%--    var frm = $('#fazerUpload');--%>
<%--    frm.submit(function(ev) {--%>
<%--            $loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Carregando...</b>";--%>
<%--            $.ajax({--%>
<%--                enctype : 'multipart/form-data',--%>
<%--                type : frm.attr('method'),--%>
<%--                url : frm.attr('action'),--%>
<%--                data : new FormData(this),--%>
<%--                processData : false,--%>
<%--                contentType : false,--%>
<%--                beforeSend : function() {--%>
<%--                    $("#dadosUp").hide();--%>
<%--                    $("#mensagemUpload").fadeIn();--%>
<%--                    $("#viewReturn").html($loading);--%>
<%--                },--%>
<%--                success : function(data) {--%>
<%--                    $("#viewReturn").html(data);--%>
<%--                }--%>
<%--            });--%>
<%--            ev.preventDefault();--%>
<%--        });--%>
<%--    $(document).on('click', '#voltarUpload', function() {--%>
<%--        $("#mensagemUpload").hide();--%>
<%--        $("#dadosUp").fadeIn();--%>
<%--    });--%>
<%--</script>--%>