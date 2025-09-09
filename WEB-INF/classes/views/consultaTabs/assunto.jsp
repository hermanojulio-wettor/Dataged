<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 09/08/2023
  Time: 08:55
  To change this template use File | Settings | File Templates.
--%>

<div role="tabpanel" class="tab-pane fade" id="assunto">
    <div class="text-center">
        <br> <br>
        <form class="form-horizontal" method="post"
              action="sistema?page=assunto">
            <input type="hidden" name="action" value="consultar">
            <div class="form-group">
                <label class="col-sm-2 control-label">Descrição:</label>
                <div class="col-sm-4">
                    <input type="text" name="dadoConsulta"
                           class="form-control input-sm"
                           placeholder="Descrição assunto">
                </div>
            </div>
            <br>
            <hr>
            <div class="col-lg-12 col-md-12 text-center">
                <button class="btn btn-primary" type="submit">
                    &nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
                </button>
            </div>
        </form>
        <br> <br>
    </div>
</div>