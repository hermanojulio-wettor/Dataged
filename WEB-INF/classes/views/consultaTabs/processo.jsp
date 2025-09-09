
<div role="tabpanel" class="tab-pane fade in active" id="processo">
    <br>
    <form class="form-horizontal" method="post"
          action="sistema?page=consulta">
        <input type="hidden" name="action" value="consultarProcesso">

        <div class="form-group">
            <label class="col-sm-2 control-label">Período:</label>
            <div class="col-sm-2">
                <input type="text" id="datepicker1"
                       class="form-control input-sm" name="dataIni"
                       placeholder="Início DD/MM/AAAA">
            </div>
            <div class="col-sm-2">
                <input type="text" id="datepicker2"
                       class="form-control input-sm" name="dataFim"
                       placeholder="Fim DD/MM/AAAA">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Local:</label>
            <div class="col-sm-5">
                <select class="form-control input-sm" name="locDes"
                        id="prioridade">
                    <option value="">--</option>
                    <c:forEach var="slList" items="${setorLocalList}">
                        <option value="${slList.idSL}">${slList.descricao}</option>
                    </c:forEach>
                </select>
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Tipo:</label>
            <div class="col-sm-5">
                <select class="form-control input-sm" name="assunto"
                        id="prioridade">
                    <option value="">--</option>
                    <c:forEach var="assunto" items="${assuntoList}">
                        <option value="${assunto.idAssunto}">${assunto.descricao}</option>
                    </c:forEach>
                </select>
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Processo:</label>
            <div class="col-sm-4">
                <input type="text" name="numeroPro"
                       class="form-control input-sm" placeholder="Processo">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Cliente:</label>
            <div class="col-sm-6">
                <input type="text" class="form-control input-sm consultbox"
                       name="cliente" placeholder="Digite o nome do cliente">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Conteúdo OBS:</label>
            <div class="col-sm-6">
                <input type="text" name="texto" class="form-control input-sm"
                       placeholder="Conteúdo da Observação">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Organizador:</label>
            <div class="col-sm-5">
                <select class="form-control input-sm" name="organizador">
                    <option value="">--</option>
                    <c:forEach var="list" items="${usuList}">
                        <option value="${list.idUsuario}">${list.usuario}</option>
                    </c:forEach>
                </select>
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Conteúdo OCR:</label>
            <div class="col-sm-6">
                <input type="text" name="textoOcr"
                       class="form-control input-sm"
                       placeholder="Conteúdo OCR de documento">
            </div>
        </div>

        <div class="form-group">
            <label class="col-sm-2 control-label">Status:</label>
            <div class="col-sm-2">
                <select class="form-control input-sm" name="status"
                        id="prioridade">
                    <option value="99">--Todos--</option>
                    <option value="0">Aberto</option>
                    <option value="2">Arquivado</option>
                    <option value="9">Arquivo Permanente</option>
                    <option value="1">Em andamento</option>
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