var permiteParcelas = false;
var tipoProposta;

permiteParcelas = true;

const functionsProposta = {
    marca: {
        atualizarLista: (callback = null) => {
            let codProposta = $('#codProposta').val();
            $.ajax({
                url: "sistema?page=proposta", type: 'POST', data: {
                    action: 'getPropostaServicos', codProposta: codProposta
                }, success: function (data) {
                    $('#bodyMarcasProposta').html(data);
                    if (callback != undefined) callback();
                }
            });
        }, migrar: () => {
            let formData = {
                codProposta: $('#codProposta').val(),
                numPro: $("#registro").val(),
                marcaID: $("#marcas_find").val(),
                action: 'migrarMarca'
            };
            $.ajax({
                type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true,
            }).done(function (data) {
                if (data.status == 'success') {
                    alert(data.message);
                    $("#marcas_find").val('');
                    functionsProposta.marca.atualizarLista();
                } else {
                    alert(data.message);
                }
            });
        }
    }, historico: {
        atualizarLista: (callback = null) => {
            let codProposta = $('#codProposta').val();
            $.ajax({
                url: "sistema?page=proposta", type: 'POST', data: {
                    action: 'getPropostaHistorico', codProposta: codProposta
                }, success: function (data) {
                    $('#bodyHistoricoProposta').html(data);
                    if (callback != null) callback();
                }
            });
        }
    }, taxa: {
        atualizarLista: (callback = null) => {
            let codProposta = $('#codProposta').val();
            $.ajax({
                url: "sistema?page=proposta", type: 'POST', data: {
                    action: 'getPropostaTaxas', codProposta: codProposta
                }, success: function (data) {
                    $('#bodyTaxasProposta').html(data);
                    let sum = 0;
                    $('#bodyTaxasProposta tr').each(function () {
                        let valor = $(this).find('td:nth-child(2)').text().replace('R$', '').replace(',', '.').trim();
                        if (!isNaN(valor) && valor.length !== 0) {
                            sum += parseFloat(valor);
                        }
                    });
                    $('#totalTaxasProposta').text('R$ ' + sum.toFixed(2));
                    if (callback != null) callback();
                }
            });
        }, delete: (taxaID) => {
            if (confirm('Deseja excluir a taxa?')) {
                let formData = {
                    codProposta: $('#codProposta').val(), taxaSeq: taxaID, action: 'deleteTaxa'
                };
                $.ajax({
                    type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true,
                }).done(function (data) {
                    if (data.status == 'success') {
                        alert(data.message);
                        functionsProposta.taxa.atualizarLista();
                    } else {
                        alert(data.message);
                    }
                });
            }
        }
    }, extra:
        {
            loadUsers: (value, callback = null) => {
                if (value == '') {
                    $('#cod_sub').html('<option value="">--</option>');
                    $('#tlmk').html('<option value="">--</option>');
                } else {
                    $.ajax({
                        url: 'ajax', type: 'POST', data: {
                            getUserList: 'getUserList', codorg: value
                        }, success: function (data) {
                            $('#cod_sub').html(data);
                            $('#tlmk').html(data);
                            if (callback != null) callback();
                        }
                    });
                }
            }, dateBrToUs:
                (date) => {
                    date = date.substring(6, 10) + '-' + date.substring(3, 5) + '-' + date.substring(0, 2);
                    date = new Date(date);
                    return date;
                }, isDateBr:
                (date) => {
                    if (date == '') return false;
                    if (date == undefined) return false;
                    date = date.substring(6, 10) + '-' + date.substring(3, 5) + '-' + date.substring(0, 2);
                    date = new Date(date);
                    return (date instanceof Date && !isNaN(date.valueOf()));
                }, setDadosPreCadastro:
                (codGrupo, codSubGrupo, codTlmk) => {
                    $('#cod_grupo').val(codGrupo);
                    functionsProposta.extra.loadUsers(codGrupo, function () {
                        $('#cod_sub').val(codSubGrupo);
                        $('#tlmk').val(codTlmk);
                    });
                }, sendFormProposta1:
                () => {
                    if (document.getElementById("cod_grupo").value == "") {
                        alert("Selecione a empresa");
                        return false;
                    }
                    if (document.getElementById("cod_sub").value == "") {
                        alert("Selecione o solicitante");
                        return false;
                    }
                    if (document.getElementById("tlmk").value == "") {
                        alert("Selecione o telemarketing");
                        return false;
                    }

                    if (document.getElementById("COD_TIPO").value == "") {
                        alert("Selecione o Tipo de Proposta");
                        return false;
                    }

                    if (document.getElementById("cnpj_cpf").value == "") {
                        alert("Cliente Invalido");
                        return false;
                    }

                    let formData = {
                        codGrupo: $("#cod_grupo").val(),
                        tlmk: $("#tlmk").val(),
                        solicitante: $("#cod_sub").val(),
                        codTipo: $("#COD_TIPO").val(),
                        queryString: $("#queryString").val(),
                        cpfCnpj: $("#cnpj_cpf").val(),
                        numPro: $("#registro").val(),
                        action: 'preCadastro'
                    };
                    $.ajax({
                        type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true,
                    }).done(function (data) {
                        if (data.status == 'error') alert(data.message); else {
                            alert(data.message);
                            window.location.replace("sistema?activeTab=ordemDeServico&" + formData.queryString);
                        }
                    });
                }, atualizarProposta:
                () => {
                    if (confirm('Deseja atualizar a proposta?')) {
                        let formData = {
                            codProposta: $('#codProposta').val(),
                            statusProposta: $('#statusProposta').val(),
                            obsProposta: CKEDITOR.instances.obsProposta.getData(),
                            action: 'atualizarProposta'
                        };
                        $.ajax({
                            type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true,
                        }).done(function (data) {
                            if (data.status == 'success') {
                                alert(data.message);
                            } else {
                                alert(data.message);
                            }
                        });
                    }
                }, atualizarHonorarios:
                () => {
                    if (confirm('Deseja atualizar os honorarios?')) {
                        let formData = {
                            codProposta: $('#codProposta').val(),
                            honorarios: $('#propostaHonorarios').val(),
                            action: 'atualizarHonorarios'
                        };
                        $.ajax({
                            type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true,
                        }).done(function (data) {
                            if (data.status == 'success') {
                                alert(data.message);
                            } else {
                                alert(data.message);
                            }
                        });
                    }
                }, montarTabelaParcelamento:
                (nome_div, parc, nvalor, parcelas = null) => {
                    if (!permiteParcelas) {
                        if (parc > 6) {
                            alert('Não é permitido negociação maior do que 6 vezes!');
                            return false;
                        }

                        var ValorAnalise = nvalor;
                        ValorAnalise = ValorAnalise.replace(".", "");
                        ValorAnalise = ValorAnalise.replace(",", ".");
                        ValorAnalise = parseFloat(ValorAnalise);

                        if (ValorAnalise < 2000) {
                            alert('Não é permitido valor abaixo de R$ 2000,00!');
                            return false;
                        }
                    }

                    var tags = "";
                    var num_parc = 0;
                    var col = "";
                    var div_for = "";
                    var numero_colunas = 6; // Número de colunas por vez
                    var numTotal_colunas = parc;
                    var Valor_Total = nvalor;
                    var Valor_Parcela = 0;

                    let valorTotalParcelas = 0.0;
                    Valor_Total = Valor_Total.replaceAll(".", "");
                    Valor_Total = Valor_Total.replaceAll(",", ".");
                    Valor_Total = parseFloat(Valor_Total);

                    Valor_Parcela = Valor_Total / numTotal_colunas;
                    Valor_Parcela = arredondar(Valor_Parcela, 2);
                    Valor_Parcela = Valor_Parcela.toString();

                    let parcelasValor = [];
                    let parcelasData = [];
                    let parcelasTipoPagamento = [];

                    if (parcelas != null) {
                        for (let i = 0; i < parcelas.length; i++) {
                            parcelasValor.push(parcelas[i].valor);
                            parcelasData.push(parcelas[i].data);
                            let tipoPagamento = parseInt(parcelas[i].tipoPagamento);
                            if (!isNaN(tipoPagamento)) {
                                parcelasTipoPagamento.push(tipoPagamento);
                            } else {
                                parcelasTipoPagamento.push(1); // Padrão para Boleto
                            }
                        }
                    }

                    div_for = Math.ceil(parc / numero_colunas);
                    let idparcela = 0;
                    let idparcela2 = 0;
                    let idparcela3 = 0;
                    for (var ii = 0; ii < div_for; ii++) {
                        if (document.getElementById) {
                            tags = tags + "<table border='0' cellpadding='2' cellspacing='0' class='table'>"
                            tags = tags + "<tr>"
                            tags = tags + "<td class=''><strong>Parcela:</strong></td>"
                            for (var i = 0; i < numTotal_colunas; i++) {
                                num_parc = ii * numero_colunas + i + 1;
                                if (num_parc <= parc) {
                                    tags = tags + "<td class=''><div align='center'>" + num_parc + "</div></td>"
                                } else {
                                    tags = tags + "<td></td>"; // Coluna vazia para completar a linha
                                }
                            }
                            tags = tags + "</tr>"

                            tags = tags + "<tr>"
                            tags = tags + "<td class=''><strong>Data:</strong></td>"
                            for (var i = 0; i < numTotal_colunas; i++) {
                                let valueDatat = '';
                                if (idparcela < parcelasData.length) {
                                    valueDatat = parcelasData[idparcela];
                                }
                                let tmpI = idparcela < 10 ? '0' + idparcela : idparcela;
                                tags = tags + "<td><div align='center' id='divDataProposta" + tmpI + "'><input value='" + valueDatat + "' name='data" + tmpI + "' type='text' class='form-control date' id='data" + tmpI + "' size='11' maxlength='10' onKeyPress='javascript: FormData(this, event)' onchange='updateDataNegociacao(\"" + tmpI + "\")'/></div></td>";
                                idparcela++;
                            }
                            tags = tags + "</tr>"

                            tags = tags + "<tr>"
                            tags = tags + "<td class='txt_normal'><strong>Valor:</strong></td>"
                            for (var i = 0; i < numTotal_colunas; i++) {
                                let Valor_Parcela_atual = Valor_Parcela;
                                if (idparcela2 < parcelasValor.length) {
                                    Valor_Parcela_atual = parcelasValor[idparcela2].toString();
                                }
                                let tmpI = idparcela2 < 10 ? '0' + idparcela2 : idparcela2;
                                tags = tags + "<td><div align='center' id='divValorProposta" + tmpI + "'><div class=\"input-group col-sm-12\"><input type=\"text\" data-mask=\"000.000.000.000.000,00\" id=\"valorParcelaProposta" + tmpI + "\" name=\"valorParcelaProposta\" class=\"form-control input-sm money\" value=\"" + (Valor_Parcela_atual.includes('.') ? Valor_Parcela_atual : Valor_Parcela_atual + '.00') + "\"></div></div></td>"
                                idparcela2++;
                                valorTotalParcelas += parseFloat(Valor_Parcela_atual);
                            }
                            tags = tags + "</tr>"

                            tags = tags + "<tr>"
                            tags = tags + "<td class=''><strong>Tipo de Pagamento:</strong></td>"
                            for (var i = 0; i < numTotal_colunas; i++) {
                                let tipoPagamento = 1; // Default para Boleto
                                if (idparcela3 < parcelasTipoPagamento.length) {
                                    tipoPagamento = parcelasTipoPagamento[idparcela3];
                                }
                                let tmpI = idparcela3 < 10 ? '0' + idparcela3 : idparcela3;
                                tags = tags + "<td><div align='center'><select name='tipoPagamento" + tmpI + "' id='tipoPagamento" + tmpI + "' class='form-control'><option value='1'" + (tipoPagamento === 1 ? ' selected' : '') + ">Boleto Bancario</option><option value='2'" + (tipoPagamento === 2 ? ' selected' : '') + ">PIX</option><option value='3'" + (tipoPagamento === 3 ? ' selected' : '') + ">Transferencia Bancaria</option><option value='4'" + (tipoPagamento === 4 ? ' selected' : '') + ">Cartão de Credito Link</option><option value='5'" + (tipoPagamento === 5 ? ' selected' : '') + ">Dinheiro</option><option value='6'" + (tipoPagamento === 6 ? ' selected' : '') + ">Debito</option><option value='7'" + (tipoPagamento === 7 ? ' selected' : '') + ">Cartao de Credito Maquininha</option></select></div></td>";
                                idparcela3++;
                            }
                            tags = tags + "</tr>"

                            tags = tags + "</table>"
                        }
                    }

                    // Exemplo de como você pode usar os valores selecionados
                    function obterTiposPagamento() {
                        let tiposPagamento = [];
                        for (let i = 0; i < parc; i++) {
                            let id = i < 10 ? '0' + i : i;
                            let tipo = parseInt(document.getElementById('tipoPagamento' + id).value);
                            tiposPagamento.push(tipo);
                        }
                        return tiposPagamento;
                    }

                    // Incluir 'tags' onde você deseja exibir a tabela no seu documento HTML
                    document.getElementById(nome_div).innerHTML = tags;
                }, migrarProposta:
                () => {
                    if (!functionsProposta.extra.checkCamposNegociacao()) {
                        return false;
                    } else {
                        if (confirm('Deseja migrar a proposta?')) {
                            let formData = {
                                codProposta: $('#codProposta').val(), action: 'migrarProposta'
                            };
                            $.ajax({
                                type: "POST",
                                url: "sistema?page=proposta",
                                data: formData,
                                dataType: "json",
                                encode: true,
                            }).done(function (data) {
                                if (data.status == 'success') {
                                    alert(data.message);
                                    window.location.reload();
                                } else {
                                    alert(data.message);
                                }
                            });
                        }
                    }
                }, cadastrarNegociacao:
                (update = false) => {
                    if (!functionsProposta.extra.checkCamposNegociacao()) {
                        return false;
                    } else {
                        if (confirm('Deseja cadastrar a negociacao?')) {
                            let valor = $('#valorProposta').val();
                            if (valor.includes('.') && valor.includes(',')) {
                                valor = valor.replaceAll(',', '');
                            } else if (!valor.includes('.') && valor.includes(',')) {
                                valor = valor.replaceAll(',', '.');
                            }
                            valor = parseFloat(valor);
                            if (isNaN(valor)) {
                                throw new Error('Informe um valor válido');
                            }
                            let formData = {
                                codProposta: $('#codProposta').val(),
                                valorProposta: valor,
                                numParcelas: $('#numParcelas').val(),
                                update: parcelasProposta != null,
                                action: 'cadastrarNegociacao'
                            };
                            for (let i = 0; i < $('#numParcelas').val(); i++) {
                                let idinput = (i < 10) ? '0' + i : i;
                                formData['data' + idinput] = $('#data' + idinput).val();
                                formData['valorParcelaProposta' + idinput] = $('#valorParcelaProposta' + idinput).val().replace(".", "").replace(",", ".");
                                formData['tipoPagamento' + idinput] = $('#tipoPagamento' + idinput).val();
                            }
                            console.log(formData);
                            $.ajax({
                                type: "POST",
                                url: "sistema?page=proposta",
                                data: formData,
                                dataType: "json",
                                encode: true,
                            }).done(function (data) {
                                if (data.status == 'success') {
                                    alert(data.message);
                                } else {
                                    alert(data.message);
                                }
                            });
                        }
                    }
                }, checkCamposNegociacao:
                () => {
                    let valor = $('#valorProposta').val();
                    let parc = $('#numParcelas').val();
                    let datas = [];
                    let valorTotalParcelas = 0;

                    try {
                        if (valor.includes('.') && valor.includes(',')) {
                            valor = valor.replaceAll(',', '');
                        } else if (!valor.includes('.') && valor.includes(',')) {
                            valor = valor.replaceAll(',', '.');
                        }
                        valor = parseFloat(valor);
                        if (isNaN(valor)) {
                            throw new Error('Informe um valor válido');
                        }
                    } catch (e) {
                        alert(e.message);
                        $('#valorProposta').focus();
                        return false;
                    }

                    try {
                        parc = parseInt(parc);
                        if (isNaN(parc)) {
                            throw new Error('Informe um número de parcelas válido');
                        }
                    } catch (e) {
                        alert(e.message);
                        $('#numParcelas').focus();
                        return false;
                    }

                    for (let i = 0; i < parc; i++) {
                        let idinput = (i < 10) ? '0' + i : i;
                        let idinputAnterior = ((i - 1) < 10) ? '0' + (i - 1) : (i - 1);
                        let inputData = $('#data' + idinput);
                        let inputValor = $('#valorParcelaProposta' + idinput);
                        let divData = $('#divDataProposta' + idinput);
                        let divValor = $('#divValorProposta' + idinput);
                        let tipoPagamento = $('#tipoPagamento' + idinput).val();
                        if (inputData.val() === '') {
                            alert('Informe a data da parcela ' + (i + 1));
                            divData.addClass('has-error');
                            inputData.focus();
                            return false;
                        } else if (datas.includes(inputData.val())) {
                            alert('A data da parcela ' + (i + 1) + ' já foi informada');
                            divData.addClass('has-error');
                            inputData.focus();
                            return false;
                        } else if (tipoPagamento !== '3' && functionsProposta.extra.dateBrToUs(inputData.val()) <= Date.now()) {
                            alert('A data da parcela ' + (i + 1) + ' deve ser maior que a data atual');
                            divData.addClass('has-error');
                            inputData.focus();
                            return false;
                        } else if ((i > 0 && tipoPagamento !== '3') && isDate2Greater(inputData.val(), $('#data' + idinputAnterior).val())) {
                            alert('A data da parcela ' + (i + 1) + ' deve ser maior que a data da parcela ' + i);
                            divData.addClass('has-error');
                            inputData.focus();
                            return false;
                        } else {
                            divData.removeClass('has-error');
                            datas.push(inputData.val());
                        }

                        if (inputValor.val() === '' || inputValor.val() === '0,00' || inputValor.val() === '0') {
                            alert('Informe o valor da parcela ' + (i + 1));
                            divValor.addClass('has-error');
                            inputValor.focus();
                            return false;
                        } else {
                            try {
                                let valorParcela = parseFloat(inputValor.val().replaceAll('.', '').replaceAll(',', '.'));
                                if (isNaN(valorParcela)) {
                                    throw new Error('Informe um valor válido para a parcela ' + (i + 1));
                                }
                                valorTotalParcelas += valorParcela;
                                divValor.removeClass('has-error');
                            } catch (e) {
                                alert(e.message);
                                divValor.addClass('has-error');
                                inputValor.focus();
                                return false;
                            }
                        }
                    }

                    if (arredondar(valorTotalParcelas, 2) !== valor) {
                        alert('O valor total das parcelas não está igual ao valor da proposta');
                        console.log(arredondar(valorTotalParcelas, 2), valor);
                        return false;
                    }

                    return true;
                }, liberarAlteracaoHonorario:
                () => {
                    $('#propostaHonorarios').prop('readonly', false);
                    $('#valorProposta').prop('readonly', false);
                    $('#numParcelas').prop('readonly', false);
                    var nodes = document.getElementById('bodyParcelamento').getElementsByTagName("input");
                    for (var i = 0; i < nodes.length; i++) {
                        nodes[i].readOnly = false;
                    }
                    document.getElementById('btnNegociacaoProposta').value = "Salvar Alterações";
                    $('#btnNegociacaoProposta').show();
                    $('#btnAtualizarHonorarios').show();
                }
        }
};
const modalProposta = {
    historico: {
        incluir: {
            modal: $('#modalIncluirHistorico'), inputs: {
                contato: $('#propostaContatoHistorico'), historico: $('#propostaHistoricoHistorico')
            }, cleanInputs: () => {
                modalProposta.historico.incluir.inputs.contato.val('');
                modalProposta.historico.incluir.inputs.historico.val('');
            }, save: () => {
                if (modalProposta.historico.incluir.inputs.contato.val() == '') {
                    alert('Informe o contato');
                    return false;
                }
                if (modalProposta.historico.incluir.inputs.historico.val() == '') {
                    alert('Informe o histórico');
                    return false;
                }

                let formData = {
                    codProposta: $('#codProposta').val(),
                    codSub: $('#usuPropostaHist').val(),
                    contato: modalProposta.historico.incluir.inputs.contato.val(),
                    historico: modalProposta.historico.incluir.inputs.historico.val(),
                    action: 'saveHistorico'
                };
                $.ajax({
                    type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true,
                }).done(function (data) {
                    if (data.status == 'success') {
                        alert(data.message);
                        functionsProposta.historico.atualizarLista();
                        modalProposta.historico.incluir.modal.modal('hide');
                    } else {
                        alert(data.message);
                    }
                });
            }
        }
    }, taxa: {
        getValor: () => {
            let formData = {
                codProposta: $('#codProposta').val(),
                taxa: modalProposta.taxa.incluir.inputs.taxa.val(),
                tipoTaxa: modalProposta.taxa.incluir.inputs.tipoTaxa.val(),
                action: 'getValorTaxa'
            };
            $.ajax({
                type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true,
            }).done(function (data) {
                if (data.status == 'error') {
                    return false;
                }
                $('#valorTaxaProposta').val(data.valor);
            });
        },
        incluir: {
            modal: $('#modalIncluirTaxa'), inputs: {
                taxa: $('#taxaProposta'), tipoTaxa: $('#tipoTaxaProposta')
            }, save: () => {
                if (confirm('Deseja incluir a taxa?')) {
                    if (modalProposta.taxa.incluir.inputs.taxa.val() == '') {
                        alert('Informe a taxa');
                        return false;
                    }
                    if (modalProposta.taxa.incluir.inputs.tipoTaxa.val() == '') {
                        alert('Informe o tipo da taxa');
                        return false;
                    }
                    let formData = {
                        codProposta: $('#codProposta').val(),
                        taxa: modalProposta.taxa.incluir.inputs.taxa.val(),
                        tipoTaxa: modalProposta.taxa.incluir.inputs.tipoTaxa.val(),
                        action: 'saveTaxa'
                    };
                    $.ajax({
                        type: "POST",
                        url: "sistema?page=proposta",
                        data: formData,
                        dataType: "json",
                        encode: true,
                    }).done(function (data) {
                        if (data.status == 'success') {
                            alert(data.message);
                            functionsProposta.taxa.atualizarLista();
                            modalProposta.taxa.incluir.modal.modal('hide');
                        } else {
                            alert(data.message);
                        }
                    });
                }
            }, cleanInputs: () => {
                modalProposta.taxa.incluir.inputs.taxa.val('');
                modalProposta.taxa.incluir.inputs.tipoTaxa.val('');
            }
        }
    }, marca: {
        alterar: {
            loadModalInfo: (marcaID) => {
                let formData = {
                    codProposta: $('#codProposta').val(), marcaSeq: marcaID, action: 'getMarca'
                };
                $.ajax({
                    type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true,
                }).done(function (data) {
                    if (data.status == 'success') {
                        functionsOs.form.loadNCLDesc(data.marca.classeInt > 9 ? data.marca.classeInt : '0' + data.marca.classeInt, 'modalDescNCLProposta', () => {
                            modalProposta.marca.alterar.inputs.marca.val(data.marca.marca);
                            modalProposta.marca.alterar.inputs.classeInt.val(data.marca.classeInt > 9 ? data.marca.classeInt : '0' + data.marca.classeInt);
                            modalProposta.marca.alterar.inputs.valor.val(data.marca.valor.toFixed(2));
                            modalProposta.marca.alterar.inputs.idioma.val(data.marca.idioma);
                            modalProposta.marca.alterar.inputs.traducao.val(data.marca.traducao);
                            modalProposta.marca.alterar.inputs.marcaId.val(data.marca.marcaSeq);
                            modalProposta.marca.alterar.inputs.areaInt.val(data.marca.descClasse);
                            modalProposta.marca.alterar.inputs.subClasse.val(data.marca.subClasse);
                            modalProposta.marca.alterar.inputs.ncl.val(data.marca.ncl);
                            modalProposta.marca.alterar.modal.modal('show');
                        });
                    } else {
                        alert(data.message);
                    }
                });
            }, modal: $('#modalAltMarcaProposta'), inputs: {
                marcaId: $('#modalMarcaSeqProposta'),
                marca: $('#modalMarcaProposta'),
                ncl: $('#modalAltNclProposta'),
                classeInt: $('#modalClasse_intProposta'),
                subClasse: $('#AltSubClasseProposta'),
                descNCL: $('#modalDescNCLProposta'),
                areaInt: $('#modalArea_intProposta'),
                valor: $('#modalValorProposta'),
                idioma: $('#modalIdiomaProposta'),
                traducao: $('#modalTraducaoProposta'),
            }, save: () => {
                if (!confirm('Deseja realmente alterar a marca?')) {
                    return false;
                }
                if (modalProposta.marca.alterar.inputs.marca.val() == '') {
                    alert('Informe a marca');
                    return false;
                }
                if (modalProposta.marca.alterar.inputs.classeInt.val() == '') {
                    alert('Informe a classe');
                    return false;
                }
                if (modalProposta.marca.alterar.inputs.ncl.val() == '') {
                    alert('Informe a Classificação');
                    return false;
                }
                if (modalProposta.marca.alterar.inputs.areaInt.val() == '') {
                    alert('Informe a Área de interesse');
                    return false;
                }
                if (modalProposta.marca.alterar.inputs.idioma.val() != '' && modalProposta.marca.alterar.inputs.traducao.val() == '') {
                    alert('Informe a tradução');
                    return false;
                }
                if (modalProposta.marca.alterar.inputs.traducao.val() != '' && modalProposta.marca.alterar.inputs.idioma.val() == '') {
                    alert('Informe o idioma');
                    return false;
                }
                let formData = {
                    codProposta: $('#codProposta').val(),
                    marcaID: modalProposta.marca.alterar.inputs.marcaId.val(),
                    marca: modalProposta.marca.alterar.inputs.marca.val(),
                    classeInt: modalProposta.marca.alterar.inputs.classeInt.val(),
                    ncl: modalProposta.marca.alterar.inputs.ncl.val(),
                    areaInt: modalProposta.marca.alterar.inputs.areaInt.val(),
                    subClasse: modalProposta.marca.alterar.inputs.subClasse.val(),
                    idioma: modalProposta.marca.alterar.inputs.idioma.val(),
                    traducao: modalProposta.marca.alterar.inputs.traducao.val(),
                    valor: modalProposta.marca.alterar.inputs.valor.val().replace(".", "").replace(",", "."),
                    action: 'updateMarca'
                }
                $.ajax({
                    type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true
                }).done((data) => {
                    if (data.status == 'success') {
                        alert(data.message);
                        functionsProposta.marca.atualizarLista();
                        modalProposta.marca.alterar.modal.modal('hide');
                    } else {
                        alert(data.message);
                    }
                });
            }, delete: () => {
                if (!confirm('Deseja realmente excluir esta marca?')) {
                    return false;
                }
                let formData = {
                    codProposta: $('#codProposta').val(),
                    marcaID: modalProposta.marca.alterar.inputs.marcaId.val(),
                    action: 'deleteMarca'
                };
                $.ajax({
                    type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true
                }).done((data) => {
                    if (data.status == 'success') {
                        alert(data.message);
                        functionsProposta.marca.atualizarLista();
                        modalProposta.marca.alterar.modal.modal('hide');
                    } else {
                        alert(data.message);
                    }
                });
            }, cleanInputs: () => {
                modalProposta.marca.alterar.inputs.marca.val('');
                modalProposta.marca.alterar.inputs.ncl.val('NCL(11)');
                modalProposta.marca.alterar.inputs.classeInt.val('');
                modalProposta.marca.alterar.inputs.subClasse.val('');
                modalProposta.marca.alterar.inputs.descNCL.html('');
                modalProposta.marca.alterar.inputs.areaInt.val('');
                modalProposta.marca.alterar.inputs.valor.val('');
                modalProposta.marca.alterar.inputs.idioma.val('');
                modalProposta.marca.alterar.inputs.traducao.val('');
            }
        }, incluir: {
            modal: $('#modalIncluirServico'), inputs: {
                marca: $('#incluirMarcaProposta'),
                ncl: $('#nclProposta'),
                classeInt: $('#classeIntProposta'),
                subClasse: $('#incSubClasseProposta'),
                descNCL: $('#DescNCLProposta'),
                areaInt: $('#areaIntProposta'),
                valor: $('#valorMarcaProposta'),
                idioma: $('#idiomaMarcaProposta'),
                traducao: $('#traducaoMarcaProposta')
            }, inputDivs: {
                marca: $('#inputmarcaProposta')
            }, cleanInputs: () => {
                modalProposta.marca.incluir.inputs.marca.val('');
                modalProposta.marca.incluir.inputs.ncl.val('NCL(11)');
                modalProposta.marca.incluir.inputs.classeInt.val('');
                modalProposta.marca.incluir.inputs.subClasse.val('');
                modalProposta.marca.incluir.inputs.descNCL.html('');
                modalProposta.marca.incluir.inputs.areaInt.val('');
                modalProposta.marca.incluir.inputs.valor.val('');
                modalProposta.marca.incluir.inputs.idioma.val('');
                modalProposta.marca.incluir.inputs.traducao.val('');
                modalProposta.marca.incluir.inputDivs.marca
                    .removeClass('has-error')
                    .removeClass('has-success');
            }, save: () => {
                if (!confirm('Deseja realmente incluir a marca?')) {
                    return false;
                }
                if (modalProposta.marca.incluir.inputs.marca.val() == '') {
                    alert('Informe a marca');
                    return false;
                }
                if (modalProposta.marca.incluir.inputs.classeInt.val() == '') {
                    alert('Informe a classe');
                    return false;
                }
                if (modalProposta.marca.incluir.inputs.ncl.val() == '') {
                    alert('Informe a Classificação');
                    return false;
                }
                if (modalProposta.marca.incluir.inputs.areaInt.val() == '') {
                    alert('Informe a Área de interesse');
                    return false;
                }
                if (modalProposta.marca.incluir.inputs.idioma.val() != '' && modalProposta.marca.incluir.inputs.traducao.val() == '') {
                    alert('Informe a tradução');
                    return false;
                }
                if (modalProposta.marca.incluir.inputs.traducao.val() != '' && modalProposta.marca.incluir.inputs.idioma.val() == '') {
                    alert('Informe o idioma');
                    return false;
                }
                let formData = {
                    codProposta: $('#codProposta').val(),
                    marca: modalProposta.marca.incluir.inputs.marca.val(),
                    classeInt: modalProposta.marca.incluir.inputs.classeInt.val(),
                    ncl: modalProposta.marca.incluir.inputs.ncl.val(),
                    areaInt: modalProposta.marca.incluir.inputs.areaInt.val(),
                    subClasse: modalProposta.marca.incluir.inputs.subClasse.val(),
                    idioma: modalProposta.marca.incluir.inputs.idioma.val(),
                    traducao: modalProposta.marca.incluir.inputs.traducao.val(),
                    valor: modalProposta.marca.incluir.inputs.valor.val().replaceAll(".", "").replaceAll(",", "."),
                    action: 'insertMarca'
                }
                $.ajax({
                    type: "POST", url: "sistema?page=proposta", data: formData, dataType: "json", encode: true
                }).done((data) => {
                    if (data.status == 'success') {
                        alert(data.message);
                        functionsProposta.marca.atualizarLista();
                        modalProposta.marca.incluir.modal.modal('hide');
                    } else {
                        alert(data.message);
                    }
                });
            }
        }
    }
};
functionsProposta.marca.atualizarLista(() => {
    functionsProposta.historico.atualizarLista(() => {
        functionsProposta.taxa.atualizarLista(() => {

        });
    });
});

