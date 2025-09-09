// noinspection HtmlDeprecatedAttribute
var SPMaskBehavior = function (val) {
    return val.replace(/\D/g, '').length === 11 ? '(00) 00000-0000' : '(00) 0000-00009';
}, spOptions = {
    onKeyPress: function (val, e, field, options) {
        field.mask(SPMaskBehavior.apply({}, arguments), options);
    }
};

const enderecos = [];

let endereco = null;
let numero = null;
let complemento = null;
let bairro = null;
let cep = null;
let cidade = null;
let estado = null;
let pais = null;
let tr = null;
let text = "";

// ------------------------------------------------[Funcoes Enderecos]--------------------------------------------------
function formatarCEP(str) {
    let re = /^([\d]{2})\.*([\d]{3})-*([\d]{3})/; // Pode usar ? no lugar do *

    if (re.test(str)) {
        return str.replace(re, "$1$2-$3");
    } else {
        alert("CEP inválido!");
    }

    return "";
}

function atrbEndereco(tipo, acao) {
    switch (tipo) {
        case 'principal':
            endereco = document.getElementById("enderecoR");
            numero = document.getElementById("numeroR");
            complemento = document.getElementById("complementoR");
            bairro = document.getElementById("bairroR");
            cep = document.getElementById("cepR");
            cidade = document.getElementById("cidadeR");
            estado = document.getElementById("estadoR");
            pais = document.getElementById("paisR");
            tr = document.getElementById("endPrincipal");
            text = acao === 'incluir' ? "Principal" : "Adicionar endere&ccedil;o Principal";
            break;
        case 'faturamento':
            endereco = document.getElementById("enderecoC");
            numero = document.getElementById("numeroC");
            complemento = document.getElementById("complementoC");
            bairro = document.getElementById("bairroC");
            cep = document.getElementById("cepC");
            cidade = document.getElementById("cidadeC");
            estado = document.getElementById("estadoC");
            pais = document.getElementById("paisC");
            tr = document.getElementById("endFaturamento");
            text = acao === 'incluir' ? "Faturamento" : "Adicionar endere&ccedil;o Faturamento";
            break;
        case 'inpi':
            endereco = document.getElementById("enderecoINPI");
            numero = document.getElementById("numeroINPI");
            complemento = document.getElementById("complementoINPI");
            bairro = document.getElementById("bairroINPI");
            cep = document.getElementById("cepINPI");
            cidade = document.getElementById("cidadeINPI");
            estado = document.getElementById("estadoINPI");
            pais = document.getElementById("paisINPI");
            tr = document.getElementById("endINPI");
            text = acao === 'incluir' ? "INPI" : "Adicionar endere&ccedil;o INPI";
            break;
    }
}

function deleteEndereco(tipo) {
    atrbEndereco(tipo);

    endereco.value = "";
    numero.value = "";
    complemento.value = "";
    bairro.value = "";
    cep.value = "";
    cidade.value = "";
    estado.value = "";
    pais.value = "";
    if (tr) {
        tr.setAttribute("ondblclick", "changeEndereco('incluir','" + tipo + "');");
        tr.innerHTML = `<td colspan="9" align="center">${text}</td>`;
    }
}

function changeEndereco(op, tipo) {
    let btnDel = document.getElementById("btnDelEndereco");

    atrbEndereco(tipo);

    btnDel.setAttribute("tipoEndereco", tipo);
    document.getElementById("btnAddEndereco").setAttribute("tipoEndereco", tipo);

    if (op === "alterar") {
        btnDel.style.display = 'inline';
    } else {
        btnDel.style.display = 'none';
    }

    document.getElementById("inputEndereco").value = endereco.value;
    document.getElementById("inputNumero").value = numero.value;
    document.getElementById("inputCep").value = cep.value;
    document.getElementById("inputComplemento").value = complemento.value;
    document.getElementById("inputBairro").value = bairro.value;

    $("#inputEstado").val(estado.value);

    $.get("ajax?selectCidade=" + estado.value, function (data2) {
        $("#inputCidade").html(data2);
        $("#inputCidade").val(cidade.value);
    });

    $("#editarEndereco").modal()
}

