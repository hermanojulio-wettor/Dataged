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
                        <i class="fa fa-fw fa-inbox"></i> Unidade <small>Cadastro</small>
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

                    <form class="form-horizontal" method="post" id="form-assunto" action="sistema?page=unidade">
                        <input type="hidden" name="action" value="salvarCadastro">

                        <p class="breadcrumb-ged">Dados do cadastro</p>

                        <div class="form-group">
                            <label class="col-sm-2 control-label">Descrição:</label>
                            <div class="col-sm-5">
                                <input type="text" name="descricao" class="form-control input-sm">
                            </div>
                        </div>

                        <hr>
                        <div class="form-group">
                            <div class="col-sm-6 col-xs-9">
                                <button class="btn btn-success btn-sm" type="submit">Cadastrar</button>
                            </div>
                        </div>

                    </form>

                    <br>
                </div>

            </div>


        </div>
        <!-- /.container-fluid -->

    </div>
    <!-- /#page-wrapper -->

</div>
<!-- /#wrapper -->


</body>

</html>