modalProposta.historico.incluir.modal.on('hidden.bs.modal', function () {
    modalProposta.historico.incluir.cleanInputs();
});
modalProposta.taxa.incluir.modal.on('hidden.bs.modal', function () {
    modalProposta.taxa.incluir.cleanInputs();
});
modalProposta.marca.incluir.modal.on('hidden.bs.modal', function () {
    modalProposta.marca.incluir.cleanInputs();
});
modalProposta.marca.alterar.modal.on('hidden.bs.modal', function () {
    modalProposta.marca.alterar.cleanInputs();
});
carregarParcelas();

function carregarParcelas() {
    try {
        let valorTotal = parseFloat($('#valorProposta').val().toString().trim().replaceAll(".", "").replaceAll(",", "."));
        let numParcelas = parseInt($('#numParcelas').val().toString().trim());
        if (valorTotal == 0 || numParcelas == 0) {
            return false;
        }
        if (parcelasProposta.length == 0) {
            return false;
        }
        functionsProposta.extra.montarTabelaParcelamento('bodyParcelamento', $('#numParcelas').val(), $('#valorProposta').val(), parcelasProposta);
        return true;
    } catch (error) {
        console.error(error);
        return false;
    }
}

function arredondar(valor, casas) {
    var novo = Math.round(valor * Math.pow(10, casas)) / Math.pow(10, casas);
    return novo;
}