function salvarEndereco(tipo) {
    atrbEndereco(tipo, 'incluir');
    document.getElementById("inputCep").value = formatarCEP(document.getElementById("inputCep").value);
    endereco.value = document.getElementById("inputEndereco").value.toUpperCase();
    numero.value = document.getElementById("inputNumero").value;
    cep.value = document.getElementById("inputCep").value;
    complemento.value = document.getElementById("inputComplemento").value.toUpperCase();
    bairro.value = document.getElementById("inputBairro").value.toUpperCase();
    cidade.value = $("#inputCidade").val();
    estado.value = $("#inputEstado").val();
    pais.value = $("#inputPais").val();
    if (tr) {
        tr.setAttribute("ondblclick", "changeEndereco('alterar','" + tipo + "');");
        tr.innerHTML = `<td>${endereco.value}</td>
                        <td>${numero.value}</td>
                        <td>${complemento.value}</td>
                        <td>${bairro.value}</td>
                        <td>${cep.value}</td>
                        <td>${$('#inputCidade option').filter(function () {
            if ($("#inputCidade").val() === "") return "";
            return $(this).val() === $("#inputCidade").val();
        }).html().toUpperCase()}
                        </td>
                        <td>${$('#inputEstado option').filter(function () {
            if ($("#inputEstado").val() === "") return "";
            return $(this).val() === $("#inputEstado").val();
        }).html().toUpperCase()}
                        </td>
                        <td>${$('#inputPais option').filter(function () {
            if ($("#inputPais").val() === "") return "";
            return $(this).val() === $("#inputPais").val();
        }).html().toUpperCase()}
                        </td>
                        <td>${text.toUpperCase()}</td>`;
    }
}

function limpa_formulario_cep() {
    //Limpa valores do formulário de cep.
    document.getElementById('inputEndereco').value = ("");
    document.getElementById('inputBairro').value = ("");
    $("#inputCidade").html("");
    document.getElementById('inputEstado').value = ("");
}

function loadCidades(estado) {
    $.get("ajax?selectCidade=" + estado, function (data) {
        $("#inputCidade").html(data);
    });
}

function meu_callback(conteudo) {
    if (!("erro" in conteudo)) {
        //Atualiza os campos com os valores.
        document.getElementById('inputEndereco').value = (conteudo.logradouro);
        document.getElementById('inputBairro').value = (conteudo.bairro);
        $.get("ajax?getUFCompleto=" + conteudo.uf, function (data) {
            data = JSON.parse(data);
            $("#inputEstado").val(data.id);
            $.get("ajax?selectCidade=" + data.id, function (data2) {
                $("#inputCidade").html(data2);
                $("#inputCidade").val($('#inputCidade option').filter(function () {
                    return $(this).html().toUpperCase() === conteudo.localidade.toUpperCase();
                }).val());
            });
        });
    } //end if.
    else {
        //CEP não Encontrado.
        limpa_formulario_cep();
        alert("CEP não encontrado.");
    }
}

function pesquisacep(valor) {

    //Nova variável "cep" somente com dígitos.
    var cep = valor.replace(/\D/g, '');

    //Verifica se campo cep possui valor informado.
    if (cep != "") {

        //Expressão regular para validar o CEP.
        var validacep = /^[0-9]{8}$/;

        //Valida o formato do CEP.
        if (validacep.test(cep)) {

            //Preenche os campos com "..." enquanto consulta webservice.
            document.getElementById('inputEndereco').value = "...";
            document.getElementById('inputBairro').value = "...";
            document.getElementById('inputCidade').value = "";
            document.getElementById('inputEstado').value = "";

            //Cria um elemento javascript.
            var script = document.createElement('script');

            //Sincroniza com o callback.
            script.src = 'https://viacep.com.br/ws/' + cep + '/json/?callback=meu_callback';

            //Insere script no documento e carrega o conteúdo.
            document.body.appendChild(script);

        } //end if.
        else {
            //cep é inválido.
            limpa_formulario_cep();
            alert("Formato de CEP inválido.");
        }
    } //end if.
    else {
        //cep sem valor, limpa formulário.
        limpa_formulario_cep();
    }
};

// ------------------------------------------------[Funcoes Contatos]---------------------------------------------------
const nomeContato = document.getElementById("nomeContato");
const cargoContato = document.getElementById("cargoContato");
const emailContato = document.getElementById("emailContato");
const grupoEnvioEmailContato = document.getElementById("grupoEmail");

