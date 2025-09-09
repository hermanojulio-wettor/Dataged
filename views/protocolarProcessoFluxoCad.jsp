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

    <%@ include file="//includes/navbar.jsp" %>

    <div id="page-wrapper">

        <div class="container-fluid">

            <!-- Page Heading -->
            <div class="row">
                <div class="col-lg-12">
                    <h3 class="page-header">
                        <i class="fa fa-fw fa-inbox"></i><small>Abertura
                        de documento!</small>
                    </h3>
                </div>
            </div>
            <!-- /.row -->


            <div class="row">

                <c:if test="${not empty mensagem}">
                    <div class="alerta animated bounceInRight">
                        <p class="alerta-fechar text-right">×</p>
                        <p class="alerta-mensagem">
                                ${mensagem}
                        </p>
                    </div>
                </c:if>

                <div class="col-sm-12">

                    <form class="form-horizontal" method="post" id="form-processo"
                          action="sistema?page=processo">
                        <input type="hidden" name="action" value="salvarCadastro">

                        <p class="breadcrumb-ged">Dados do processo</p>
                        <div class="form-group">
                            <label class="col-sm-2 control-label">Assunto:</label>
                            <div class="col-sm-5">
                                <select class="form-control input-sm" name="assunto"
                                        id="assunto">
                                    <option value="">--</option>
                                    <c:forEach var="assunto" items="${assuntoList}">
                                        <c:choose>
                                            <c:when test="${assunto.idAssunto==182}">

                                                <option selected="selected"
                                                        value="${assunto.idAssunto}">${assunto.descricao}</option>

                                            </c:when>
                                            <c:otherwise>

                                                <option value="${assunto.idAssunto}">${assunto.descricao}</option>

                                            </c:otherwise>
                                        </c:choose>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                        <label class="col-sm-2 control-label">Número:</label>        
								       <div class="col-sm-2">Geração Automática
									<%-- <input type="text" style='text-transform: uppercase'
										style='text-transform:uppercase' name="numeroProView"
										class="form-control input-sm" value="${protocolo}"
										id="processoCheckAjax" disabled>
									<input type="hidden" name="numeroPro" value="${protocolo}"> --%>
								</div>