function updateDataNegociacao(id) {
    let dataVencimentoInicial = $('#data00').val();
    if (id == "00") {
        for (let i = 1; i < parseInt($('#numParcelas').val()); i++) {
            let newdate = functionsProposta.extra.dateBrToUs(dataVencimentoInicial);
            newdate.setMonth(newdate.getMonth() + i);
            newdate.setDate(newdate.getDate() + 1);
            console.log('============================================')
            console.log(newdate.toLocaleDateString('pt-BR'));
            console.log('#data' + (i < 10 ? '0' + i : i + ''));
            console.log('============================================')
            $('#data' + (i < 10 ? '0' + i : i + '')).val(newdate.toLocaleDateString('pt-BR'));
        }
    }
}

function montaTabela1(nome_div, parc) {
    var tags = "";
    var num_parc = 0;
    var col = "";
    var div_for = "";
    var numero_colunas = 6;	// Número de colunas por vez
    var numTotal_colunas = parc;


    if (numTotal_colunas < numero_colunas) {
        var col2 = numTotal_colunas;
    } else {
        var col2 = numero_colunas;
    }

    div_for = Math.ceil(parc / numero_colunas);

    for (var ii = 0; ii < div_for; ii++) {
        if (ii == 0) {
            var num_vezes = 1
        } else {
            var num_vezes = ii + 1;
        }
        if (document.getElementById) {
            tags = tags + "<table border='0' cellpadding='2' cellspacing='0' class='txt_normal'>"
            //As linhas dos números das parcelas
            tags = tags + "<tr>"
            tags = tags + "<td class='txt_normal'><strong>Parcela:</strong></td>"
            for (var i = 0; i < col2; i++) {
                num_parc = num_parc + 1;
                tags = tags + "<td class='txt_normal'><div align='center'>" + num_parc + "</div></td>"
            }
            tags = tags + "</tr>"
            //A coluna com 'Data'
            tags = tags + "<tr>"
            tags = tags + "<td class='txt_normal'><strong>Data:</strong></td>"
            for (var i = 0; i < col2; i++) {
                tags = tags + "<td><div align='center'><input name='data" + ii + i + "' type='text' class='form' id='data" + ii + i + "' size='11' maxlength='10' onKeyPress='javascript: FormData(this, event)'/></div></td>";
            }
            tags = tags + "</tr>"
            //As colunas com os valores
            tags = tags + "<tr>"
            tags = tags + "<td class='txt_normal'><strong>Valor:</strong></td>"
            for (var i = 0; i < col2; i++) {
                tags = tags + "<td><div align='center'><input name='valor" + ii + i + "' type='text' class='form' id='valor" + ii + i + "' size='11' maxlength='10'  onKeyPress='javascript: return(FormValor(this, event));'/></div></td>"
            }
            tags = tags + "</tr></table>"
            col2 = numTotal_colunas - (numero_colunas * num_vezes)
            if (col2 > numero_colunas) {
                col2 = numero_colunas;
            }
        }
    }
    document.getElementById(nome_div).innerHTML = tags;
}

