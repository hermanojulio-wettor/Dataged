<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
    <%@ include file="//includes/head.jsp" %>
</head>

<body>

<div id="wrapper">


    <div id="page-wrapper2">

        <div class="container-fluid">

            <!-- Page Heading -->
            <div class="row">
                <div class="col-lg-12">
                    <h3 class="page-header">
                        <!-- <i class="fa fa-gavel"></i> Abertura
                            de Peticionamento Eletrônico - TJDFCE <b
                            class="pull-right">Etapa 1/2</b> -->
                        <img src="web-files-new/img/logo-caapi.png" width=150>
                        <!-- 								<img src="web-files-new/img/logo-tjdfCE.png"> -->
                        <b class="pull-right">Etapa 1/2</b>
                    </h3>
                </div>
            </div>
            <!-- /.row -->


            <div class="row">

                <c:if test="${not empty mensagem}">
                    <div class="alerta animated bounceInRight">
                        <p class="alerta-fechar text-right">×</p>
                        <p class="alerta-mensagem">${mensagem}</p>
                    </div>
                </c:if>

                <c:if test="${not empty mensagemAcompanhamento}">
                    <div class="alerta animated bounceInRight">
                        <p class="alerta-fechar text-right">×</p>
                        <p class="alerta-mensagem">APÓS ALGUNS MINUTOS, VERIFIQUE NO E-MAIL QUE CADASTROU NESSE
                            PETICIONAMENTO, OS DADOS DE ACESSO PARA ACOMPANHAMENTO.</p>
                    </div>
                </c:if>

                <div class="col-sm-12">

                    <form class="form-horizontal" method="post" id="form-peticionamento"
                          action="peticionamentocaapi">
                        <input type="hidden" name="action" value="salvarCadastro">
                        <input type="hidden" name="beneficiario" value="true">

                        <p class="breadcrumb-ged">Dados do documento</p>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Protocolo:</label>
                            <div class="col-sm-2">
                                <label class="control-label">Geração Automática</label>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Assunto:</label>
                            <div class="col-sm-5">
                                <select class="form-control input-sm" name="assunto"
                                        id="prioridade">
                                    <option value="">--Selecione--</option>
                                    <c:forEach var="assunto" items="${assuntoList}">
                                        <option value="${assunto.idAssunto}">${assunto.descricao}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Data Abertura:</label>
                            <div class="col-sm-5">
                                <label class="control-label">${dataHoje}</label>
                            </div>
                        </div>

                        <p class="breadcrumb-ged">Dados do Interessado / Envolvido /
                            Cliente</p>

                        <!-- <div class="form-group">
                            <label class="col-sm-2 control-label"></label>
                            <div class="col-sm-4 inputFile">
                                <div class="radio">
                                     <label> <input type="radio"
                                        name="optionsRadios" id="radioOAB" value="oab">
                                        OAB
                                    </label>&nbsp;
                                    <label>
                                     <input type="radio" name="optionsRadios"
                                        id="radioCpf" value="cpf" checked="checked"> CPF
                                    </label> &nbsp;
                                    <label> <input type="radio"
                                        name="optionsRadios" id="radioCnpj" value="cnpj">
                                        CNPJ
                                    </label>
                                </div>
                            </div>
                        </div> -->


                        <div class="form-group">
                            <label class="col-sm-2 control-label">OAB:</label>
                            <div class="col-sm-3">
                                <input type="number" style='text-transform: uppercase'
                                       name="cpfCnpj" id="cpfCnpjComOrgao" data-orgao="${orgao}" value="${oab}"
                                       class="form-control input-sm"
                                       placeholder="OAB">
                                <font style="color: red">* Somente números</font>
                            </div>
                            <!-- <div class="col-sm-4">
                                <a class="btn btn-default btn-sm" data-toggle="modal"
                                    data-target="#consultaRequerente"> <span
                                    class="glyphicon glyphicon-search"></span> Pesquisar
                                </a> <a class="btn btn-default btn-sm" data-toggle="modal"
                                    data-target="#novoRequerente" id="clienteCadAjaxButton"> <span
                                    class="glyphicon glyphicon-inbox"></span> Novo
                                </a>
                            </div> -->
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Nº de Segurança:</label>
                            <div class="col-sm-10">
                                <input type="text" name="numero_seguranca" value="${numero_seguranca}"
                                       class="form-control input-sm" placeholder="Nº de Segurança"
                                       style="width: 200px;">
                                <font style="color: red">* Este número se encontra no verso da carteira, no canto
                                    superior direito.</font><br>
                                <img src="web-files-new/img/carteiraOAB.jpg" width=300>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Nome:</label>
                            <div class="col-sm-5">
                                <input type="text" style='text-transform: uppercase'
                                       id="nomeRequerente" name="nome" value="${nome}" class="form-control input-sm"
                                       placeholder="NOME"> <input
                                    type="hidden" id="nomeRequerenteHidden" name="representante">
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Endereço:</label>
                            <div class="col-sm-5">
                                <input type="text" name="endereco" value="${endereco}"
                                       class="form-control input-sm" placeholder="Endereço">
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Telefone:</label>
                            <div class="col-sm-2">
                                <input type="text" name="tefefone" value="${tefefone}"
                                       class="form-control input-sm" placeholder="Tefefone">
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Email:</label>
                            <div class="col-sm-5">
                                <input type="text" style='text-transform: lowercase' id="email" name="email"
                                       value="${email}"
                                       class="form-control input-sm" placeholder="Email">
                            </div>
                        </div>


                        <div class="form-group">

                            <script>

                                $(document).ready(function () {
                                    $("#confirmeEmail").focusout(function () {
                                        var email = $("#email").val();
                                        var confirmeEmail = $("#confirmeEmail").val()

                                        if (email != confirmeEmail) {
                                            alert("Emails não conferem")
                                            $("#email").val("");
                                            $("#confirmeEmail").val("")
                                        }
                                    })
                                })

                            </script>

                            <label class="col-sm-2 control-label">Confirme e-mail:</label>
                            <div class="col-sm-5">
                                <input type="text" style='text-transform: lowercase' id="confirmeEmail"
                                       name="confirmeEmail" value="${email}"
                                       class="form-control input-sm" placeholder="Email">
                            </div>
                        </div>


                        <div class="form-group">
                            <label class="col-sm-2 control-label">Tipo sanguíneo:</label>
                            <div class="col-sm-2">
                                <input type="text" name="tipoSanguineo" value="${email}"
                                       class="form-control input-sm" placeholder="Tipo sanguíneo">
                            </div>
                        </div>

                        <br>

                        <p class="breadcrumb-ged">Assunto / Observação / Editor de Texto</p>

                        <br>

                        <div class="form-group">
                            <div class="col-sm-offset-2 col-sm-8">
                                <textarea name="texto"></textarea>
                            </div>
                        </div>

                        <hr>

                        <div class="form-group">

                            <script type="application/javascript">
                                $(document).ready(function () {
                                    $("#enviarPeticionamento").click(function () {
                                        var $btn = $(this);
                                        $btn.button('loading');
                                        $btn.removeAttr('type')
                                        // Then whatever you actually want to do i.e. submit form
                                        // After that has finished, reset the button state using
                                        setTimeout(function () {
                                            $btn.button('reset');
                                            $btn.attr('type','submit')
                                        }, 5000);
                                    });
                                });
                            </script>

                            <div class="col-sm-8 col-sm-offset-2">
                                <button class="btn btn-success" type="submit" data-loading-text="Carregando..."
                                        id="enviarPeticionamento">Próximo
                                </button>
                            </div>
                        </div>

                        <br>
                    </form>
                </div>

            </div>


        </div>
        <!-- /.container-fluid -->

    </div>
    <!-- /#page-wrapper -->

