<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 26/01/2023
  Time: 09:13
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<html>
  <head>
      <head>
          <%@ include file="//includes/head.jsp" %>
      </head>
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
                            <i class="fa fa-fw fa-inbox"></i> Gerar <small>Conjuntos</small>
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
                        <form method="post" id="formconjuntos" action="sistema?page=conjuntos">
                            <input type="hidden" name="action" value="gerar">
                            <div class="form-group">
                                <label class="col-sm-2 control-label">Gerar:</label>
                                <input type="radio" name="queryid" value="1"> Conjunto 1 |
                                <input type="radio" name="queryid" value="2"> Conjunto 2 |
                                <input type="radio" name="queryid" value="3"> Conjunto 3 |
                                <input type="radio" name="queryid" value="4"> Conjunto 4
                            </div>
                            <div class="form-group">
                                <div class="col-sm-6 col-xs-9">
                                    <button class="btn btn-success" type="button" onclick="updatebtn(this)">Gerar</button>
                                </div>
                            </div>
                        </form>
                    </div>

                </div>

            </div>
            <!-- /.container-fluid -->

        </div>
        <!-- /#page-wrapper -->

    </div>
  <script>

      function updatebtn(bttn){
          bttn.innerHTML = "Gerando...";
          bttn.disabled = true;
          document.getElementById("formconjuntos").submit();
      }
  </script>
  </body>
</html>
