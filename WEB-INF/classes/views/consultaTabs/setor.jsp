<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 09/08/2023
  Time: 08:55
  To change this template use File | Settings | File Templates.
--%>
<div role="tabpanel" class="tab-pane fade" id="setor">
    <br>
    <form class="form-horizontal" method="post"
          action="sistema?page=setorLocal">
        <input type="hidden" name="action" value="consultaCompleta">


        <div class="form-group">
            <label class="col-sm-2 control-label">Setor:</label>
            <div class="col-sm-4">
                <input type="text" name="descricao"
                       class="form-control input-sm" placeholder="Setor">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Sigla:</label>
            <div class="col-sm-4">
                <input type="text" name="sigla" class="form-control input-sm"
                       placeholder="Sigla">
            </div>
        </div>


        <div class="form-group">
            <label class="col-sm-2 control-label">Status:</label>
            <div class="col-sm-2">
                <select class="form-control input-sm" name="status"
                        id="prioridade">
                    <option value="99">--Todos--</option>
                    <option value="0">Ativo</option>
                    <option value="1">Inativo</option>
                </select>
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
    <div class="clearfix"></div>
</div>