<!--                             <label class="col-sm-2 control-label">Número:</label> -->
<!--                             <div class="col-sm-3"> -->
<!--                                 <input type="text" style='text-transform: uppercase' -->
<!--                                        style='text-transform: uppercase' name="numeroPro" -->
<!--                                        class="form-control input-sm" placeholder="Número" -->
<!--                                        id="processoCheckAjax" autofocus> -->
<!--                             </div> -->

                            <div class="col-sm-4 checkProcess"
                                 style="display: none; padding-top: 7px;"></div>

                        </div>

                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Orgão Destino:</label>
                            <div class="col-sm-5">
                                <input type="text" class="form-control input-sm"
                                    value="${usuarioSessao.descGrupo}" disabled>
                            </div>
                        </div> --%>
                        <div class="form-group">
                            <label class="col-sm-2 control-label">Local Destino:</label>
                            <div class="col-sm-5">
                                <select class="form-control input-sm" name="locDes" id="locais">
                                    <option value="">--</option>
                                    <c:forEach var="slList" items="${setorLocalList}">
                                        <c:choose>
                                            <c:when test="${slList.idSL==150}">

                                                <option selected="selected"
                                                        value="${slList.idSL}">${slList.descricao}</option>

                                            </c:when>
                                            <c:otherwise>

                                                <option value="${slList.idSL}">${slList.descricao}</option>

                                            </c:otherwise>
                                        </c:choose>

                                    </c:forEach>
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">INPI:</label>
                            <div class="col-sm-3">
                                <input type="text" style='text-transform: uppercase'
                                       style='text-transform:uppercase' name="protocolo"
                                       class="form-control input-sm" value="">
                            </div>
                        </div>
                        <div class="form-group">
                            <c:choose>
                                <c:when test="${usuarioSessao.orgaoEmpresa==53}">
                                    <label class="col-sm-2 control-label">Data emissão:</label>
                                </c:when>
                                <c:otherwise>
                                    <label class="col-sm-2 control-label">Data abertura:</label>
                                </c:otherwise>
                            </c:choose>
                            <div class="col-sm-2">
                                <input type="text"
                                       class="form-control input-sm data" name="dataIni" value="${dataHoje}"
                                       placeholder="DD/MM/AAAA">
                            </div>
                            <c:choose>
                                <c:when test="${usuarioSessao.orgaoEmpresa==53}">
                                    <label class="col-sm-2 control-label">Data vencimento:</label>
                                </c:when>
                                <c:otherwise>
                                    <label class="col-sm-2 control-label">Data conclusão:</label>
                                </c:otherwise>
                            </c:choose>
                            <c:choose>
                                <c:when test="${usuarioSessao.orgaoEmpresa==64}">
                                    <div class="col-sm-2">
                                        <input type="text" class="form-control input-sm data"
                                               name="dataFim" value="${dataHoje}" placeholder="DD/MM/AAAA">
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="col-sm-2">
                                        <input type="text" class="form-control input-sm data"
                                               name="dataFim" placeholder="DD/MM/AAAA">
                                    </div>
                                </c:otherwise>
                            </c:choose>
                            <label class="col-sm-2 control-label">Prioridade:</label>
                            <div class="col-sm-2">
                                <select class="form-control input-sm" name="prioridade"
                                        id="prioridade">
                                    <option value="0">NÃO</option>
                                    <option value="1">SIM</option>
                                </select>
                            </div>
                        </div>


                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Unidade de Negócio:</label>
                            <div class="col-sm-3">
                                <select class="form-control input-sm" name="unidade" id="prioridade">
                                    <option value="">--</option>
                                    <c:forEach var="unidade" items="${unidadeModelList}">
                                        <option value="${unidade.id}">${unidade.descricao}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div> --%>

                        <p class="breadcrumb-ged">Dados do Interessado / Envolvido /
                            Cliente / Entidade</p>

                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label"></label>
                            <div class="col-sm-4 inputFile">
                                <div class="radio">

                                    <c:choose>
                                        <c:when test="${usuarioSessao.orgaoEmpresa==54}">

                                             <label> <input type="radio"
                                        name="optionsRadios" id="radioOAB" value="oab" checked="checked">
                                        OAB
                                    </label>&nbsp;
                                    <label>
                                     <input type="radio" name="optionsRadios"
                                        id="radioCpf" value="cpf"> CPF
                                    </label> &nbsp;
                                    <label> <input type="radio"
                                        name="optionsRadios" id="radioCnpj" value="cnpj">
                                        CNPJ
                                    </label>


                                        </c:when>
                                        <c:otherwise>


                                            <label> <input type="radio"
                                        name="optionsRadios" id="radioOAB" value="oab">
                                        OAB
                                    </label>&nbsp;
                                    <label>
                                     <input type="radio" name="optionsRadios"
                                        id="radioCpf" value="cpf"> CPF
                                    </label> &nbsp;
                                    <label> <input type="radio"
                                        name="optionsRadios" id="radioCnpj" checked="checked" value="cnpj">
                                        CNPJ
                                    </label>&nbsp;
                                    <label> <input type="radio"
                                        name="optionsRadios" id="radioCIA" value="cia">
                                        CIA
                                    </label>


                                        </c:otherwise>
                                    </c:choose>




                                </div>
                            </div>
                        </div> --%>


                        <div class="form-group">


                            <label class="col-sm-2 control-label">CPF/CNPJ/CIA:</label>


                            <div class="col-sm-3">
                                <c:choose>
                                    <c:when test="${usuarioSessao.orgaoEmpresa==54}">

                                        <input type="text" style='text-transform: uppercase'
                                               name="cpfCnpj" id="cpfCnpj"
                                               class="form-control input-sm"
                                               placeholder="Defina o tipo">


                                    </c:when>
                                    <c:otherwise>

                                        <input type="text" style='text-transform: uppercase'
                                               name="cpfCnpj" id="cpfCnpj"
                                               class="form-control input-sm cnpjMask"
                                               placeholder="Defina o tipo">

                                    </c:otherwise>
                                </c:choose>

                            </div>
                            <div class="col-sm-4">
                                <a class="btn btn-default btn-sm" data-toggle="modal"
                                   data-target="#consultaRequerente"> <span
                                        class="glyphicon glyphicon-search"></span> Pesquisar
                                </a> <a class="btn btn-default btn-sm" data-toggle="modal"
                                        data-target="#novoRequerente" id="clienteCadAjaxButton"> <span
                                    class="glyphicon glyphicon-inbox"></span> Novo
                            </a>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Nome/RazãoSocial:</label>
                            <div class="col-sm-5">
                                <input type="text" style='text-transform: uppercase'
                                       id="nomeRequerente" name="nome" class="form-control input-sm"
                                       placeholder="Confirme CPF/CNPJ acima" disabled> <input
                                    type="hidden" id="nomeRequerenteHidden" name="representante">
                            </div>
                        </div>
                        <div class="form-group">
								<label class="col-sm-2 control-label">Marca:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="marca" name="marca" class="form-control input-sm"
										placeholder="Marca">
									
								</div>
							</div>

<!--                         <br> -->
<!--                         <p class="breadcrumb-ged"> -->
<!--                             Guarda de Espaços &nbsp; | &nbsp; -->
<!--                             <span class="btn btn-default btn-xs" id="showGuarda">Cadastrar Guarda</span> -->
<!--                         </p> -->