const telefoneContato1 = document.getElementById("telefoneContato1");
const telefoneContato2 = document.getElementById("telefoneContato2");
const grupoTelefone1 = document.getElementById("grupoTelefone1");
const grupoTelefone2 = document.getElementById("grupoTelefone2");
const envioTelefone1 = document.getElementById("envioTelefone1");
const envioTelefone2 = document.getElementById("envioTelefone2");
const dataAtualizacaoContato = document.getElementById("contatoUpdatedAt");
// const principalContato = document.getElementById("principalContato");
const enviarEmailContato = document.getElementById("emailEnviar");
const obsContato = document.getElementById("obsContato");

const btnDelContato = document.getElementById('btnDelContato');
const btnAltContato = document.getElementById('btnAltContato');
const btnAddContato = document.getElementById('btnAddContato');

function cleanFormContato() {
    nomeContato.value = "";
    cargoContato.value = "";
    emailContato.value = "";
    telefoneContato1.value = "";
    telefoneContato2.value = "";
    // principalContato.value = "";
    enviarEmailContato.value = "";
    grupoEnvioEmailContato.value = "";
    grupoTelefone1.value = "";
    grupoTelefone2.value = "";
    envioTelefone1.value = "";
    envioTelefone2.value = "";
    dataAtualizacaoContato.innerHTML = "";
    CKEDITOR.instances['obsContato'].setData("");
}

function deleteContato() {
    if (confirm(`Voce deseja excluir o contato: ${nomeContato.value} ?`) === true) {
        $.ajax({
            url: 'contato', data: {
                action: 'excluir',
                idCliente: document.getElementById('registro').value,
                idContato: btnDelContato.getAttribute("tipoContato"),
            }, success: function (dados) {
                if (dados.includes('sucesso')) {
                    refreshTabContatos();
                    $("#editarContato").modal('toggle');
                    cleanFormContato();
                    alert("Contato excluido com sucesso");
                } else {
                    alert("Erro ao excluir contato. Verifique os dados e tente novamente.");
                }
            }
        });
    }

}

function refreshTabContatos() {
    $.ajax({
        url: 'contato', data: {
            action: 'getContatosAltCliente', idCliente: document.getElementById('registro').value
        }, success: function (dados) {
            document.getElementById('contatos').innerHTML = dados;
        }
    });
}

function changeContato(op, tipo) {
    modalContatoMode(op);
    if (op === "alterar") {
        $.ajax({
            url: 'contato', data: {
                action: 'getContatoJSONById', idContato: tipo
            }, success: function (dados) {
                dados = JSON.parse(dados);
                nomeContato.value = decodeURI(encodeURI(dados.nome));
                cargoContato.value = dados.cargo;
                emailContato.value = dados.email;
                telefoneContato1.value = dados.telefone1;
                telefoneContato2.value = dados.telefone2;
                // principalContato.value = dados.principal;
                enviarEmailContato.value = dados.enviarEmail;
                grupoEnvioEmailContato.value = dados.grupoEnvioEmail;
                grupoTelefone1.value = dados.grupoEnvioTelefone1;
                grupoTelefone2.value = dados.grupoEnvioTelefone2;
                envioTelefone1.value = dados.enviarTelefone1;
                envioTelefone2.value = dados.enviarTelefone2;
                dataAtualizacaoContato.innerHTML = dados.dataAtualizacao;
                CKEDITOR.instances['obsContato'].setData(dados.obs);
                btnAltContato.setAttribute("tipoContato", tipo);
                btnDelContato.setAttribute("tipoContato", tipo);
                $("#editarContato").modal();
                $('.telefone').mask(SPMaskBehavior, spOptions);
            }
        });
    } else {
        cleanFormContato();
        $("#editarContato").modal();
        $('.telefone').mask(SPMaskBehavior, spOptions);
    }
}

function validateModalContato() {
    if (emailContato.value !== '') {
        if (!ValidateEmail(emailContato.value)) {
            alert("Email Invalido");
            emailContato.value = "";
            return false;
        }
    }
    if (emailContato.value === '') {
        alert("Email Invalido");
        return false;
    }
    if (nomeContato.value === '') {
        alert("Nome Invalido");
        return false;
    }

    return true;
}

