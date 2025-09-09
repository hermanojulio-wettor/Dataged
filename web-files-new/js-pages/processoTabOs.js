const functionsOs = {
    marca: {
        loadModalInfor: (seq, numPro) => {
            $.ajax({
                url: osParams.url, type: 'POST', data: {
                    action: 'getMarcaJson', numpro: numPro, seq: seq
                }, success: function (data) {
                    if (typeof data === 'string') {
                        data = JSON.parse(data);
                    }
                    $("#btnDelMarca").attr("onclick", "functionsOs.marca.delete(" + seq + "," + numPro + ");");
                    $("#btnAltMarca").attr("onclick", "functionsOs.marca.update(" + seq + "," + numPro + ");");
                    $('#modalMarca').val(data.marca);
                    $('#modalClasse_int').val(data.classeInt);
                    $('#modalValor').val(data.valor.toFixed(2));
                    $('#modalIdioma').val(data.idioma);
                    $('#modalTraducao').val(data.traducao);
                    $('#modalArea_int').text(data.areaInt);
                    $('#modalprocesso').val(data.processo);
                  	 $('#modalapresentacao').val(data.apresentacao);
                    $('#modalOsSeq').val(data.seq);
                    functionsOs.form.loadNCLDesc(data.classeInt, 'modalDescNCL');
                    $("#modalAltOS").modal();
                }
            });
        }, delete: (seq, numPro) => {
            if (confirm("Deseja realmente excluir esta marca?")) {
                $.ajax({
                    url: osParams.url, type: 'POST', data: {
                        action: 'delMarcaOS', seq: seq, numPro: numPro
                    }, success: function (data) {
                        if (data.includes('success')) {
                            $("#modalAltOS").modal('hide');
                            functionsOs.marca.updateList(numPro);
                        } else {
                            alert("Erro ao excluir marca");
                        }
                    }
                });
            }
        }, save: (numPro) => {
            let marca = $("#marca");
            let ncl = $("#classe_int");
            let valor = $("#valor");
            let idioma = $("#idioma");
            let traducao = $("#traducao");
            let areaInt = $("#area_int");
            let processo = $("#marca_processo");
            let apresentacao = $("#apresentacao");
            if (marca.val() == "") {
                marca.addClass("has-error");
                alert("Informe a marca");
                return false;
            } else {
                marca.removeClass("has-error");
            }

            if (ncl.val() == "") {
                ncl.addClass("has-error");
                alert("Informe a classe internacional");
                return false;
            } else {
                ncl.removeClass("has-error");
            }

            if (valor.val() == "") {
                valor.addClass("has-error");
                alert("Informe o valor");
                return false;
            } else {
                valor.removeClass("has-error");
            }

            if (idioma.val() == "" && traducao.val() != "") {
                idioma.addClass("has-error");
                alert("Informe o idioma");
                return false;
            } else {
                idioma.removeClass("has-error");
            }

            if (traducao.val() == "" && idioma.val() != "") {
                traducao.addClass("has-error");
                alert("Informe a tradução");
                return false;
            } else {
                traducao.removeClass("has-error");
            }

            if (areaInt.val() == "") {
                alert("Informe a Area de interesse");
                return false;
            }

            $.ajax({
                url: osParams.url, type: 'POST', data: {
                    marca: marca.val(),
                    ncl: ncl.val(),
                    valor: valor.val().replace(".", "").replace(",", "."),
                    idioma: idioma.val(),
                    traducao: traducao.val(),
                    areaInt: areaInt.val(),
                    numPro: processo.val(),
                    processo: processo.val(),
                    apresentacao: apresentacao.val(),
                    action: 'cadMarcaOs',
                }, success: function (data) {
                    if (data.includes('success')) {
                        $("#marca").val('');
                        $("#classe_int").val('').change();
                        $("#valor").val('');
                        $("#idioma").val('');
                        $("#traducao").val('');
                        $("#area_int").val('');
                        processo.val('');
                        apresentacao.val('NAO_DEFINIDA');
                        functionsOs.marca.updateList(numPro);
                    } else {
                        alert("Erro ao cadastrar marca");
                    }
                }
            });

        }, update: (seq, numPro) => {
            if (confirm("Deseja salvar as alteracoes?")) {

                let marca = $("#modalMarca");
                let ncl = $("#modalClasse_int");
                let valor = $("#modalValor");
                let idioma = $("#modalIdioma");
                let traducao = $("#modalTraducao");
                let areaInt = $("#modalArea_int");
                let processo = $("#modalprocesso");
                let apresentacao = $("#modalapresentacao");
                $.ajax({
                    url: osParams.url, type: 'POST', data: {
                        action: 'altMarcaOS',
                        seq: seq,
                        numPro: numPro,
                        marca: marca.val(),
                        ncl: ncl.val(),
                        valor: valor.val(),
                        idioma: idioma.val(),
                        traducao: traducao.val(),
                        processo: processo.val(),
                        areaInt: areaInt.val(),
                        apresentacao: apresentacao.val()
                    }, success: function (data) {
                        if (data.includes('success')) {
                            functionsOs.marca.updateList(numPro);
                            $("#modalAltOS").modal('hide');
                        } else {
                            alert("Erro ao salvar marca");
                        }
                    }
                });
            }
        }, updateList: (numPro, trys = 0) => {
            if (numPro == undefined) {
                numPro = $("#registro").val();
            }
            $.ajax({
                url: osParams.url, type: 'POST', data: {
                    action: 'getOsMarcas', numpro: numPro
                }, success: function (data) {
                    if (!data.includes('<td')) {
                        functionsOs.marca.updateList(numPro, trys + 1);
                        if (trys > osParams.maximumTrys) {
                            if (confirm('Houve um erro ao atualizar a lista de marcas, deseja tentar novamente?')) {
                                functionsOs.marca.updateList(numPro);
                            }
                            try {
                                data = JSON.parse(data);
                                console.log('houve um erro ao atualizar a lista de marcas: ' + data.message);
                            } catch (error) {
                                console.log('houve um erro ao atualizar a lista de marcas: ' + data);
                            }
                        }
                    } else {
                        $('#bodyMarcasOS').html(data);
                    }
                }
            });
        }, checkExists: (value, numPro, inputMarca = 'marca', inputDiv = 'inputmarcaOS') => {
            $.ajax({
                url: osParams.url, type: 'POST', data: {
                    action: 'checkMarcaExists', marca: value, numPro: numPro,
                }, success: function (data) {
                    if (typeof data === 'string') {
                        data = JSON.parse(data);
                    }
                    if (data.exists == true) {
                        $('#' + inputMarca).val("");
                        $('#' + inputMarca).focus();
                        $('#' + inputDiv).addClass('has-error');
                        $('#' + inputDiv).removeClass('has-success');
                        alert('Nao e possivel cadastrar uma nova marca para esta OS, pois ja existe um registro do documento ' + data.documento + '.');
                    } else {
                        $('#' + inputDiv).removeClass('has-error');
                        $('#' + inputDiv).addClass('has-success');
                    }
                }
            });
        }, importar: (numAtendimento, destNumPro) => {
            if (confirm("Deseja importar as marcas?")) {
                $.ajax({
                    url: osParams.url, type: 'POST', data: {
                        action: 'importMarcasOS', destNumPro: destNumPro, numAtendimento: numAtendimento
                    }, success: function (data) {
                        data = JSON.parse(data);
                        if (data.status == 'success') {
                            alert(data.message);
                            functionsOs.marca.updateList(destNumPro);
                        } else {
                            alert(data.message);
                        }
                    }
                })
            }
        }
    }, pesquisaMarca: {
        enviar: () => {
            if (confirm("Deseja enviar a pesquisa?")) {
                $("#form-despacharPesq").submit();
            }
        }, update: () => {
            if (confirm("Deseja salvar as alteracoes?")) {
                if ($('input[name=forma_pgto]:checked').length == 0) {
                    alert("Selecione a forma de pagamento");
                    return false;
                }

                if (document.getElementById("vencimentoBoleto").value == "" && document.getElementById("vencimento").style.display == "block") {
                    alert("Informe o vencimento do boleto");
                    return false;
                }
                let formData = {
                    dataVencimentoBoleto: $("#vencimentoBoleto").val(),
                    formaPgto: $("input[name=forma_pgto]:checked")[0].value,
                    obs: CKEDITOR.instances.texto.getData(),
                    queryString: $("#queryString").val(),
                    cpfCnpj: $("#cpfCnpj").val(),
                    numPro: $("#registro").val(),
                    action: 'altOS'
                };
                $.ajax({
                    type: "POST", url: osParams.url, data: formData, dataType: "json", encode: true,
                }).done(function (data) {
                    if (data.status == 'error') alert(data.message); else {
                        alert(data.message);
                        window.location.replace("sistema?" + formData.queryString);
                    }
                });
            } else {
                return false;
            }
        }
    }, form: {
        sendFormOS1: () => {
//            if (document.getElementById("cod_grupo").value == "") {
//                alert("Selecione a empresa");
//                return false;
//            }
//            if (document.getElementById("cod_sub").value == "") {
//                alert("Selecione o solicitante");
//                return false;
//            }
//            if (document.getElementById("tlmk").value == "") {
//                alert("Selecione o telemarketing");
//                return false;
//            }
//            if ($('input[name=forma_pgto]:checked').length == 0) {
//                alert("Selecione a forma de pagamento");
//                return false;
//            }
//
//            if (document.getElementById("vencimentoBoleto").value == "" && document.getElementById("vencimento").style.display == "block") {
//                alert("Informe o vencimento do boleto");
//                return false;
//            }

            let formData = {
                codGrupo: $("#cod_grupo").val(),
                tlmk: $("#tlmk").val(),
                solicitante: $("#cod_sub").val(),
                dataVencimentoBoleto: $("#vencimentoBoleto").val(),
                formaPgto: $("input[name=forma_pgto]:checked")[0].value,
                obs: CKEDITOR.instances.texto.getData(),
                queryString: $("#queryString").val(),
                cpfCnpj: $("#cpfCnpj").val(),
                numPro: $("#registro").val(),
                action: 'cadOS'
            };
            $.ajax({
                type: "POST", url: osParams.url, data: formData, dataType: "json", encode: true,
            }).done(function (data) {
                if (data.status == 'error') alert(data.message); else {
                   // alert(data.message);
                   // window.location.replace("sistema?activeTab=os&" + formData.queryString);
				   window.location.reload();
                }
            });
        }, loadUsers: (value) => {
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
                    }
                });
            }
        }, loadNCLDesc: (value, obj = 'DescNCL', callback = null) => {
            $.ajax({
                url: osParams.url, type: 'POST', data: {
                    action: 'getNCLDesc', ncl: value
                }, success: function (data) {
                    $('#' + obj).html(data);
                    if (callback != null) {
                        callback();
                    }
                }
            });
        }, mantemVencimentoBoleto: (valor) => {
            if (valor.value == 7) {
                document.getElementById("vencimento").style.display = "block";
            } else {
                document.getElementById("vencimento").style.display = "none";
                document.getElementById("vencimentoBoleto").value = "";
            }
        }, Exibir_Classe: (objeto, obj = "area_int") => {
            if (objeto != "") {
                if (document.getElementById(obj).value.indexOf(objeto) > -1) {
                    alert('Item ja foi inserido na Area de Interesse.');
                    return false;
                }


                if (document.getElementById(obj).value == "") {
                    document.getElementById(obj).value = objeto;
                } else {
                    document.getElementById(obj).value = document.getElementById(obj).value + ", " + objeto;
                }
            }
        }
    }
}

let urlParecer = "sistema?page=parecer";

const osParams = {
    url: 'os', maximumTrys: 5,
}

$("#apresentacao").val('NAO_DEFINIDA');


functionsOs.marca.updateList(numPro);

