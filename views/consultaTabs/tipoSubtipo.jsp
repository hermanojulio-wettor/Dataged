<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 09/08/2023
  Time: 08:55
  To change this template use File | Settings | File Templates.
--%>

<div role="tabpanel" class="tab-pane fade" id="tipoSubtipo">
    <div class="text-center">
        <br>
        <form class="form-horizontal" method="post"
              action="sistema?page=tipoSubtipo">
            <input type="hidden" name="action" value="consultar">
            <div class="form-group">
                <label class="col-sm-2 control-label">Tipo / Subtipo:</label>
                <div class="col-sm-4">
                    <input type="text" name="dadoConsulta"
                           class="form-control input-sm" placeholder="Tipo ou SubTipo">
                </div>
            </div>
            <hr>
            <div class="col-lg-12 col-md-12 text-center">
                <button class="btn btn-primary" type="submit">
                    &nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
                </button>
            </div>
        </form>
        <br> <br> <br>
    </div>
</div>