function salvarContato() {
    if (confirm(`Voce deseja cadastrar o contato: ${nomeContato.value} ?`) === true) {
        if (!validateModalContato()) return;
        $.ajax({
            url: 'contato', data: {
                action: 'cadastrar',
                idCliente: document.getElementById('registro').value,
                nome: nomeContato.value,
                cargo: cargoContato.value,
                email: emailContato.value,
                telefone1: telefoneContato1.value,
                telefone2: telefoneContato2.value, // principal: principalContato.value,
                grupoEnvioEmail: grupoEnvioEmailContato.value,
                enviarEmail: enviarEmailContato.value,
                grupoEnvioTelefone1: grupoTelefone1.value,
                grupoEnvioTelefone2: grupoTelefone2.value,
                enviarTelefone1: envioTelefone1.value,
                enviarTelefone2: envioTelefone2.value,
                obs: CKEDITOR.instances['obsContato'].getData(),
            }, success: function (dados) {
                if (dados.includes('sucesso')) {
                    refreshTabContatos();
                    $("#editarContato").modal('toggle');
                    cleanFormContato();
                    alert("Contato Cadastrado com sucesso");
                } else {
                    alert("Erro ao cadastrar contato. Verifique os dados e tente novamente.");
                }
            }
        });
    }
}

function altContato() {
    if (confirm(`Voce deseja alterar o contato: ${nomeContato.value} ?`) === true) {
        if (!validateModalContato()) return;
        $.ajax({
            url: 'contato', data: {
                action: 'alterar',
                idContato: btnAltContato.getAttribute("tipoContato"),
                idCliente: document.getElementById('registro').value,
                nome: nomeContato.value,
                cargo: cargoContato.value,
                email: emailContato.value,
                telefone1: telefoneContato1.value,
                telefone2: telefoneContato2.value, // principal: principalContato.value,
                grupoEnvioEmail: grupoEnvioEmailContato.value,
                enviarEmail: enviarEmailContato.value,
                grupoEnvioTelefone1: grupoTelefone1.value,
                grupoEnvioTelefone2: grupoTelefone2.value,
                enviarTelefone1: envioTelefone1.value,
                enviarTelefone2: envioTelefone2.value,
                obs: CKEDITOR.instances['obsContato'].getData(),
            }, success: function (dados) {
                if (dados.includes('sucesso')) {
                    refreshTabContatos();
                    $("#editarContato").modal('toggle');
                    cleanFormContato();
                    alert("Contato Alterado com sucesso");
                } else {
                    alert("Erro ao alterar contato. Verifique os dados e tente novamente.");
                }
            }
        });
    }
}

function modalContatoMode(mode) {
    switch (mode) {
        case 'alterar':
            btnAddContato.style.display = 'none';
            btnDelContato.style.display = 'inline';
            btnAltContato.style.display = 'inline';
            break;
        case 'incluir':
            btnAddContato.style.display = 'inline';
            btnDelContato.style.display = 'none';
            btnAltContato.style.display = 'none';
            break;
    }
}

// ------------------------------------------------[Funcoes Socios]---------------------------------------------------

let clienteCNPJCPF = document.getElementById('clienteCNPJCPF');

let cadSocioNome = document.getElementById('cadSocioNome');
let cadSocioCargo = document.getElementById('cadSocioCargo');
let cadSocioProfissao = document.getElementById('cadSocioProfissao');
let cadSocioEmail = document.getElementById('cadSocioEmail');
let cadSocioCPF = document.getElementById('cadSocioCPF');
let cadSocioRG = document.getElementById('cadSocioRG');
let cadSocioDTNascimento = document.getElementById('cadSocioDTNascimento');
let cadSocioCodigo = document.getElementById('socioCodigo');

let btnDelSocio = document.getElementById('btnDelSocio');
let btnAltSocio = document.getElementById('btnAltSocio');
let btnCadSocio = document.getElementById('btnAddSocio');

function refreshTabSocios() {
    $.ajax({
        url: 'ajax', data: {
            getClienteSocioList: 'x', clienteCNPJCPF: clienteCNPJCPF.value
        }, success: function (dados) {
            document.getElementById('tabSocios').innerHTML = dados;
        }
    });
}

