<%@ page language="java" contentType="text/html; charset=iso-8859-1" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<head>
<%@ include file="//includes/head.jsp"%>
</head>

<body>
	<div id="wrapper">

		<%@ include file="//includes/navbar.jsp"%>

		<div id="page-wrapper">

			<div class="container-fluid">


				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							<i class="fa fa-fw fa-inbox"></i> Cliente <small>Atualização</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">

						<c:if test="${not empty mensagem}">
							<div class="alerta animated bounceInRight">
								<p class="alerta-fechar text-right">×</p>
								<p class="alerta-mensagem">
									 ${mensagem}
								</p>
							</div>
						</c:if>

						<div class="col-sm-12">

							<form class="form-horizontal" method="post" id="form-cliente" action="sistema?page=cliente">
								<input type="hidden" name="action" value="atualizar"> <input type="hidden"
									name="registro" value="${dados.idCliente}">
									
								<p class="breadcrumb-ged">Endereços</p>

								<div class="form-group">
									<label class="col-sm-2 control-label">Endereço:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="enderecoC"
											class="form-control input-sm" value="${dados.enderecoC}">
									</div>
									<label class="col-sm-1 control-label">Nº:</label>
									<div class="col-sm-1">
										<input type="text" style='text-transform: uppercase' name="numeroC"
											class="form-control input-sm" value="${dados.numeroC}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Complemento:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="complementoC"
											class="form-control input-sm" value="${dados.complementoC}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Bairro:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="bairroC"
											class="form-control input-sm" value="${dados.bairroC}">
									</div>
									<label class="col-sm-1 control-label">CEP:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="cepC"
											class="form-control input-sm cep" value="${dados.cepC}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-1 control-label">Estado:</label>
									<div class="col-sm-3">
										<select class="form-control input-sm" name="estadoC" id="selectCidade">
											<option value="${dados.estadoCid}">${dados.estadoC}</option>
											<option value="0">--</option>
											<c:forEach var="estado" items="${listaEstado}">
												<option value="${estado.idEstado}">${estado.nomeEstado}</option>
											</c:forEach>
										</select>
									</div>
									<label class="col-sm-1 control-label">Cidade:</label>
									<div class="col-sm-3">
										<select class="form-control input-sm" name="cidadeC" id="cidades">
											<option value="${dados.cidadeCid}">${dados.cidadeC}</option>
											<option value="0">--</option>
										</select>
									</div>
									<label class="col-sm-1 control-label">País:</label>
									<div class="col-sm-3">
										<select class="form-control input-sm" name="cidadeC" id="cidades">
											<option value="${dados.cidadeCid}">${dados.cidadeC}</option>
											<option value="0">--</option>
										</select>
									</div>
								</div>

								<p class="breadcrumb-ged">Sócios / Representantes Legais</p>

								<div class="form-group">
									<label class="col-sm-2 control-label">NOME:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" class="form-control input-sm"value="">
									</div>
									<div class="col-sm-4 checkNome"></div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">CARGO:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cargo" class="form-control input-sm" value="">
									</div>
									<label class="col-sm-2 control-label">DT NASC:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${dt.nasci}">
									</div>
								</div>
								<div class="form-group">
								<label class="col-sm-2 control-label">PROFISSÃO:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${profissao}">
									</div>
									<label class="col-sm-2 control-label">CNPJ/CPF:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${cpf/cnpj}">
									</div>
									<div class="col-sm-4 checkCpfCnpj"></div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">EMAIL:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${email}">
									</div>
									<label class="col-sm-2 control-label">RG/INSC:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${RG/identidade}">
									</div>
									<div class="col-sm-4 checkRG/identidade"></div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">CONTRATO:</label>
									<div class="col-sm-10">
										<input type="radio" id="html" name="fav_language" value="HTML">
										  <label  for="html">SIM</label><br>
										  <input type="radio" id="css" name="fav_language" value="CSS">
										  <label for="css">NÃO</label><br>
									</div>
								</div>
								
								<p class="breadcrumb-ged">Socio 2</p>
								
								<div class="form-group">
									<label class="col-sm-2 control-label">NOME:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" class="form-control input-sm"value="">
									</div>
									<div class="col-sm-4 checkNome"></div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">CARGO:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cargo" class="form-control input-sm" value="">
									</div>
									<label class="col-sm-2 control-label">DT NASC:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${dt.nasci}">
									</div>
								</div>
								<div class="form-group">
								<label class="col-sm-2 control-label">PROFISSÃO:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${profissao}">
									</div>
									<label class="col-sm-2 control-label">CNPJ/CPF:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${cpf/cnpj}">
									</div>
									<div class="col-sm-4 checkCpfCnpj"></div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">EMAIL:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${email}">
									</div>
									<label class="col-sm-2 control-label">RG/INSC:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${RG/identidade}">
									</div>
									<div class="col-sm-4 checkRG/identidade"></div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">CONTRATO:</label>
									<div class="col-sm-10">
										<input type="radio" id="html" name="fav_language" value="HTML">
										  <label  for="html">SIM</label><br>
										  <input type="radio" id="css" name="fav_language" value="CSS">
										  <label for="css">NÃO</label><br>
									</div>
								</div>
								
								<p class="breadcrumb-ged">Para utilização fiscal</p>
								
								<div class="form-group">
									<label class="col-sm-2 control-label">EMITIR NOTA:</label>
									<div class="col-sm-3">
										<select class="form-control input-sm" name="tipoEmpresa">
											<option value="">--</option>
										</select>
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">SUBSTITUTO TRIBUTÁRIO:</label>
									<div class="col-sm-3">
										<select class="form-control input-sm" name="tipoEmpresa">
											<option value="">--</option>
										</select>
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">TIPO TRIBUTAÇÃO:</label>
									<div class="col-sm-3">
										<select class="form-control input-sm" name="tipoEmpresa">
											<option value="">--</option>
										</select>
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">PORCENTUAL ISS:</label>
									<div class="col-sm-3">
										<select class="form-control input-sm" name="tipoEmpresa">
											<option value="">--</option>
										</select>
									</div>
								</div>
								
								<p class="breadcrumb-ged">Bloco de Notas / Anotações / Agenda do Cliente</p>

							<br>

							<div id="loadModelo">
								<textarea name="texto"></textarea>
							</div>
							<br>

								<hr>
								<div class="form-group">
									<div class="col-sm-6 col-xs-9">
										<button class="btn btn-success" type="submit">Atualizar</button>
									</div>
								</div>

								<br>

							</form>
						</div>

					</div>


				</div>
				<!-- /.container-fluid -->

			</div>
			<!-- /#page-wrapper -->

		</div>
		<!-- /#wrapper -->
		
		<div class="modal fade" id="novoContato" tabindex="-1" role="dialog"
     aria-labelledby="myModalLabel">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal"
                        aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
                <h4 class="modal-title" id="myModalLabel">
                    <span class="fa fa-inbox"></span> Novo Contato
                </h4>
            </div>
				<div class="modal-body" id="contatoCadAjax">
					<form class="form-horizontal" method="post" id="form-contato"
						action="sistema?page=contato">
						<input type="hidden" name="action" value="cadastrar">
						<input type="hidden" name="idCliente" value="${dados.idCliente}">
						<div class="form-group">
							<label class="col-sm-2 control-label">Nome:</label>
							<div class="col-sm-10">
								<input type="text" name="nome" class="form-control input-sm">
							</div>
						</div>
						<div class="form-group">
							<label class="col-sm-2 control-label">Cargo/Setor:</label>
							<div class="col-sm-10">
								<input type="text" name="cargo" class="form-control input-sm">
							</div>
						</div>
						<div class="form-group">
							<label class="col-sm-2 control-label">Email:</label>
							<div class="col-sm-10">
								<input type="text" name="email" class="form-control input-sm">
							</div>
						</div>
						<div class="form-group">
							<label class="col-sm-2 control-label">Telefone 1:</label>
							<div class="col-sm-10">
								<input type="text" name="telefone1" class="form-control input-sm">
							</div>
						</div>
						<div class="form-group">
							<label class="col-sm-2 control-label">Telefone 2:</label>
							<div class="col-sm-10">
								<input type="text" name="telefone2" class="form-control input-sm">
							</div>
						</div>
						<div id="msgReturn" style="display:none;">
						</div>
						<div class="form-group">
							<div class="col-sm-6 col-xs-9">
								<button class="btn btn-success" type="submit">Cadastrar</button>
							</div>
						</div>
					</form>
				</div>
			</div>
    </div>
</div>

<%@ include file="//includes/scriptText.jsp"%>

<script type="text/javascript">
document.getElementById('form-contato').addEventListener('submit', function(e) {
	e.preventDefault();
	var form = $(this);
    var actionUrl = form.attr('action');
	$.ajax({
		type: "POST",
        url: actionUrl,
        data: form.serialize(),
        success: function (data) {
        	var msg = document.getElementById('msgReturn');
        	msg.innerHTML = data;
        	msg.style.display = "block";
        }
    });
});
$(document).ready(function() {
	$('#datepicker1').datepicker({
		format : "yyyy-MM-dd",
		todayBtn : "linked",
		language : "pt-BR",
		orientation : "top left",
		autoclose : true,
		todayHighlight : true
	});
});
</script>

</body>

</html>
