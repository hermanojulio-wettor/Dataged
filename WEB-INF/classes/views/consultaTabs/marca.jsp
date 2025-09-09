<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 09/08/2023
  Time: 08:56
  To change this template use File | Settings | File Templates.
--%>
<div role="tabpanel" class="tab-pane fade" id="marca">
    <div class="text-center">
        <br> <br>
        <form class="form-horizontal" method="post"
              action="sistema?page=processo">
            <input type="hidden" name="action" value="consultarMarca">
            <div class="form-group">
                <label class="col-sm-2 control-label">Descrição:</label>
                <div class="col-sm-4">
                    <input type="text" name="dadoConsulta"
                           class="form-control input-sm"
                           placeholder="Nome Marca">
                </div>
            </div>
            <br>
            <div class="form-group">
                <label class="col-sm-2 control-label" for="tipoConsulta">Tipo de consulta:</label>
                <div class="col-sm-4">
                    <select name="tipoConsulta" id="tipoConsulta" class="form-control input-sm">
                        <option value="1">Pesquisa de Marca</option>
                        <option value="2">Ordem de Servi&ccedil;o</option>
                        <option value="3">Tudo</option>
                    </select>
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