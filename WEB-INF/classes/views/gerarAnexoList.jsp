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
                        <i class="fa fa-fw fa-inbox"></i> Gerar Anexos <small>Listagem de modelos</small>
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

                    <div class="col-sm-12">

                        <form class="form-horizontal" method="post" action="sistema?page=GerarAnexoCon">
                            <input type="hidden" name="action" value="listagem">

                            <p class="breadcrumb-ged">Consulta simples</p>

                            <div class="form-group">
                                <div class="col-sm-6">
                                    <div class="input-group">
                                        <input type="text" class="form-control" name="searchQuery"
                                               placeholder="Nome / Texto"> <span
                                            class="input-group-btn">
												<button class="btn btn-default" type="submit">
													&nbsp;<i class="fa fa-search"></i>&nbsp;
												</button>
											</span>
                                    </div>
                                </div>

                                <div class="col-sm-4 pull-right text-right">
                                    <a href="sistema?page=GerarAnexoCon&action=cadastrarVisao" class="btn btn-default">
                                        Cadastrar </a>
                                </div>
                            </div>
                        </form>

                        <p class="breadcrumb-ged">
                            Listagem <span class="pull-right">Total de registros: ${dadosList.size()}</span>
                        </p>

                        <c:choose>
                            <c:when test="${empty dadosList}">
                                <div class="text-center">
                                    <i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br> Nenhum resultado
                                    encontrado para a pesquisa realizada!
                                </div>
                            </c:when>
                            <c:otherwise>

                                <table class="table table-striped table-hover">
                                    <thead>
                                    <tr>
                                        <th>Tipo</th>
                                        <th>Liberado para</th>
                                        <th class="col-sm-1 text-center">Status</th>
                                        <th class="col-sm-1 text-center">Ação</th>
                                    </tr>
                                    </thead>
                                    <tbody>

                                    <c:forEach var="dados" items="${dadosList}">
                                        <tr>
                                            <td>${dados.nome}</td>
                                            <td>${dados.disponivelParaAssuntos}</td>
                                            <td class="col-sm-1 text-center"><c:choose>
                                                <c:when test="${dados.status == 1}">
                                                    <p class="label label-success">Ativo</p>
                                                </c:when>
                                                <c:when test="${dados.status == 0}">
                                                    <p class="label label-danger">Inativo</p>
                                                </c:when>
                                            </c:choose></td>
                                            <td class="col-sm-1 text-center">
                                                <div class="btn-group">
                                                    <button type="button" class="btn btn-default btn-xs dropdown-toggle"
                                                            data-toggle="dropdown">
                                                        &nbsp<i class="fa fa-bars"></i>&nbsp
                                                    </button>
                                                    <ul class="dropdown-menu">
                                                        <li>
                                                            <form action="sistema?page=GerarAnexoCon" method="post">
                                                                <input type="hidden" name="action" value="alterarVisao">
                                                                <input type="hidden"
                                                                       name="registro" value="${dados.id}">
                                                                <button class="btn btn-default btn-sm btn-block btn-menu"
                                                                        type="submit"
                                                                        data-placement="top" data-hover="tooltip"
                                                                        title="Editar: ${dados.nome}">
                                                                    <i class="fa fa-pencil-square-o"></i> Editar
                                                                </button>
                                                            </form>
                                                        </li>
                                                        <li>
                                                            <button class="btn btn-default btn-sm btn-block btn-menu"
                                                                    type="button"
                                                                    onclick="confirmar.deletar(${dados.id}, '${dados.nome}')"
                                                                    data-placement="top" data-hover="tooltip"
                                                                    title="Excluir: ${dados.nome}">
                                                                <i class="fa fa-trash-o"></i> Excluir
                                                            </button>
                                                        </li>
                                                        <li>
                                                            <button class="btn btn-default btn-sm btn-block btn-menu"
                                                                    type="button"
                                                                    onclick="confirmar.mudarStatus(${dados.id}, '${dados.nome}')"
                                                                    data-placement="top" data-hover="tooltip"
                                                                    title="Alterar Status de ${dados.nome}">
                                                                <i class="fa fa-eye"></i> Alterar Status
                                                            </button>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>

                                    </tbody>
                                </table>
                            </c:otherwise>
                        </c:choose>
                        <br>

                    </div>

                </div>


            </div>
            <!-- /.container-fluid -->

        </div>
        <!-- /#page-wrapper -->

    </div>
    <!-- /#wrapper -->

    <script type="text/javascript" src="web-files-new/js-pages/gerarAnexoList.js" charset="UTF-8"></script>
</body>

</html>
