<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<script>
    $(document).on('click', '#cadReqButton', function () {
        let frm = $('#cadatroClienteAjax');

        if ($("#cadatroClienteAjax").valid()) {
            $.ajax({
                type: frm.attr('method'),
                url: frm.attr('action'),
                data: frm.serialize(),
                success: function (data) {
                    $('#cpfCnpj').val($('#cpfCnpjAjax').val());
                    $('#nomeRequerente').val($('#nomeRazaoReq').val());
                    $('#nomeRequerenteHidden').val($('#nomeRazaoReq').val());
                    $('#formCadReq').hide();
                    $("#viewReturn").fadeIn();
                    $("#viewReturnDados").html(data);
                }
            });
        }
    });
    $(document).on('click', '#voltarListaArq', function () {
        $("#viewReturn").hide();
        $("#formCadReq").fadeIn();
    });
</script>

<script>
    /* $(document).ready(function() {

        $("#cpfCnpjAjax").bind("keyup blur focus", function(e) {
            e.preventDefault();
            var expre = /[^\d]/g;
            $(this).val($(this).val().replace(expre, ''));
        });

    }); */

    $(document).ready(function () {
        $('#selectCidade').click(function () {
            $.ajax({
                url: 'ajax',
                data: {
                    selectCidade: $('#selectCidade').val()
                },
                success: function (dados) {
                    $('#cidade').html(dados);
                }
            });
        });
    });

    $(document).ready(function () {
        $('#gerarCpfCnpj').click(function () {
            $.ajax({
                url: 'ajax',
                data: {
                    gerarCpfCnpj: ""
                },
                success: function (dados) {
                    $('#cpfCnpjAjaxCertidao').val(dados);
                    $('#cpfCnpjAjax').val(dados);

                }
            });
        });
    });

    $(document).ready(function () {
        $('#cpfCnpjAjaxCertidao').focusout(function () {
            $.ajax({
                url: 'ajax',
                data: {
                    validaCbf: $('#cpfCnpjAjaxCertidao').val()
                },
                beforeSend: function () {
                    $(".checkCpfCnpj").fadeIn();
                    $(".checkCpfCnpj").html("Verificando...");
                },
                success: function (dados) {
                    $(".checkCpfCnpj").html(dados);
                }
            });
        });
    });
    $(document).ready(function () {
        $('#cpfCnpjAjax').focusout(function () {
            $.ajax({
                url: 'ajax',
                data: {
                    validaCpfCnpj: $('#cpfCnpjAjax').val()
                },
                beforeSend: function () {
                    $(".checkCpfCnpj").fadeIn();
                    $(".checkCpfCnpj").html("Verificando...");
                },
                success: function (dados) {
                    $(".checkCpfCnpj").html(dados);
                    $('#cadReqButton').prop('disabled', false);
                },
                error: function (request, status, error) {
                    $(".checkCpfCnpj").html(request.responseText);
                    $('#cadReqButton').prop('disabled', true);
                }
            });
        });
    });

    $(document).ready(function () {
        //$('#cpfCnpjAjax').mask('00.000.000/0000-00');
        //$('.celular').mask('(00) 000000000');
        //$('.cep').mask('00.000-000');
    });
</script>
<script>
    $(function () {
        $('#cadatroRequerenteAjax').validate({
            errorClass: "invalid",
            rules: {
                cpfCnpj: {
                    required: true
                },
                nome: {
                    required: true
                }
            },
            messages: {
                cpfCnpj: "Este campo &eacute; obrigat&oacute;rio",
                nome: "Este campo &eacute; obrigat&oacute;rio"
            }
        });
    });
</script>
<script>
    function setInputFilter(textbox, inputFilter) {
        ["input", "keydown", "keyup", "mousedown", "mouseup", "select", "contextmenu", "drop"].forEach(function (event) {
            textbox.addEventListener(event, function () {
                if (inputFilter(this.value)) {
                    this.oldValue = this.value;
                    this.oldSelectionStart = this.selectionStart;
                    this.oldSelectionEnd = this.selectionEnd;
                } else if (this.hasOwnProperty("oldValue")) {
                    this.value = this.oldValue;
                    this.setSelectionRange(this.oldSelectionStart, this.oldSelectionEnd);
                } else {
                    this.value = "";
                }
            });
        });
    }

    setInputFilter(document.getElementById("cpfCnpjAjax"), function (value) {
        return /^\d*?\d*$/.test(value);
    });
</script>

<p class="breadcrumb-ged">Informe os dados para cadastro de
    cliente</p>

<div id="viewReturn" style="display: none;" class="text-center">
    <br>
    <div id="viewReturnDados">${teste}</div>
    <br>
    <button class="btn btn-default btn-xs" id="voltarListaArq">
        <i class="fa fa-angle-double-left "></i> Voltar para lista
    </button>
    <br> <br> <br>
</div>