function Ativa(tipo) {
    if (tipo == 'desativar') {
        document.getElementById('Enviar').disabled = true;
        document.getElementById('Enviar').value = "Enviando dados...";
    } else {
        document.getElementById('Enviar').disabled = false;
        document.getElementById('Enviar').value = "Fechar Proposta";
    }
}

function PreencheCampo(campo, valor) {
    document.getElementById(campo).value = valor;
}

function Envia() {
    Ativa('desativar');
    MM_validateForm('negociacao', '', 'R', 'parcelas', '', 'RisNum');
    if (!document.MM_returnValue) {
        Ativa('ativar');
        return false;
    } else {
        return true;
    }
}

function MM_openBrWindow(theURL, winName, features) { //v2.0
    window.open(theURL, winName, features);
}

function isDate2Greater(data1, data2) {
    // Função para converter string dd/MM/yyyy em timestamp
    function convertToTimestamp(dateStr) {
        const [day, month, year] = dateStr.split('/').map(Number);
        console.log(year, month - 1, day);
        return new Date(year, month - 1, day).getTime();
    }

    // Converte as strings de data em timestamps
    const timestamp1 = convertToTimestamp(data1);
    const timestamp2 = convertToTimestamp(data2);

    // Compara os timestamps
    return timestamp2 > timestamp1;
}

//-->