function cpf(v) {
    v = v.replace(/\D/g, "")                    //Remove tudo o que não é dígito
    v = v.replace(/(\d{3})(\d)/, "$1.$2")       //Coloca um ponto entre o terceiro e o quarto dígitos
    v = v.replace(/(\d{3})(\d)/, "$1.$2")       //Coloca um ponto entre o terceiro e o quarto dígitos
                                                //de novo (para o segundo bloco de números)
    v = v.replace(/(\d{3})(\d{1,2})$/, "$1-$2") //Coloca um hífen entre o terceiro e o quarto dígitos
    return v
}

function TestaCPF(cpf) {
    var Soma = 0
    var Resto

    var strCPF = String(cpf).replace(/[^\d]/g, '')

    if (strCPF.length !== 11) return false

    if (['00000000000', '11111111111', '22222222222', '33333333333', '44444444444', '55555555555', '66666666666', '77777777777', '88888888888', '99999999999',].indexOf(strCPF) !== -1) return false

    for (i = 1; i <= 9; i++) Soma = Soma + parseInt(strCPF.substring(i - 1, i)) * (11 - i);

    Resto = (Soma * 10) % 11

    if ((Resto == 10) || (Resto == 11)) Resto = 0

    if (Resto != parseInt(strCPF.substring(9, 10))) return false

    Soma = 0

    for (i = 1; i <= 10; i++) Soma = Soma + parseInt(strCPF.substring(i - 1, i)) * (12 - i)

    Resto = (Soma * 10) % 11

    if ((Resto == 10) || (Resto == 11)) Resto = 0

    if (Resto != parseInt(strCPF.substring(10, 11))) return false

    return true

}

function ValidateEmail(mail) {
    return /^\w+([.-]?\w+)*@\w+([.-]?\w+)*(\.\w{2,3})+$/.test(mail);

}

function cleanFormSocio() {
    cadSocioNome.value = "";
    cadSocioCargo.value = "";
    cadSocioProfissao.value = "";
    cadSocioEmail.value = "";
    cadSocioCPF.value = "";
    cadSocioRG.value = "";
    cadSocioDTNascimento.value = "";
    cadSocioCodigo.value = "";
}


function delSocio() {
    if (confirm(`Voce deseja excluir o socio: ${cadSocioNome.value} ?`) === true) {
        $.ajax({
            url: 'ajax', data: {
                delClienteSocio: 'x', clienteCNPJCPF: clienteCNPJCPF.value, socioCodigo: cadSocioCodigo.value
            }, success: function (dados) {
                if (dados.includes('Success')) {
                    refreshTabSocios();
                    $('#novoSocios').modal('toggle');
                    cleanFormSocio();
                    alert("Socio excluido com sucesso");
                } else {
                    alert("Erro ao excluir socio. Verifique os dados e tente novamente.");
                }
            }
        });
    }
}

function validateModalSocio() {
    if (cadSocioCPF.value !== '') {
        if (!TestaCPF(cadSocioCPF.value.replaceAll('.', '').replaceAll('-', '').trim())) {
            alert("CPF Invalido");
            cadSocioCPF.value = "";
            return false;
        }
    } else {
        alert("CPF Invalido");
        cadSocioCPF.value = "";
        return false;
    }
    if (cadSocioEmail.value !== '') {
        if (!ValidateEmail(cadSocioEmail.value)) {
            alert("Email Invalido");
            cadSocioEmail.value = "";
            return false;
        }
    } else {
        alert("Email Invalido");
        cadSocioEmail.value = "";
        return false;
    }

    if (cadSocioNome.value === '') {
        alert("Nome Invalido");
        return false;
    }

    return true;
}

function altSocio() {
    if (confirm(`Voce deseja alterar o socio: ${cadSocioNome.value} ?`) === true) {
        if (!validateModalSocio()) return;
        $.ajax({
            url: 'ajax', data: {
                altClienteSocio: 'x',
                clienteCNPJCPF: clienteCNPJCPF.value,
                socioCodigo: cadSocioCodigo.value,
                cadSocioNome: cadSocioNome.value,
                cadSocioCargo: cadSocioCargo.value,
                cadSocioProfissao: cadSocioProfissao.value,
                cadSocioEmail: cadSocioEmail.value,
                cadSocioCPF: cadSocioCPF.value,
                cadSocioRG: cadSocioRG.value,
                cadSocioDTNascimento: cadSocioDTNascimento.value
            }, success: function (dados) {
                if (dados.includes('Success')) {
                    refreshTabSocios();
                    $('#novoSocios').modal('toggle');
                    cleanFormSocio();
                    alert("Socio atualizado com sucesso");
                } else {
                    alert("Erro ao atualizar socio. Verifique os dados e tente novamente.");
                }
            }
        });
    }
}

