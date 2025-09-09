<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 09/08/2023
  Time: 08:56
  To change this template use File | Settings | File Templates.
--%>
<div role="tabpanel" class="tab-pane fade" id="transferenciaAcervo">
    <form class="form-horizontal" method="post"
          action="sistema?page=consulta">
        <input type="hidden" name="action" value="transferenciaAcervo">
        <br>
        <div class="form-group">
            <label class="col-sm-2 control-label">Nº DO PROCESSO:</label>
            <div class="col-sm-4">
                <input type="text" name="numero"
                       class="form-control input-sm" placeholder="Processo"
                       value="${processoRedir}">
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