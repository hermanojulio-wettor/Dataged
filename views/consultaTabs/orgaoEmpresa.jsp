<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 09/08/2023
  Time: 08:55
  To change this template use File | Settings | File Templates.
--%>
<div role="tabpanel" class="tab-pane fade" id="orgaoEmpresa">
    <form class="form-horizontal" method="post"
          action="sistema?page=orgaoEmpresa">
        <input type="hidden" name="action" value="consultaCompleta">
        <br> <br>

        <div class="form-group">
            <label class="col-sm-2 control-label">Órgão/Empresa:</label>
            <div class="col-sm-6">
                <input type="text" name="razaoSocial"
                       class="form-control input-sm"
                       placeholder="Consultar órgão/empresa...">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Nome Fantasia:</label>
            <div class="col-sm-6">
                <input type="text" name="nomeFantasia"
                       class="form-control input-sm" placeholder="Nome Fantasia...">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label"></label>
            <div class="col-sm-4 inputFile">
                <div class="radio">
                    <label> <input type="radio" name="optionsRadios"
                                   id="radioCpf" value="cpf"> CPF
                    </label> &nbsp; <label> <input type="radio"
                                                   name="optionsRadios" id="radioCnpj" value="cnpj">
                    CNPJ
                </label>
                </div>
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">CPF/CNPJ:</label>
            <div class="col-sm-3">
                <input type="text" style='text-transform: uppercase'
                       name="cnpj" id="cnpj" class="form-control input-sm "
                       placeholder="Defina o tipo">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">E-mail:</label>
            <div class="col-sm-5">
                <input type="text" name="email" class="form-control input-sm"
                       placeholder="E-mail">
            </div>
        </div>

        <hr>
        <div class="col-lg-12 col-md-12 text-center">
            <button class="btn btn-primary" type="submit">
                &nbsp;<i class="fa fa-search"></i>&nbsp; Consultar
            </button>
        </div>

    </form>
</div>