function modalSocioMode(mode) {
    switch (mode) {
        case 'alt':
            btnCadSocio.style.display = 'none';
            btnDelSocio.style.display = 'inline';
            btnAltSocio.style.display = 'inline';
            break;
        case 'cad':
            btnCadSocio.style.display = 'inline';
            btnDelSocio.style.display = 'none';
            btnAltSocio.style.display = 'none';
            break;
    }
}

function changeSocio(cnpjcpf, codigo) {
    cleanFormSocio();
    modalSocioMode('alt');
    $.ajax({
        url: 'ajax', data: {
            getClienteSocio: 'x', clienteCNPJCPF: cnpjcpf, socioCodigo: codigo
        }, success: function (dados) {
            const result = JSON.parse(dados);
            cadSocioNome.value = result.NomeSocio;
            cadSocioCargo.value = result.Cargo;
            cadSocioProfissao.value = result.Profissao;
            cadSocioEmail.value = result.Email;
            cadSocioCPF.value = result.CpfSocio;
            cadSocioRG.value = result.RgSocio;
            cadSocioDTNascimento.value = result.DtNascimentoFormatada;
            cadSocioCodigo.value = result.Codigo;
            $('#novoSocios').modal('toggle');
        }
    });
}

function cadSocio() {
    if (confirm(`Voce deseja cadastrar o socio: ${cadSocioNome.value} ?`) === true) {
        if (!validateModalSocio()) return;
        $.ajax({
            url: 'ajax', data: {
                cadClienteSocio: 'x',
                clienteCNPJCPF: clienteCNPJCPF.value,
                cadSocioNome: cadSocioNome.value,
                cadSocioCargo: cadSocioCargo.value,
                cadSocioProfissao: cadSocioProfissao.value,
                cadSocioEmail: cadSocioEmail.value,
                cadSocioCPF: cadSocioCPF.value,
                cadSocioRG: cadSocioRG.value,
                cadSocioDTNascimento: cadSocioDTNascimento.value
            }, success: function (dados) {
                dados = JSON.parse(dados);
                if (dados.success) {
                    refreshTabSocios();
                    $('#novoSocios').modal('toggle');
                    cleanFormSocio();
                    alert("Socio Cadastrado com sucesso");
                } else {
                    alert(dados.error);
                }
            }
        });
    }
}

// --------------------------------------------------------------------------------------------------------------------
document.getElementById('form-endereco').addEventListener('submit', e => {
    e.preventDefault();
    const {
        endereco, cep, complemento, bairro, cidade, estado, pais, fax, telefone, principal, faturamento, inpi, outros
    } = e.target.elements;

    const item = {
        endereco: endereco.value,
        cep: cep.value,
        complemento: complemento.value,
        bairro: bairro.value,
        cidade: cidade.value,
        estado: estado.value,
        pais: pais.value,
        fax: fax.value,
        telefone: telefone.value,
        principal: principal.checked,
        faturamento: faturamento.checked,
        inpi: inpi.checked,
        outros: outros.checked
    };

    enderecos.push(item);

    const obj = {principal, faturamento, inpi, outros};
    const tipos = [];

    Object.keys(obj).forEach(key => {
        if (obj[key].checked) {
            tipos.push(key);
        }
    })

    document.getElementById('enderecos').innerHTML += `
			<tr>
				<td>\${endereco.value}</td>
				<td>\${complemento.value}</td>
				<td>\${bairro.value}</td>
				<td>\${cep.value}</td>
				<td>\${cidade.value}</td>
				<td>\${estado.value}</td>
				<td>\${pais.value}</td>
				<td>\${fax.value}</td>
				<td>\${tipos.join(', ')}</td>
				<td> <a data-toggle="modal" data-target="#Endereco-update"  class="button-edit" href="#" title="editar"><i class="fa fa-pencil"></i></a>
			</tr>
		`;

    e.target.reset()
    $('#novoEndereco').modal('hide')

    $(".button-edit").on("click", function enderecosUpdate(event) {

        event.preventDefault();

        for (let prop in item) {

            const input = $("#form-endereco").querySelector(`[name=${prop}]`);

            if (input) {

                if (input.type === "checked") {

                    $("#form-endereco").querySelector(`[name=${prop}][value="${item[prop]}"]`).click();
                } else {
                    input.value = item[prop];
                }
            }
        }


        $("#Endereco-update").show();

    });
});