<div id="formCadReq">
    <form class="form-horizontal" method="post" id="cadatroClienteAjax"
          action="sistema?page=cliente&action=salvarCadastroAjax">

        <c:if test="${tipoCerdicao}">
            <input type="hidden" name="tipoCertidao" value="tipoCertidao">
        </c:if>


        <!-- <div class="form-group">
            <label class="col-sm-3 control-label"></label>
            <div class="col-sm-6 text-left inputFile">
                <div class="radio">

                    <label> <input type="radio" name="optionsRadios"
                         value="oab"> OAB
                    </label> &nbsp; <label> <input type="radio" name="optionsRadios"
                         value="cpf"> CPF
                    </label> &nbsp; <label> <input type="radio" name="optionsRadios"
                         value="cnpj"> CNPJ
                    </label> &nbsp; <label> <input type="radio" name="optionsRadios"
                         value="cnpj"> CBF/Outros
                    </label>

                </div>
            </div>
        </div> -->


        <div class="form-group">
            <label class="col-sm-3 control-label">Número/Código:</label>
            <div class="col-sm-6">

                <c:choose>
                    <c:when test="${tipoCerdicao}">
                        <input type="number" name="cpfCnpj" class="form-control input-sm"
                               placeholder="Somente números" id="cpfCnpjAjaxCertidao">
                    </c:when>
                    <c:otherwise>
                        <input name="cpfCnpj" class="form-control input-sm"
                               placeholder="Somente números" id="cpfCnpjAjax">
                    </c:otherwise>
                </c:choose>


            </div>
            <div class="checkCpfCnpjAjax" style="display: none;"></div>
        </div>

        <div class="form-group">
            <div class="col-sm-6 col-sm-offset-3">
                <button type="button" id="gerarCpfCnpj"
                        class="btn btn-default btn-sm">Gerar Automático
                </button>
            </div>
        </div>


        <div class="form-group">
            <div class="col-sm-3"></div>
            <div class="col-sm-9 checkCpfCnpj"></div>
        </div>


        <hr>


        <div class="form-group">
            <label class="col-sm-3 control-label">Descrição:</label>
            <div class="col-sm-8">
                <input type="text" style='text-transform: uppercase' name="nome"
                       class="form-control input-sm" id="nomeRazaoReq"
                       placeholder="Nome ou Razão Social ou Nome Fantasia">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-3 control-label">Endereço:</label>
            <div class="col-sm-8">
                <input type="text" style='text-transform: uppercase' name="endereco"
                       class="form-control input-sm" placeholder="Endereço" id="endereco">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-3 control-label">Complemento:</label>
            <div class="col-sm-8">
                <input type="text" style='text-transform: uppercase'
                       name="complemento" class="form-control input-sm"
                       placeholder="Complemento">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-3 control-label">Bairro:</label>
            <div class="col-sm-5">
                <input type="text" style='text-transform: uppercase' name="bairro"
                       class="form-control input-sm" placeholder="Bairro" id="bairro">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-3 control-label">CEP:</label>
            <div class="col-sm-5">
                <input type="text" style='text-transform: uppercase' name="cep"
                       class="form-control input-sm cep" placeholder="CEP" id="cep">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-3 control-label">Estado:</label>
            <div class="col-sm-5">
                <select class="form-control input-sm" name="estado"
                        id="selectCidade">
                    <option value="">--</option>
                    <c:forEach var="estado" items="${listaEstado}">
                        <option value="${estado.idEstado}">${estado.nomeEstado}</option>
                    </c:forEach>
                </select>
            </div>
        </div>
        <div class="form-group">
            <label class="col-sm-3 control-label">Cidade:</label>
            <div class="col-sm-5">
                <select class="form-control input-sm" name="cidade" id="cidade">
                    <option value="">--</option>
                </select>
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-3 control-label">Telefone:</label>
            <div class="col-sm-5">
                <input type="text" style='text-transform: uppercase' name="telefone"
                       class="form-control input-sm celular" placeholder="Telefone">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-3 control-label">Email:</label>
            <div class="col-sm-8">
                <input type="text" style='text-transform: lowercase;' name="email"
                       class="form-control input-sm" placeholder="Email">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-3 control-label"></label>
            <div class="col-sm-8">
                <button type="button" class="btn btn-success btn-sm" id="cadReqButton">Cadastrar
                    Cliente
                </button>
            </div>
        </div>

        <div class="modal-footer">
            <button type="button" class="btn btn-default btn-sm" data-dismiss="modal">Fechar</button>
        </div>
        <script>
            document.getElementById('cep').onchange = function () {
                var cep = document.getElementById('cep').value;
                cep = cep.replace('-', "");
                cep = cep.replace('.', "");
                fetch('https://viacep.com.br/ws/' + cep + '/json/')
                    .then(function (response) {
                        return response.json();
                    })
                    .then(function (jsonResponse) {
                        document.getElementById('bairro').value = jsonResponse.bairro;
                        document.getElementById('endereco').value = jsonResponse.logradouro;
                        console.log(jsonResponse)
                    });
            };
        </script>
    </form>
</div>

  