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
								<input type="hidden" name="action" value="cobranca"> <input type="hidden"
									name="registro" value="${dados.idCliente}">
									<button>cobranca</button>
</form>
<form class="form-horizontal" method="post" id="form-cliente" action="sistema?page=cliente">
								<input type="hidden" name="action" value="inpi"> <input type="hidden"
									name="registro" value="${dados.idCliente}">
									<button>INPI</button>
</form>
							<form class="form-horizontal" method="post" id="form-cliente" action="sistema?page=cliente">
								<input type="hidden" name="action" value="atualizar"> <input type="hidden"
									name="registro" value="${dados.idCliente}">

								<p class="breadcrumb-ged">Dados cadastrais</p>

								<div class="form-group">
									<label class="col-sm-2 control-label">STATUS:</label>
									<div class="col-sm-10">
										<div class="onoffswitch">
											<c:choose>
												<c:when test="${dados.status eq 1}">
													<input type="checkbox" name="status" CHECKED class="onoffswitch-checkbox"
														id="myonoffswitch">
												</c:when>
												<c:when test="${dados.status eq 0}">
													<input type="checkbox" name="status" class="onoffswitch-checkbox" id="myonoffswitch">
												</c:when>
											</c:choose>
											<label class="onoffswitch-label" for="myonoffswitch"> <span
												class="onoffswitch-inner"></span> <span class="onoffswitch-switch"></span>
											</label>
										</div>
									</div>
								</div>

								<div class="form-group">
									<label class="col-sm-2 control-label">CNPJ/CPF/Nº INPI:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpjAjax" class="form-control input-sm checkCpfCnpjAjax"
											value="${dados.cpfCnpj}">
									</div>
									<div class="col-sm-4 checkCpfCnpj"></div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">RG/Inscrição:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="rgInscricao" class="form-control input-sm" value="${dados.rgInscricao}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Tipo de Empresa:</label>
									<div class="col-sm-3">
										<select class="form-control input-sm" name="tipoEmpresa">
											<option value="">--</option>
											<option value="PF">PF</option>
											<option value="MEI">MEI</option>
											<option value="ME">ME</option>
											<option value="EPP">EPP</option>
											<option value="LTDA-ME">LTDA-ME</option>
											<option value="LTDA-EPP">LTDA-EPP</option>
											<option value="SS">SS</option>
											<option value="SA">SA</option>
											<option value="SC">SC</option>
											<option value="ENTIDADE SEM FINS LUCRATIVOS">ENTIDADE SEM FINS LUCRATIVOS</option>
										</select>
									</div>
								</div>
								
								<p class="breadcrumb-ged">Consultores</p>
								
								<div class="form-group">
									<label class="col-sm-2 control-label">Assistente/Agente:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="assistente" class="form-control input-sm" value="${dados.assistente}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Cliente</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="nome" class="form-control input-sm" value="${dados.nome}">
									</div>
									<label class="col-sm-1 control-label">Sexo:</label>
									<div class="col-sm-2">
										<select class="form-control input-sm" name="sexo" id="prioridade">
											<c:choose>
												<c:when test="${dados.sexo eq 'M'}">
													<option value="M">Masculino</option>
												</c:when>
												<c:when test="${dados.sexo eq 'F'}">
													<option value="F">Feminino</option>
												</c:when>
											</c:choose>
											<option value="">--</option>
											<option value="M">Masculino</option>
											<option value="F">Feminino</option>
										</select>
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Fund/Nasc:</label>
									<div class="col-sm-5">
										<input type="text" name="fundacao" id="datepicker1"
										class="form-control input-sm" value="${dados.fundacao}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Razão Social:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="razaoSocial"
											class="form-control input-sm" value="${dados.razaoSocial}">
									</div>
								</div>
								<%-- <div class="form-group">
									<label class="col-sm-2 control-label">Nome fantasia:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="nomeFantasia"
											class="form-control input-sm" value="${dados.nomeFantasia}">
									</div>
								</div>
								<hr>

								<p class="breadcrumb-ged">Endereços</p> --%>

								<p class="page-header header-inter">Endereço</p>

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
									<label class="col-sm-2 control-label">Estado:</label>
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
								</div>

								<div style="display:none;">
								<p class="page-header header-inter">Endereço Residencial</p>


								<div class="form-group">
									<label class="col-sm-2 control-label">Endereço:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="enderecoR"
											class="form-control input-sm" value="${dados.enderecoR}">
									</div>
									<label class="col-sm-1 control-label">Nº:</label>
									<div class="col-sm-1">
										<input type="text" style='text-transform: uppercase' name="numeroR"
											class="form-control input-sm" value="${dados.numeroR}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Complemento:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="complementoR"
											class="form-control input-sm" value="${dados.complementoR}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Bairro:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="bairroR"
											class="form-control input-sm" value="${dados.bairroR}">
									</div>
									<label class="col-sm-1 control-label">CEP:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="cepR"
											class="form-control input-sm cep" value="${dados.cepC}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Estado:</label>
									<div class="col-sm-3">
										<select class="form-control input-sm" name="estadoR" id="selectCidadeCliente">
											<option value="${dados.estadoRid}">${dados.estadoR}</option>
											<option value="0">--</option>
											<c:forEach var="estado" items="${listaEstado}">
												<option value="${estado.idEstado}">${estado.nomeEstado}</option>
											</c:forEach>
										</select>
									</div>
									<label class="col-sm-1 control-label">Cidade:</label>
									<div class="col-sm-3">
										<select class="form-control input-sm" name="cidadeR" id="cidadesCliente">
											<option value="${dados.cidadeRid}">${dados.cidadeR}</option>
											<option value="0">--</option>
										</select>
									</div>
								</div>
								<hr>
								</div>
								
								<p class="breadcrumb-ged">Atendimento</p>
								
								<div class="form-group">
									<label class="col-sm-2 control-label">Perfil:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="perfilVisita"
											class="form-control input-sm" value="${dados.perfil}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Origem:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="origemVisita"
											class="form-control input-sm" value="${dados.origem}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Segmento Mercadológico:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="segmentoVisita"
											class="form-control input-sm" value="${dados.segmento}">
									</div>
								</div>
								
								<p class="breadcrumb-ged">Telefones</p>
								
								<div class="form-group">
									<label class="col-sm-2 control-label">Tel. Residencial:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="telefoneR"
											class="form-control input-sm celular" value="${dados.telefoneRes}">
									</div>
									<label class="col-sm-2 control-label"><i class="fa fa-whatsapp"></i> WhatsApp:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="whats"
											class="form-control input-sm celular" value="${dados.whatsapp}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Tel. Comercial:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="telefoneC"
											class="form-control input-sm celular" value="${dados.telefoneCom}">
									</div>
									<%-- <label class="col-sm-1 control-label">Celular:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="celular"
											class="form-control input-sm celular" value="${dados.celular}">
									</div> --%>
								</div>
								
								<p class="breadcrumb-ged">Comunicação Eletrônica</p>
								
								<div class="form-group">
									<label class="col-sm-2 control-label">Email para Informações sobre os Registros:</label>
									<div class="col-sm-5">
										<input type="text" name="email" class="form-control input-sm" value="${dados.email}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Email para Informações sobre Pagamentos:</label>
									<div class="col-sm-5">
										<input type="text" name="emailPag" class="form-control input-sm" value="${dados.emailPag}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Email 1:</label>
									<div class="col-sm-5">
										<input type="text" name="email1" class="form-control input-sm" value="${dados.email1}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Email 2:</label>
									<div class="col-sm-5">
										<input type="text" name="email2" class="form-control input-sm" value="${dados.email2}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Site:</label>
									<div class="col-sm-5">
										<input type="text" name="site" class="form-control input-sm" value="${dados.site}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Redes Sociais:</label>
									<div class="col-sm-5">
										<input type="text" name="redesSociais" class="form-control input-sm" value="${dados.redesSociais}">
									</div>
								</div>

								<p class="breadcrumb-ged">Contatos	<a class="btn btn-default btn-sm" data-toggle="modal"
                                        data-target="#novoContato" id="contatoCadA"> Novo </a></p>
								<c:if test="${not empty dados.contatos}">
									<div class="form-group">
										<label class="col-sm-2 control-label">Nome</label>
										<label class="col-sm-2 control-label">E-mail</label>
										<label class="col-sm-2 control-label">Cargo/Setor</label>
										<label class="col-sm-2 control-label">Telefone 1</label>
										<label class="col-sm-2 control-label">Telefone 2</label>
									</div>
								<c:forEach var="contato" items="${dados.contatos}">
									<div class="form-group">
										<label class="col-sm-2 control-label">${contato.nome}</label>
										<label class="col-sm-2 control-label">${contato.email}</label>
										<label class="col-sm-2 control-label">${contato.cargo}</label>
										<label class="col-sm-2 control-label">${contato.telefone1}</label>
										<label class="col-sm-2 control-label">${contato.telefone2}</label>
									</div>
								</c:forEach>
								</c:if>
							<%-- <div class="form-group">
									<label class="col-sm-2 control-label"><i class="fa fa-whatsapp"></i> WhatsApp:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="whats"
											class="form-control input-sm celular" value="${dados.whatsapp}">
									</div>
									<label class="col-sm-1 control-label">SMS:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="sms"
											class="form-control input-sm celular" value="${dados.sms}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Email:</label>
									<div class="col-sm-5">
										<input type="text" name="email" class="form-control input-sm" value="${dados.email}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Site:</label>
									<div class="col-sm-5">
										<input type="text" name="site" class="form-control input-sm" value="${dados.site}">
									</div>
								</div> --%>

								<p class="breadcrumb-ged">Representante Legal</p>

								<div class="form-group">
									<label class="col-sm-2 control-label">Nome:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="nomeResp"
											class="form-control input-sm" value="${dados.nomeRes}">
									</div>
								</div>
								<div class="form-group">
									<%-- <label class="col-sm-2 control-label">Aniversário:</label>
									<div class="col-sm-1">
										<input type="text" style='text-transform: uppercase' name="niverResp"
											class="form-control input-sm" value="${dados.aniversarioRes}">
									</div> --%>
									<label class="col-sm-2 control-label">CPF:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="cpfResp"
											class="form-control input-sm cpfMask" value="${dados.cpfRes}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Profissão:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="profissaoResp"
											class="form-control input-sm" value="${dados.profissaoRes}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Email:</label>
									<div class="col-sm-5">
										<input type="text" name="emailResp" class="form-control input-sm"
											value="${dados.emailRes}">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Cargo:</label>
									<div class="col-sm-5">
										<input type="text" name="cargoResp" class="form-control input-sm"
											value="${dados.cargo}">
									</div>
								</div>
								<%-- <div class="form-group">
									<label class="col-sm-2 control-label">Telefone:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="telefoneResp"
											class="form-control input-sm celular" value="${dados.telRes}">
									</div>
								</div> --%>

								<hr>
								<div class="form-group">
									<div class="col-sm-6 col-xs-9">
										<button class="btn btn-success" type="submit">Atualizar cliente</button>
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