// if (formEnderecoUpdate) {
//
//     formEnderecoUpdate.addEventListener("submit", async (event) => {
//
//         event.preventDefault();
//
//         const formData = new FormData(formEnderecoUpdate);
//
//         await updateDoc(doc(database, "produtos-icimpo", formData.get("id")), {
//             endereco: formData.get("endereco"),
//             cep: formData.get("cep"),
//             complemento: formData.get("complemento"),
//             bairro: formData.get("bairro"),
//             cidade: formData.get("cidade"),
//             estado: formData.get("estado"),
//             pais: formData.get("pais"),
//             fax: formData.get("fax"),
//             telefone: formData.get("telefone")
//         });
//
//         modalEnderecoUpdate.hide();
//
//     });
//
// }

document.getElementById('form-endereco').addEventListener('submit', function (e) {
    e.preventDefault();
    var form = $(this);
    var actionUrl = form.attr('action');
    $.ajax({
        type: "POST", url: actionUrl, data: form.serialize(), success: function (data) {
            var msg = document.getElementById('msgReturn');
            msg.innerHTML = data;
            msg.style.display = "block";
        }
    });
});

$(document).ready(function () {
    $('#datepicker1').datepicker({
        format: "yyyy-MM-dd",
        todayBtn: "linked",
        language: "pt-BR",
        orientation: "top left",
        autoclose: true,
        todayHighlight: true
    });
    $('.telefone').mask(SPMaskBehavior, spOptions);
});


document.getElementById('cep').onchange = function () {
    var cep = document.getElementById('cep').value;
    cep = cep.replace('-', "");
    cep = cep.replace('.', "");
    fetch('https://viacep.com.br/ws/' + cep + '/json/')
        .then(response => {
            return response.json();
        })
        .then(jsonResponse => {
            document.getElementById('bairroT').value = jsonResponse.bairro;
            document.getElementById('enderecoT').value = jsonResponse.logradouro;
            document.getElementById('cidadeT').value = jsonResponse.localidade;
            document.getElementById('estadoT').value = jsonResponse.uf;
        });
};


const contatos = [];

document.getElementById('form-contato').addEventListener('submit', e => {
    e.preventDefault();
    const {
        nomeCo, cargoCo, emailCo, telefoneCo1, telefoneCo2, anivCo
    } = e.target.elements;

    const item = {
        nome: nomeCo.value,
        cargo: cargoCo.value,
        email: emailCo.value,
        telefone1: telefoneCo1.value,
        telefone2: telefoneCo2.value,
        aniv: anivCo.value

    };

    contatos.push(item);

    document.getElementById('contatos').innerHTML += `
			<tr>
				<td>\${nomeCo.value}</td>
				<td>\${cargoCo.value}</td>
				<td>\${emailCo.value}</td>
				<td>\${telefoneCo1.value}</td>
				<td>\${telefoneCo2.value}</td>
				<td>\${anivCo.value}</td>
			</tr>
		`;

    e.target.reset()
    $('#novoContato').modal('hide')

    if (formEnderecoUpdate) {

        formEnderecoUpdate.addEventListener("submit", async (event) => {

            event.preventDefault();

            const formData = new FormData(formEnderecoUpdate);

            await updateDoc(doc(database, "produtos-icimpo", formData.get("id")), {
                endereco: formData.get("endereco"),
                cep: formData.get("cep"),
                complemento: formData.get("complemento"),
                bairro: formData.get("bairro"),
                cidade: formData.get("cidade"),
                estado: formData.get("estado"),
                pais: formData.get("pais"),
                fax: formData.get("fax"),
                telefone: formData.get("telefone")
            });

            modalEnderecoUpdate.hide();

        });

    }
});

document.getElementById('form-contato').addEventListener('submit', function (e) {
    e.preventDefault();
    var form = $(this);
    var actionUrl = form.attr('action');
    $.ajax({
        type: "POST", url: actionUrl, data: form.serialize(), success: function (data) {
            var msg = document.getElementById('msgReturn');
            msg.innerHTML = data;
            msg.style.display = "block";
        }
    });
});


