let nomeMarca = "";
let marcaID = 0;
let numParecer = 0;

const functionsParecer = {
    parecer: {
        liberar: () => {
            $.ajax({
                url: "parecer", type: 'POST', data: {
                    action: 'liberarParecer', numParecer: numParecer
                }, success: function (data) {
                    data = JSON.parse(data);					
                    if (data.status == "OK") {
                        alert("Parecer liberado com sucesso!");
                        functionsParecer.marca.atualizarLista(numPro, function () {
                            functionsParecer.parecer.modal.alterar.modal('hide');
                        });
						
						window.setTimeout(function() {
							window.location.reload();
						}, 1000);
                    }
                }
            });
        },
        retornar: () => {
            if (confirm("Deseja retornar o parecer?")) {
                $('#form-retornarPesq').submit();
            }
        },
        gerarPdf: (marcaID, numPro, numParecer) => {
            $("#parecerPDF").attr('src', `sistema?page=parecer&numPro=${numPro}&marcaID=${marcaID}&numParecer=${numParecer}&action=gerarPDFParecer`);
            // $('#parecerPDFModal').modal();
        },
        openModalSendEmail: (numProv, parecer) => {
            $.ajax({
                url : 'email',
                data : {
                    emailParecer: true,
                    parecer : parecer,
                    numPro : numProv
                },
                success : function(dados) {
                    $('#conteudoMailParecer').html(dados);
                    CKEDITOR.replace('textoEmailParecer');
                    $('#sendMainParecer').modal();
                }
            });
        },
        openModal: {
            alterar: (numProv, marca, nome, ncl) => {
                console.log("alterarParecer")
                nomeMarca = nome;
                marcaID = marca;
                numPro = numProv;
                functionsParecer.parecer.modalInputs.artigo.val("");
                functionsParecer.parecer.modalInputs.texto.val("");
                functionsParecer.parecer.modalInputs.numParecerImport.val("");
                functionsParecer.parecer.modalInputs.marcasParecerImport.html("");
                functionsParecer.parecer.modalInputs.textoPreview.html("");
                functionsParecer.parecer.modalInputs.tituloModal.html(nome + " (" + ncl + ")");
                functionsParecer.parecer.modalBtns.addParecer.attr('onclick', 'functionsParecer.texto.insert(' + numProv + ');');
                functionsParecer.parecer.openModal.updateInfo(() => {
                    functionsParecer.parecer.modal.alterar.modal();
                });
            },
            mostrar: (numProv, marca, nome, ncl) => {
                nomeMarca = nome;
                marcaID = marca;
                numPro = numProv;
                functionsParecer.parecer.modalInputs.tituloModal.html(nome + " - " + ncl);
                functionsParecer.parecer.openModal.updateInfo(() => {
                    functionsParecer.parecer.modal.mostrar.modal();
                });
            },
            updateInfo: (callback) => {
                $.ajax({
                    url: "parecer", type: 'POST', data: {
                        action: 'getDadosModalParecer', numPro: numPro, marcaID: marcaID
                    }, success: function (data) {
                        data = JSON.parse(data);
                        console.log(data)
                        numParecer = data.parecerId;
                        functionsParecer.parecer.modalInputs.listaTextos.html("");
                        for (let i = 0; i < data.listaTxt.length; i++) {
                            let elemento = data.listaTxt[i];
                            if (noSetorPesquisa) {
                                functionsParecer.parecer.modalInputs.listaTextos.append("<tr>\n" + "                                <td>" + elemento.txt + "</td>\n" + "                                <td>\n" + "                                    <button onClick=\"functionsParecer.texto.delete(" + numParecer + "," + elemento.seqTexto + ");\" type=\"button\" class=\"btn btn-default btn-sm\">\n" + "                                        <span class=\"glyphicon glyphicon-remove\"></span> Remover\n" + "                                    </button>\n" + "                                </td>\n" + "                            </tr>");
                            } else {
                                functionsParecer.parecer.modalInputs.listaTextos.append("<tr>\n" + "                                <td>" + elemento.txt + "</td>\n" + "                                <td></td>\n" + "                            </tr>");
                            }
                        }
                        functionsParecer.parecer.modalInputs.listaProcessos.html("");
                        for (let i = 0; i < data.listaProcesso.length; i++) {
                            let elemento = data.listaProcesso[i];
                            functionsParecer.parecer.modalInputs.listaProcessos.append("<tr ondblclick=\"functionsParecer.processo.update('" + elemento.numProcesso + "')\">\n" + "                                <td>" + elemento.numProcesso + "</td>" + "                                <td>" + elemento.marca + "</td>" + "                                <td>" + elemento.classe + "</td>" + "                                <td>" + elemento.situacao + "</td>" + "                                <td>" + elemento.titular + "</td>" + "                            </tr>")
                        }
                        if (callback && typeof callback === "function") {
                            callback();
                        }
                    }
                });
            }
        },
        modal: {
            alterar: $('#parecerAltModal'), mostrar: $('#parecerViewModal'),
        },
        modalBtns: {
            addParecer: $('#btnAddParecerTxt'),
        },
        modalInputs: {
            marcasParecerImport: $('#marcasParecerImport'),
            numParecerImport: $('#numParecerImport'),
            listaProcessos: $('#listProcParecer'),
            listaTextos: $('#txtParecerList'),
            textoPreview: $('#modalParecerTxtPreview'),
            artigo: $("#artigo"),
            texto: $("#seq_texto"),
            tituloModal: $('#titleModalParecer'),
        },
        getMarcasImport: () => {
            functionsParecer.parecer.modalInputs.marcasParecerImport.html("");
            $.ajax({
                url: "sistema?page=parecer", type: 'POST', data: {
                    action: 'getMarcaListParecerJson',
                    numero: functionsParecer.parecer.modalInputs.numParecerImport.val()
                }, success: function (data) {
                    data = JSON.parse(data);
                    if (data.status == "ok") {
                        for (let i = 0; i < data.marcas.length; i++) {
                            let elemento = data.marcas[i];
                            functionsParecer.parecer.modalInputs.marcasParecerImport.append("<option value='" + elemento.seqMarca + "'>NCL(" +  elemento.classeInt + ") - " + elemento.marca + "</option>")
                        }
                    } else {
                        alert("Error: " + data.msg);
                        functionsParecer.parecer.modalInputs.numParecerImport.val('');
                    }
                }, error: function (data) {
                    alert("Erro ao se comunicar com o servidor");
                }
            });
        },
        importarMarcaInfor() {
            if (confirm("Deseja importar as informacoes da marca?")) {
                $.ajax({
                    url: "sistema?page=parecer", type: 'POST', data: {
                        action: 'importarMarcaParecer',
                        numProImport: functionsParecer.parecer.modalInputs.numParecerImport.val(),
                        seqMarcaImport: functionsParecer.parecer.modalInputs.marcasParecerImport.val(),
                        seqMarcaAtual: marcaID,
                        numProAtual: numPro
                    }, success: function (data) {
                        data = JSON.parse(data);
                        if (data.status == "ok") {
                            alert("Informacoes importadas com sucesso");
                            functionsParecer.parecer.openModal.updateInfo();
                        } else {
                            alert("Error: " + data.msg);
                        }
                    }, error: function (data) {
                        alert("Erro ao se comunicar com o servidor");
                    }
                });
            }
        },
        importarMarcaInforTudo() {
            if (confirm("Deseja importar todas as informacoes da marca?")) {
                $.ajax({
                    url: "sistema?page=parecer", type: 'POST', data: {
                        action: 'importarMarcaParecerTudo',
                        numProImport: functionsParecer.parecer.modalInputs.numParecerImport.val(),
                        seqMarcaAtual: marcaID,
                        numProAtual: numPro
                    }, success: function (data) {
                        data = JSON.parse(data);
                        if (data.status == "ok") {
                            alert("Informacoes importadas com sucesso");
                            functionsParecer.parecer.openModal.updateInfo();
                        } else {
                            alert("Error: " + data.msg);
                        }
                    }, error: function (data) {
                        alert("Erro ao se comunicar com o servidor");
                    }
                });
            }
        }
    },
    texto: {
        insert: (numProv = numPro) => {
            let artigo = $("#artigo").val();
            let seqtext = $("#seq_texto").val();
            $.ajax({
                url: "sistema?page=parecer", type: 'POST', data: {
                    action: 'incluirTxtParecer',
                    seqtext: seqtext,
                    artigo: artigo,
                    numPro: numProv,
                    marcaID: marcaID,
                    CNPJ: $('#parecerCNPJ').val()
                }, success: function (data) {
                    data = JSON.parse(data);
                    if (data.status == "ok") {
                        functionsParecer.parecer.openModal.updateInfo(() => {
                            $("#artigo").val("");
                            $("#seq_texto").val("");
                            $('#modalParecerTxtPreview').html("");
                        });
                    } else {
                        alert("Erro ao adicionar o texto");
                    }
                }
            });
        },
        delete: (numParecer, seqTxt) => {
            if (confirm("Deseja remover o texto?")) {
                $.ajax({
                    url: "parecer", type: 'POST', data: {
                        action: 'delTxtListParecer', numParecer: numParecer, seqTxt: seqTxt
                    }, success: function (data) {
                        data = JSON.parse(data);
                        if (data.status == "ok") {
                            functionsParecer.parecer.openModal.updateInfo(() => {

                            });
                        } else {
                            alert("Erro ao remover o texto");
                        }
                    }
                });
            }
        },
        preparar: (seqtext, artigo, callback) => {
            let texto = "";
            $.ajax({
                url: "parecer", type: 'POST', data: {
                    action: 'getTextParecer', seqtext: seqtext
                }, success: function (data) {
                    texto = data;
                    texto = texto.replaceAll("[MARCA]", nomeMarca);
                    texto = texto.replaceAll("[ARTIGO]", artigo);
                    if (callback instanceof Function) callback(texto);
                }
            });
        },
        preview: (seqtext, artigo) => {
            functionsParecer.texto.preparar(seqtext, artigo, texto => {
                functionsParecer.parecer.modalInputs.textoPreview.html(texto);
            });
        },
        atualizarLista: (numProv = numPro, cb) => {
            $.ajax({
                url: "parecer", type: 'POST', data: {
                    action: 'getTxtListParecer', numPro: numProv, marcaID: marcaID
                }, success: function (data) {
                    try {
                        data = JSON.parse(data);
                        if (data.status == "ok") {
                            functionsParecer.parecer.modalInputs.listaTextos.html("");
                            numParecer = data.parecerId;
                            functionsParecer.processo.atualizarLista(function () {
                                for (let i = 0; i < data.txtList.length; i++) {
                                    let elemento = data.txtList[i];
                                    functionsParecer.texto.preparar(elemento.seqTexto, elemento.artigo, texto => {
                                        if (noSetorPesquisa) {
                                            functionsParecer.parecer.modalInputs.listaTextos.append("<tr>\n" + "                                <td>" + texto + "</td>\n" + "                                <td>\n" + "                                    <button onClick=\"functionsParecer.texto.delete(" + numParecer + "," + elemento.seqTexto + ");\" type=\"button\" class=\"btn btn-default btn-sm\">\n" + "                                        <span class=\"glyphicon glyphicon-remove\"></span> Remover\n" + "                                    </button>\n" + "                                </td>\n" + "                            </tr>");
                                        } else {
                                            functionsParecer.parecer.modalInputs.listaTextos.append("<tr>\n" + "                                <td>" + texto + "</td>\n" + "                                <td></td>\n" + "                            </tr>");
                                        }
                                    });
                                }
                                if (cb && typeof cb === "function") {
                                    cb();
                                }
                            });
                        } else {
                            alert("Erro ao atualizar a lista de textos");
                        }
                    } catch (e) {
                        alert("Erro ao carregar lista de textos");
                        console.log(e);
                    }
                }
            });
        }
    },
    processo: {
        modal: {
            alterar: $("#modalAltProcessoParecer"),
        },
        modalInputs: {
            processo: $('#txtProcParacerProcesso'),
            classe: $('#txtProcParacerClasse'),
            marca: $('#txtProcParacerMarca'),
            titular: $('#txtProcParacerTitular'),
            situacao: $('#txtProcParacerSituacao'),
        },
        modalBtns: {
            save: $('#btnSaveProcParecer'), delete: $('#btnDelProcParecer'),
        },
        cleanModal: () => {
            functionsParecer.processo.modalBtns.delete.hide();
            $('#numParecer').val("");
            $('#txtProcParacerClasse').val("");
            functionsParecer.processo.modalInputs.marca.val("");
            functionsParecer.processo.modalInputs.processo.val("");
            functionsParecer.processo.modalInputs.processo.prop('readonly', false);
            functionsParecer.processo.modalInputs.situacao.val("");
            functionsParecer.processo.modalInputs.titular.val("");
        },
        save: () => {
            let processo = $('#txtProcParacerProcesso').val();
            let classe = $('#txtProcParacerClasse').val();
            let marca = $('#txtProcParacerMarca').val();
            let titular = $('#txtProcParacerTitular').val();
            let situacao = $('#txtProcParacerSituacao').val();
            let parans = {
                processo: processo,
                classe: classe,
                marca: marca,
                titular: titular,
                situacao: situacao,
                numParecer: numParecer
            };
            if ($('#typeAction').val() == "insert") {
                parans.action = 'addProcParecer';
            } else {
                parans.action = 'updateProcParecer';
            }
            $.ajax({
                url: "parecer", type: 'POST', data: parans, success: function (data) {
                    functionsParecer.parecer.openModal.updateInfo(() => {
                        data = JSON.parse(data);
                        if (data.status != "ok") {
                            alert("Erro ao remover o texto");
                        }
                    });
                }
            });
        },
        update: (processo) => {
            functionsParecer.processo.cleanModal();
            $('#typeAction').val('update');
            $.ajax({
                url: "parecer", type: 'POST', data: {
                    action: 'getProcParecer', numParecer: numParecer, processo: processo
                }, success: function (data) {
                    data = JSON.parse(data);
                    $('#txtProcParacerClasse').val(data.classe);
                    $('#txtProcParacerMarca').val(data.marca);
                    $('#txtProcParacerProcesso').val(data.numProcesso);
                    $('#txtProcParacerSituacao').val(data.situacao);
                    $('#txtProcParacerTitular').val(data.titular);
                    $('#numParecer').val(data.numParecer);
                    $('#btnDelProcParecer').attr('numProcesso', data.numProcesso);
                    $('#btnDelProcParecer').show();
                    $('#txtProcParacerProcesso').prop('readonly', true);
                    $('#modalAltProcessoParecer').modal();
                }
            });
        },
        delete: (numProcesso) => {
            if (confirm("Deseja remover o processo?")) {
                $.ajax({
                    url: "parecer", type: 'POST', data: {
                        action: 'delProcParecer', numParecer: numParecer, numProcesso: numProcesso
                    }, success: function (data) {
                        data = JSON.parse(data);
                        if (data.status == "ok") {
                            functionsParecer.parecer.openModal.updateInfo(() => {
                            });
                        } else {
                            alert("Erro ao remover o processo");
                        }
                    }
                });
            }
        },
        atualizarLista: (callback) => {
            $.ajax({
                url: "parecer", type: 'POST', data: {
                    action: 'updateProcParecerList', numParecer: numParecer
                }, success: function (data) {
                    try {
                        data = JSON.parse(data);
                        functionsParecer.parecer.modalInputs.listaProcessos.html("");
                        for (let i = 0; i < data.lista.length; i++) {
                            var elemento = data.lista[i];
                            functionsParecer.parecer.modalInputs.listaProcessos.append("<tr ondblclick=\"functionsParecer.processo.update('" + elemento.numProcesso + "')\">\n" + "                                <td>" + elemento.numProcesso + "</td>" + "                                <td>" + elemento.marca + "</td>" + "                                <td>" + elemento.classe + "</td>" + "                                <td>" + elemento.situacao + "</td>" + "                                <td>" + elemento.titular + "</td>" + "                            </tr>")
                        }
                        if (callback && typeof callback === "function") {
                            callback();
                        }
                    } catch (e) {
                        alert("Erro ao carregar lista de processos");
                        console.log(e);
                    }
                }
            });
        }
    },
    marca: {
        modal: {
            mostrar: $("#modalShowMarcaOS"),
        },
        modalInputs: {
            marca: $('#textShowMarcaMarca'),
            ncl: $('#textShowMarcaNCL'),
            valor: $('#textShowMarcaValor'),
            idioma: $('#textShowMarcaIdioma'),
            traducao: $('#textShowMarcaTraducao'),
            areaInt: $('#textShowMarcaAreaInt'),
        },
        lista: $('#listaMarcasParecer'),
        mostrar: (seq, numPro) => {
            $.ajax({
                url: "sistema?page=os", type: 'POST', data: {
                    action: 'getMarcaJson', numpro: numPro, seq: seq
                }, success: function (data) {
                    data = JSON.parse(data);
                    functionsParecer.marca.modalInputs.marca.text(data.marca);
                    functionsParecer.marca.modalInputs.ncl.text(data.classeInt);
                    functionsParecer.marca.modalInputs.valor.text(data.valorCurrency);
                    functionsParecer.marca.modalInputs.idioma.text(data.idioma);
                    functionsParecer.marca.modalInputs.traducao.text(data.traducao);
                    functionsParecer.marca.modalInputs.areaInt.text(data.areaInt);
                    functionsParecer.marca.modal.mostrar.modal();
                }
            });
        },
        atualizarLista: (numProv = numPro, callback) => {
            $.ajax({
                url: "parecer", type: 'POST', data: {
                    action: 'getMarcaListParecer', numpro: numProv
                }, success: function (data) {
                    if (noSetorPesquisa) {
                        functionsParecer.marca.lista.html(data);
                    } else {
                        functionsParecer.marca.lista.html(data.replaceAll("functionsParecer.parecer.openModal.alterar(", "functionsParecer.parecer.openModal.mostrar(").replaceAll("Alterar parecer </a>", "Visualizar parecer </a>"));
                    }
                    if (callback && typeof callback === "function") {
                        callback();
                    }
                }
            });
        }
    }
}

functionsParecer.marca.atualizarLista(numPro);

functionsParecer.processo.modal.alterar.on('shown.bs.modal', function (e) {
    if ($('#typeAction').val() == "insert") {
        functionsParecer.processo.modalBtns.delete.hide();
    } else {
        functionsParecer.processo.modalBtns.delete.show();
    }
});

function selectLocal(value) {
    if(value == "localNovo") {
        $('#locDes').val($('#locDes2').val());
    }else if(value == "retornar") {
        $('#locDes').val($('#locRetorno').val());
    }
}