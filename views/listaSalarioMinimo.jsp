<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8" %>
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
                        <i class="fa fa-fw fa-money"></i> Salario Minimo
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

                    <p class="breadcrumb-ged">Listagem || <button class="btn btn-xs btn-default" data-toggle="modal" data-target="#myModal">Adicionar</button></p>
                    <table class="table table-striped table-hover">
                        <thead>
                        <tr>
                            <th class="col-sm-1 text-center">#</th>
                            <th>Data</th>
                            <th class="col-sm-5">Fundamento Legal</th>
                            <th class="col-sm-1 text-center">Valor</th>
                            <th class="col-sm-1 text-center">Ação</th>
                        </tr>
                        </thead>
                        <tbody>

                        <c:forEach var="dados" items="${salariosMinimos}">
                            <tr>
                                <td class="col-sm-1 text-center">${dados.id}</td>
                                <td>
                                    <fmt:formatDate value="${dados.dataCadastro}" pattern="dd/MM/yyyy"/>
                                </td>
                                <td>${dados.fundamentoLegal}</td>
                                <td>
                                    <fmt:formatNumber value="${dados.valor}" type="currency" currencySymbol="R$"/>
                                </td>
                                <td class="col-sm-1 text-center">
                                    <div class="btn-group">
                                        <button type="button" class="btn btn-default btn-xs dropdown-toggle"
                                                data-toggle="dropdown">
                                            &nbsp<i class="fa fa-bars"></i>&nbsp
                                        </button>

                                        <ul class="dropdown-menu">
                                            <li>
                                                <form action="sistema?page=salarioMinimo">
                                                    <input type="hidden" name="page" value="salarioMinimo">
                                                    <input type="hidden" name="action" value="edit">
                                                    <input type="hidden" name="id" value="${dados.id}">
                                                    <button class="btn btn-default btn-sm btn-block btn-menu"
                                                            type="submit"
                                                            data-placement="top" data-hover="tooltip"
                                                            title="Editar valor do salario minimo"
                                                            data-value="${dados.id}">
                                                        <i class="fa fa-pencil"></i> Editar
                                                    </button>
                                                </form>
                                            </li>
                                            <li>
                                                <form action="sistema">
                                                    <input type="hidden" name="page" value="salarioMinimo">
                                                    <input type="hidden" name="action" value="delete">
                                                    <input type="hidden" name="id" value="${dados.id}">
                                                    <button class="btn btn-default btn-sm btn-block btn-menu"
                                                            type="submit"
                                                            data-placement="top" data-hover="tooltip"
                                                            title="Excluir" data-value="${dados.id}">
                                                        <i class="fa fa-trash"></i> Excluir
                                                    </button>
                                                </form>
                                            </li>


                                        </ul>
                                    </div>
                                </td>
                            </tr>

                        </c:forEach>

                        </tbody>
                    </table>
                    <br>

                </div>

            </div>


        </div>
        <!-- /.container-fluid -->

    </div>
    <!-- /#page-wrapper -->

</div>
<!-- /#wrapper -->
<script type="text/javascript">
    $(document).ready(function () {
        <c:if test="${action eq 'update'}">
        $("#myModal").modal();
        </c:if>
    });

</script>

<form class="form-horizontal" method="post" action="sistema?page=salarioMinimo">
    <!-- Modal -->
    <div class="modal fade bs-example-modal-lg" tabindex="-1" role="dialog"
         aria-labelledby="myLargeModalLabel" id="myModal">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                    <h4 class="modal-title" id="myModalLabel">
                        <c:if test="${action eq 'update'}">
                            Atualização
                        </c:if>
                        <c:if test="${action != 'update'}">
                            Cadastro
                        </c:if> de Salario Minimio
                    </h4>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="action" value="${action}">
                    <input type="hidden" name="id" value="${id}">
                    <div class="form-group form-group-sm">
                        <label for="data" class="col-sm-2 control-label">Data</label>
                        <div class="col-sm-10">

                            <input type="text" class="form-control data" id=data name="data" placeholder="DD/MM/AAAA"
                                   value="<fmt:formatDate value="${data}" pattern="dd/MM/yyyy"/>">
                        </div>
                    </div>
                    <div class="form-group form-group-sm">
                        <label for="fundamentoLegal" class="col-sm-2 control-label">Fundamento Legal</label>
                        <div class="col-sm-10">
                            <input type="text" class="form-control" id=fundamentoLegal name="fundamentoLegal"
                                   value="${fundamentoLegal}">
                        </div>
                    </div>
                    <div class="form-group form-group-sm">
                        <label for="valor" class="col-sm-2 control-label">Valor</label>
                        <div class="col-sm-10">
                            <input type="text" class="form-control" id=valor name="valor"
                                   value="${valor}" required>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-success">
                        <c:if test="${action eq 'update'}">
                            Atualizar
                        </c:if>
                        <c:if test="${action != 'update'}">
                            Cadastrar
                        </c:if>
                    </button>
                    <c:if test="${action eq 'updade'}">
                        <button type="button" class="btn btn-danger">Excluir</button>
                    </c:if>
                    <button type="button" class="btn btn-default" data-dismiss="modal">Fechar</button>
                </div>
            </div>
        </div>
    </div>
</form>

</body>

</html>