const socios = [];
document.getElementById('form-socios').addEventListener('submit', e => {
    e.preventDefault();
    const {
        nomeSo, cargoSo, emailSo, profissaoSo, rgSo, cpfSo, anivSo
    } = e.target.elements;

    const item = {
        nomeS: nomeSo.value,
        cargoS: cargoSo.value,
        emailS: emailSo.value,
        profissaoS: profissaoSo.value,
        rgS: rgSo.value,
        cpfS: cpfSo.value,
        anivS: anivSo.value
    };

    socios.push(item);

    document.getElementById('socios').innerHTML += `
			<tr>
				<td>\${nomeSo.value}</td>
				<td>\${cargoSo.value}</td>
				<td>\${emailSo.value}</td>
				<td>\${profissaoSo.value}</td>
				<td>\${rgSo.value}</td>
				<td>\${cpfSo.value}</td>
				<td>\${anivSo.value}</td>
			</tr>
		`;

    e.target.reset()
    $('#novoSocio').modal('hide')
});

document.getElementById('form-socios').addEventListener('submit', function (e) {
    e.preventDefault();
    var form = $(this);
    var actionUrl = form.attr('action');
    $.ajax({
        type: "POST", url: actionUrl, data: form.serialize(), success: function (data) {
            var msg = document.getElementById('msgReturn');
            msg.innerHTML = data;
            msg.style.display = "block";
        }
    });
});

function updateTiposMarca() {
    if (document.getElementById('tipoMarca').checked) {
        $('#dvMarca').show();
    } else {
        $('#Marca').val("");
        $('#dvMarca').hide();
    }

    if (document.getElementById('tipoPatente').checked) {
        $('#dvPatente').show();
    } else {
        $('#Patente').val("");
        $('#dvPatente').hide();
    }

    if (document.getElementById('tipoAvaliacao').checked) {
        $('#dvAvaliacao').show();
    } else {
        $('#Avaliacao').val("");
        $('#dvAvaliacao').hide();
    }

    if (document.getElementById('tipoInternacional').checked) {
        $('#dvInternacional').show();
    } else {
        $('#Internacional').val("");
        $('#dvInternacional').hide();
    }

    if (document.getElementById('tipoSoftware').checked) {
        $('#dvSoftware').show();
    } else {
        $('#Software').val("");
        $('#dvSoftware').hide();
    }

    if (document.getElementById('tipoDAutoral').checked) {
        $('#dvdautoral').show();
    } else {
        $('#dautoral').val("");
        $('#dvdautoral').hide();
    }

    if (document.getElementById('tipoJuridico').checked) {
        $('#dvJuridico').show();
    } else {
        $('#Juridico').val("");
        $('#dvJuridico').hide();
    }

    /*    if(document.getElementById('tipoMarca').checked()){
            $('#dvAssistente').show();
        }else {
            $('#dvAssistente').hide();
        }

        if(document.getElementById('tipoMarca').checked()){
            $('#dvBackoffice').show();
        }else {
            $('#dvBackoffice').hide();
        }

        if(document.getElementById('tipoMarca').checked()){
            $('#dvBackoffice').show();
        }else {
            $('#dvBackoffice').hide();
        }

        if(document.getElementById('tipoMarca').checked()){
            $('#dvCobrador').show();
        }else {
            $('#dvCobrador').hide();
        }

        if(document.getElementById('tipoMarca').checked()){
            $('#dvGrupoCliente').show();
        }else {
            $('#dvGrupoCliente').hide();
        }*/

    formatCPFOrCNPJ(document.getElementById('cpfCnpjAjax'));

}

function formatCPFOrCNPJ(input) {
    let value = input.value.replace(/\D/g, '');

    if (value.length <= 11) { // CPF
        value = value.replace(/(\d{3})(\d)/, "$1.$2");
        value = value.replace(/(\d{3})(\d)/, "$1.$2");
        value = value.replace(/(\d{3})(\d{1,2})$/, "$1-$2");
    } else { // CNPJ
        value = value.replace(/^(\d{2})(\d)/, "$1.$2");
        value = value.replace(/^(\d{2})\.(\d{3})(\d)/, "$1.$2.$3");
        value = value.replace(/\.(\d{3})(\d)/, ".$1/$2");
        value = value.replace(/(\d{4})(\d)/, "$1-$2");
    }

    input.value = value;
}
