<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 09/08/2023
  Time: 08:55
  To change this template use File | Settings | File Templates.
--%>

<div role="tabpanel" class="tab-pane fade" id="usuario">
    <div class="text-center">
        <br>
        <form class="form-horizontal" method="post"
              action="sistema?page=usuario">
            <input type="hidden" name="action" value="consultaCompleta">


            <div class="form-group">
                <label class="col-sm-2 control-label">Usuário:</label>
                <div class="col-sm-4">
                    <input type="text" name="usuario"
                           class="form-control input-sm" placeholder="Usuário">
                </div>
            </div>

            <div class="form-group">
                <label class="col-sm-2 control-label">E-mail:</label>
                <div class="col-sm-4">
                    <input type="text" name="email"
                           class="form-control input-sm" placeholder="E-mail">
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