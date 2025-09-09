<br>
<p class="breadcrumb-ged">Chat-Processo</p>
<div class="container-fluid">
	<table class="table table-striped table-hover" style="width: 100%; border-collapse: collapse;">
    <tbody id="chatTable" action="#">
        <tr>
            <td align="center" style="padding: 0;">
                <table class="chat-table" style="width: 95%; border-collapse: separate; border-spacing: 15px 10px; margin: 20px 0; font-family: Arial, sans-serif;">
                    <thead>
                        <tr style="background-color: #f2f2f2;">
                            <th style="padding: 12px; text-align: left; border-bottom: 2px solid #ddd; width: 20%; min-width: 150px;">USUÁRIO</th>
                            <th style="padding: 12px; text-align: left; border-bottom: 2px solid #ddd; width: 60%; min-width: 300px;">MENSAGEM</th>
                            <th style="padding: 12px; text-align: left; border-bottom: 2px solid #ddd; width: 20%; min-width: 150px;">DATA</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="chat" items="${chats}">
                            <tr style="border-bottom: 1px solid #eee;">
                                <td style="padding: 12px; vertical-align: top;"><i>${chat.nomeUsuario}</i></td>
                                <td style="padding: 12px; vertical-align: top; word-wrap: break-word; max-width: 600px;"><i>${chat.texto}</i></td>
                                 <td style="padding: 12px; vertical-align: top; white-space: nowrap;">
                                    <i>
                                        <fmt:parseDate value="${chat.data}" pattern="yyyy-MM-dd'T'HH:mm:ss" var="parsedDate"/>
                                        <fmt:formatDate value="${parsedDate}" pattern="dd/MM/yyyy HH:mm"/>
                                    </i>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </td>
        </tr>
    </tbody>
</table>
</div>
<br>
<p class="breadcrumb-ged">Enviar Chat</p>
<div class="container-fluid">
	<form class="form-horizontal" action="#" id="formChat">
		<%--                                    <div class="form-group">--%>
		<%--                                        <label class="control-label col-sm-3" for="assuntoChat">Assunto:</label>--%>
		<%--                                        <div class="col-sm-6">--%>
		<%--                                            <input type="text" class="form-control" id="assuntoChat">--%>
		<%--                                        </div>--%>
		<%--                                    </div>--%>
		<div class="form-group">
			<label class="control-label col-sm-3" for="comentarioChat">Comentario:</label>
			<div class="col-sm-6">
				<textarea id="comentarioChat" class="form-control" cols="50"
					rows="5" required></textarea>
			</div>
		</div>
		<div class="form-group text-center">
			<button class="btn btn-success" type="button" onclick="sendChat();">
				<i class="fa fa-paper-plane" aria-hidden="true"></i> Enviar
			</button>
		</div>
	</form>
	  <input type="hidden" name="action" value="os">
            <input type="hidden" name="cpfCnpj" id="cpfCnpj" value="${dadosCliente.cpfCnpj}">
            <input type="hidden" name="registro" id="registro" value="${dadosProc.numPro}">
            <input type="hidden" name="queryString" id="queryString" value="${queryString}">
            <input type="hidden" name="os"
                   value="${dadosProc.numero}"> <input type="hidden"
                                                       name="assunto"
                                                       value="${dadosProc.codAss}">
</div>
<script>
                                function updateChat() {
                                    const options = { weekday: 'long', year: 'numeric', month: 'short', day: 'numeric' };
                                    $.ajax({
                                        url: "sistema?page=chatprocesso&action=getAllByNumPro",
                                        type: "POST",
                                        data: {
                                            numpro: "${dadosProc.numPro}"
                                        },
                                        success: function (data) {
                                            data = JSON.parse(data);
                                            if (data.result == "success") {
                                            	window.location.reload();
                                            } else{
                                                console.log(data);
                                            }
                                        }
                                    });
                                }

                                function sendChat() {
                                	 window.setTimeout(function() {
                                		 localStorage.setItem("selecionarAbaChat", "true");
                                		 window.location.reload();
                                		 
                                	 }, 500);
                                	
                                    if ($("#formChat").valid()) {
                                        var comentario = $("#comentarioChat").val();
                                        var numPro = "${dadosProc.numPro}";
                                        $.ajax({
                                            url: "sistema?page=workflow&action=chatprocesso",
                                            type: "POST",
                                            data: {
                                                texto: comentario,
                                                numpro: numPro
                                            },
                                            success: function (data) {
                                                data = JSON.parse(data);
                                                if (data.result == "success") {
                                                    alert("Chat enviado com sucesso!");
                                                    $("#comentarioChat").val("");
                                                    updateChat();
                                                } else {
                                                    alert("Erro ao enviar chat!");
                                                }
                                            }
                                        });
                                    }
                                }
                                updateChat();
                            </script>
