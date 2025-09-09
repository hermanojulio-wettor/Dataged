<%@ page import="dataged.model.AssuntoModel" %><%--
  Created by IntelliJ IDEA.
  User: isaacpinheiro
  Date: 02/06/24
  Time: 14:26
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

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
                        <i class="fa fa-fw fa-inbox"></i> Gerar Anexos <small>modelos</small>
                    </h3>
                </div>
            </div>
            <!-- /.row -->

            <div class="row">
                <div class="">

                    <c:if test="${not empty mensagem}">
                        <div class="alerta animated bounceInRight">
                            <p class="alerta-fechar text-right">×</p>
                            <p class="alerta-mensagem">
                                    ${mensagem}
                            </p>
                        </div>
                    </c:if>
                    <form class="form-horizontal" method="post" id="form-cliente" action="sistema?page=GerarAnexoCon">
                        <input type="hidden" name="action" value="${action}">
                        <input type="hidden" name="registro" value="${dados.id}">
                        <div class="col-sm-12">
                            <p class="breadcrumb-ged">
                                Dados
                            </p>
                            <div class="form-group">
                                <label class="col-sm-2 control-label">Nome:</label>
                                <div class="col-sm-7">
                                    <input type="text" name="nome" value="${dados.nome}"
                                           class="form-control input-sm">
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-sm-2 control-label">Status:</label>
                                <div class="col-sm-3">
                                    <select name="status" class="form-control input-sm">
                                        <option value="1" <c:if test="${dados.status == 1}">selected</c:if>>Ativo
                                        </option>
                                        <option value="0" <c:if test="${dados.status == 0}">selected</c:if>>Inativo
                                        </option>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group">
                                <label class="col-sm-2 control-label">Disponibilizar para assuntos:</label>
                                <div class="col-sm-7">
                                    <c:choose>
                                        <c:when test="${empty assuntos}">
                                            <p class="text-danger">Não há assuntos cadastrados</p>
                                        </c:when>
                                        <c:otherwise>
                                            <select name="disponivelParaAssuntos" multiple="multiple" size="10"
                                                    class="form-control input-sm">
                                                <c:forEach var="assunto" items="${assuntos}">
                                                    <option value="${assunto.idAssunto}"
                                                            <c:if test="${assuntosSelecionados.contains(assunto.idAssunto)}"> selected </c:if>
                                                    >
                                                            ${assunto.descricao}
                                                    </option>
                                                </c:forEach>
                                            </select>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            <p class="breadcrumb-ged">
                                Texto
                            </p>
                            <div class="form-group">
                                <div class="col-sm-12">
                                    <textarea name="modelo">${dados.texto}</textarea>
                                </div>
                            </div>
                            <p class="breadcrumb-ged">
                                Campos de mesclagem
                            </p>

                            <div class="col-sm-12">
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Cliente:</label>
                                        <div class="col-sm-9">
                                            [[CLIENTE]]
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Endereço:</label>
                                        <div class="col-sm-9">
                                            [[ENDERECO]]
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">CNPJ:</label>
                                        <div class="col-sm-9">
                                            [[CNPJ]]
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-6">
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Responsável:</label>
                                        <div class="col-sm-9">
                                            [[RESPONSAVEL]]
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Bairro:</label>
                                        <div class="col-sm-9">
                                            [[BAIRRO]]
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Responsável Cargo:</label>
                                        <div class="col-sm-9">
                                            [[RESPONSAVEL-CARGO]]
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Cidade:</label>
                                        <div class="col-sm-9">
                                            [[CIDADE]]
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Responsável RG:</label>
                                        <div class="col-sm-9">
                                            [[RESPONSAVEL-RG]]
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">UF:</label>
                                        <div class="col-sm-9">
                                            [[UF]]
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Responsável Profissão:</label>
                                        <div class="col-sm-9">
                                            [[RESPONSAVEL-PROFISSAO]]
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Responsável CPF:</label>
                                        <div class="col-sm-9">
                                            [[RESPONSAVEL-CPF]]
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Data Atual:</label>
                                        <div class="col-sm-9">
                                            [[DATA]]
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Data Atual Completa:</label>
                                        <div class="col-sm-9">
                                            [[DATA-COMPLETA]]
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-sm-12">
                                <div class="col-sm-6">
                                    <div class="form-group">
                                        <label class="col-sm-3 control-label">Número Documento Gerado:</label>
                                        <div class="col-sm-9">
                                            [[NUM-DOC-GERADO]]
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-6">
                                </div>
                            </div>
                            <br>
                            <div class="form-group">
                                <div class="col-sm-12 text-right">
                                    <button type="submit" class="btn btn-primary">Salvar</button>
                                    <a href="sistema?page=GerarAnexoCon&action=listagem" class="btn btn-default">Cancelar</a>
                                </div>
                            </div>
                            <br>

                        </div>
                    </form>
                </div>


            </div>
            <!-- /.container-fluid -->

        </div>
        <!-- /#page-wrapper -->

    </div>
    <!-- /#wrapper -->
    <%@ include file="//includes/scriptText.jsp" %>
</body>

</html>