<!--                         <div id="guarda" style="display: none;"> -->

<!--                             <div class="form-group"> -->
<!--                                 <label class="col-sm-2 control-label">Galpão:</label> -->
<!--                                 <div class="col-sm-5"> -->
<!--                                     <select class="form-control input-sm" name="galpaoGuarda" -->
<!--                                             id="prioridade"> -->
<!--                                         <option value="">--Selecione--</option> -->
<%--                                         <c:forEach var="galpao" items="${galpaoList}"> --%>
<%--                                             <c:choose> --%>
<%--                                                 <c:when test="${usuarioSessao.orgaoEmpresa==49}"> --%>
<%--                                                     <c:if test="${galpao.id==4}"> --%>
<%--                                                         <option value="${galpao.codigo}" --%>
<%--                                                                 selected="selected">${galpao.descricao}</option> --%>
<%--                                                     </c:if> --%>
<%--                                                     <c:if test="${galpao.id!=4}"> --%>
<%--                                                         <option value="${galpao.codigo}">${galpao.descricao}</option> --%>
<%--                                                     </c:if> --%>
<%--                                                 </c:when> --%>
<%--                                                 <c:otherwise> --%>
<%--                                                     <option value="${galpao.codigo}">${galpao.descricao}</option> --%>
<%--                                                 </c:otherwise> --%>
<%--                                             </c:choose> --%>
<%--                                         </c:forEach> --%>
<!--                                     </select> -->
<!--                                 </div> -->
<!--                             </div> -->
<!--                             <div class="form-group"> -->
<!--                                 <label class="col-sm-2 control-label">Rua:</label> -->
<!--                                 <div class="col-sm-5"> -->
<!--                                     <select class="form-control input-sm" name="ruaGuarda" -->
<!--                                             id="prioridade"> -->
<!--                                         <option value="">--Selecione--</option> -->
<%--                                         <c:forEach var="rua" items="${ruaList}"> --%>
<%--                                             <option value="${rua.codigo}">${rua.descricao}</option> --%>
<%--                                         </c:forEach> --%>
<!--                                     </select> -->
<!--                                 </div> -->
<!--                             </div> -->
<!--                             <div class="form-group"> -->
<!--                                 <label class="col-sm-2 control-label">Bloco:</label> -->
<!--                                 <div class="col-sm-5"> -->
<!--                                     <select class="form-control input-sm" name="blocoGuarda" -->
<!--                                             id="prioridade"> -->
<!--                                         <option value="">--Selecione--</option> -->
<%--                                         <c:forEach var="bloco" items="${blocoList}"> --%>
<%--                                             <option value="${bloco.codigo}">${bloco.descricao}</option> --%>
<%--                                         </c:forEach> --%>
<!--                                     </select> -->
<!--                                 </div> -->
<!--                             </div> -->

<!--                             <div class="form-group"> -->
<!--                                 <label class="col-sm-2 control-label">Andar:</label> -->
<!--                                 <div class="col-sm-5"> -->
<!--                                     <select class="form-control input-sm" name="andarGuarda" -->
<!--                                             id="prioridade"> -->
<!--                                         <option value="">--Selecione--</option> -->
<%--                                         <c:forEach var="andar" items="${andarList}"> --%>
<%--                                             <option value="${andar.codigo}">${andar.descricao}</option> --%>
<%--                                         </c:forEach> --%>
<!--                                     </select> -->
<!--                                 </div> -->
<!--                             </div> -->

<!--                             <div class="form-group"> -->
<!--                                 <label class="col-sm-2 control-label">Pilha/Palete:</label> -->
<!--                                 <div class="col-sm-5"> -->
<!--                                     <select class="form-control input-sm" name="paleteGuarda" -->
<!--                                             id="prioridade"> -->
<!--                                         <option value="">--Selecione--</option> -->
<%--                                         <c:forEach var="palete" items="${paleteList}"> --%>
<%--                                             <option value="${palete.codigo}">${palete.descricao}</option> --%>
<%--                                         </c:forEach> --%>
<!--                                     </select> -->
<!--                                 </div> -->
<!--                             </div> -->

<!--                             <div class="form-group"> -->
<!--                                 <label class="col-sm-2 control-label">Caixa:</label> -->
<!--                                 <div class="col-sm-5"> -->
<!--                                     <select class="form-control input-sm" name="caixaGuarda" -->
<!--                                             id="prioridade"> -->
<!--                                         <option value="">--Selecione--</option> -->
<%--                                         <c:forEach var="caixa" items="${caixaList}"> --%>
<%--                                             <option value="${caixa.codigo}">${caixa.descricao}</option> --%>
<%--                                         </c:forEach> --%>
<!--                                     </select> -->
<!--                                 </div> -->
<!--                             </div> -->

