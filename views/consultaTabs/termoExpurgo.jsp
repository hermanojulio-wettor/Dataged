<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 09/08/2023
  Time: 08:55
  To change this template use File | Settings | File Templates.
--%>
<div role="tabpanel" class="tab-pane fade" id="termoExpurgo">
    <form class="form-horizontal" method="post"
          action="sistema?page=consulta">
        <input type="hidden" name="action" value="consultaTermoExpurgo">
        <br>

        <div class="form-group">
            <label class="col-sm-2 control-label">Local:</label>
            <div class="col-sm-5">
                <select class="form-control input-sm" name="setor">
                    <option value="">--</option>
                    <c:forEach var="slList" items="${setorLocalList}">
                        <option value="${slList.idSL}">${slList.descricao}</option>
                    </c:forEach>
                </select>
            </div>
        </div>


        <div class="form-group">
            <label class="col-sm-2 control-label">Tipo documento:</label>
            <div class="col-sm-5">
                <select class="form-control input-sm" name="tipo">
                    <option value="">--</option>
                    <c:forEach var="tipo" items="${listTipo}">
                        <option value="${tipo.idTipo}">${tipo.descricaoTipo}</option>
                    </c:forEach>
                </select>
            </div>
        </div>


        <hr>
        <div class="col-lg-12 col-md-12 text-center">
            <button class="btn btn-primary" type="submit">
                &nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
            </button>
        </div>
        <br>
        <br>
        <br>
    </form>
</div>