</div>
<!-- /#wrapper -->


<!-- Modal -->
<div class="modal fade" id="consultaRequerente" tabindex="-1"
     role="dialog" aria-labelledby="myModalLabel">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal"
                        aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
                <h4 class="modal-title" id="myModalLabel">
                    <i class="fa fa-search"></i> Consulta requerente
                </h4>
            </div>
            <div class="modal-body form-horizontal">

                <div class="form-group">
                    <div class="col-sm-12">
                        <input type="text" style='text-transform: uppercase'
                               id="nomeRequerenteConsult" name="requerenteModal"
                               class="form-control input-sm"
                               placeholder="Digite o Nome ou Razão Social">
                    </div>
                </div>
                <p class="breadcrumb-ged">Resultado</p>
                <div id="conteudoAjaxModal">Digite para carregar os
                    requerentes
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default btn-sm"
                        data-dismiss="modal">Fechar
                </button>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="novoRequerente" tabindex="-1" role="dialog"
     aria-labelledby="myModalLabel">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal"
                        aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
                <h4 class="modal-title" id="myModalLabel">
                    <span class="fa fa-inbox"></span> Novo Requerente
                </h4>
            </div>
            <div class="modal-body" id="clienteCadAjax"></div>
        </div>
    </div>

</div>

<%@ include file="//includes/scriptText.jsp" %>


<script type="text/javascript">

    $(document).ready(function () {

        $("#cpfCnpj").bind("keyup blur focus", function (e) {
            e.preventDefault();
            var expre = /[^\d]/g;
            $(this).val($(this).val().replace(expre, ''));
        });

    });

    $(document).on('click', '#enviarPeticionamento', function () {

        $loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Carregando...</b>";
        //$("#load").html($loading);
        //$("#enviarPeticionamento").attr("disabled", "disabled");

        //$("#enviarPeticionamento").hide();
        //$("#enviarPeticionamento").fadeIn();
        //$("#enviarPeticionamento").html($loading);


    });
</script>

</body>

</html>