<!--                             <div class="form-group"> -->
<!--                                 <label class="col-sm-2 control-label">RFID:</label> -->
<!--                                 <div class="col-sm-3"> -->
<!--                                     <input type="text" style='text-transform: uppercase' -->
<!--                                            style='text-transform:uppercase' name="rfid" -->
<!--                                            class="form-control input-sm" placeholder="rfid"> -->
<!--                                 </div> -->
<!--                             </div> -->

<!--                             <div class="form-group"> -->
<!--                                 <label class="col-sm-2 control-label">Caixa Física:</label> -->
<!--                                 <div class="col-sm-3"> -->
<!--                                     <input type="text" style='text-transform: uppercase' -->
<!--                                            style='text-transform:uppercase' name="caixaFisica" -->
<!--                                            class="form-control input-sm" placeholder="Caixa Física"> -->
<!--                                 </div> -->
<!--                             </div> -->

<!--                             <div class="form-group"> -->
<!--                                 <label class="col-sm-2 control-label">Status Guarda:</label> -->
<!--                                 <div class="col-sm-2"> -->
<!--                                     <select class="form-control input-sm" name="statusGuarda" -->
<!--                                             id="prioridade"> -->
<!--                                         <option value="">--Selecione--</option> -->
<!--                                         <option value="0" selected="selected">Armazenado</option> -->
<!--                                         <option value="1">Em cliente</option> -->
<!--                                         <option value="2">Digitalizado</option> -->
<!--                                         <option value="9">Descartado</option> -->
<!--                                     </select> -->
<!--                                 </div> -->
<!--                             </div> -->

<!--                             <div class="form-group"> -->
<!--                                 <label class="col-sm-2 control-label">Organizador:</label> -->
<!--                                 <div class="col-sm-5"> -->
<!--                                     <select class="form-control input-sm" name="organizador"> -->
<!--                                         <option value="0">--</option> -->
<%--                                         <c:forEach var="list" items="${usuList}"> --%>
<%--                                             <option value="${list.idUsuario}">${list.usuario}</option> --%>
<%--                                         </c:forEach> --%>
<!--                                     </select> -->
<!--                                 </div> -->
<!--                             </div> -->

<!--                         </div> -->
<!--                         <br> -->

                        <p class="breadcrumb-ged">Assunto / Observação / Editor de
                            Texto</p>

                        <br>
                        <div class="form-group">
                            <label class="col-sm-2 control-label">Modelos prontos:</label>
                            <div class="col-sm-5">
                                <select class="form-control input-sm" name="modelos"
                                        id="modelos">
                                    <option value="">--</option>
                                    <c:forEach var="modelos" items="${listModelo}">
                                        <option value="${modelos.id}">${modelos.descricao}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-sm-4">
                                <a class="btn btn-default btn-sm" id="selectModelo"> <span
                                        class="glyphicon glyphicon-copy"></span> Selecionar
                                </a>
                            </div>
                        </div>
                        <br>

                        <div id="loadModelo">
                            <textarea name="texto"></textarea>
                        </div>
                        <br>


                        <p class="breadcrumb-ged">Responsável Origem</p>
                        <%-- <div class="form-group">
                            <label class="col-sm-2 control-label">Órgão:</label>
                            <div class="col-sm-5">
                                <label class="control-label">${usuarioSessao.descGrupo}</label>
                            </div>
                        </div> --%>
                        <div class="form-group">
                            <label class="col-sm-2 control-label">Setor:</label>
                            <div class="col-sm-5">
                                <label class="control-label">${usuarioSessao.descLocal}</label>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-2 control-label">Usuário:</label>
                            <div class="col-sm-5">
                                <label class="control-label">${usuarioSessao.usuario}</label>
                            </div>
                        </div>

                        <hr>
                        <div class="form-group">
                            <div class="col-sm-6 col-xs-9">
                                <button class="btn btn-success" type="submit">Cadastrar
                                    processo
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
                               id="nomeRequerenteConsult" name="clienteModal"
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


<script>
    $(document).on('click', '#showGuarda', function () {


        if ($('#guarda').is(':visible')) {
            $('#guarda').hide();
        } else {
            $('#guarda').show();
        }

    });
</script>
	<c:if test="${usuarioSessao.orgaoEmpresa==109}">
		<script>
			$(document).ready(function() {
				$('#assunto').change(function() {
					$.ajax({
						url : 'ajax',
						data : {
							selectAssunto : $('#assunto').val()
						},
						success : function(dados) {
							$('#locais').html(dados);
						}
					});
				});
			});
		</script>
	</c:if>
	<%@ include file="//includes/scriptText.jsp" %>


</body>

</html>
