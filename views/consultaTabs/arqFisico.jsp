<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 09/08/2023
  Time: 08:55
  To change this template use File | Settings | File Templates.
--%>
<div role="tabpanel" class="tab-pane fade" id="arqFisico">
    <form class="form-horizontal" method="post"
          action="sistema?page=arquivoFisico">
        <input type="hidden" name="action" value="consultaCompleta">
        <br>
        <div class="form-group">

            <label class="col-sm-2 control-label">Período da
                organização:</label>
            <div class="col-sm-2">
                <input type="text" id="datepicker3"
                       class="form-control input-sm" name="dataIni"
                       placeholder="Início DD/MM/AAAA">
            </div>
            <div class="col-sm-2">
                <input type="text" id="datepicker4"
                       class="form-control input-sm" name="dataFim"
                       placeholder="Fim DD/MM/AAAA">
            </div>
        </div>



        <div class="form-group">
            <label class="col-sm-2 control-label">Caixa:</label>
            <div class="col-sm-3">
                <input type="text" name="caixa"
                       style='text-transform: uppercase'
                       class="form-control input-sm" placeholder="Caixa">
            </div>
        </div>
        <div class="form-group">
            <label class="col-sm-2 control-label">Documento:</label>
            <div class="col-sm-5">
                <input type="text" style='text-transform: uppercase'
                       name="documento" class="form-control input-sm"
                       placeholder="Documento">
            </div>
        </div>
        <div class="form-group">
            <label class="col-sm-2 control-label">Rua:</label>
            <div class="col-sm-2">
                <input type="text" style='text-transform: uppercase'
                       name="rua" class="form-control input-sm"
                       placeholder="Rua">
            </div>
        </div>
        <!-- <div class="form-group">
    <label class="col-sm-2 control-label">Organizador:</label>
    <div class="col-sm-5">
        <input type="text" style='text-transform: uppercase'
            name="conferente" class="form-control input-sm"
            placeholder="Conferente">
    </div>
</div>	 -->

        <div class="form-group">
            <label class="col-sm-2 control-label">Organizador:</label>
            <div class="col-sm-5">
                <select class="form-control input-sm" name="conferente">
                    <option value="99">--</option>
                    <c:forEach var="list" items="${usuList}">
                        <option value="${list.idUsuario}">${list.usuario}</option>
                    </c:forEach>
                </select>
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Pilha/Palete:</label>
            <div class="col-sm-3">
                <input type="text" style='text-transform: uppercase'
                       name="palete" class="form-control input-sm"
                       placeholder="Pilha/Palete">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Andar:</label>
            <div class="col-sm-3">
                <input type="text" style='text-transform: uppercase'
                       name="andar" class="form-control input-sm"
                       placeholder="Andar">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Bloco:</label>
            <div class="col-sm-3">
                <input type="text" style='text-transform: uppercase'
                       name="bloco" class="form-control input-sm"
                       placeholder="Bloco">
            </div>
        </div>

        <p class="breadcrumb-ged">Ocorrência</p>
        <textarea name="ocorrencia"></textarea>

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