<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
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
							<i class="fa fa-fw fa-inbox"></i><small>Cadastro Jurisprudência</small>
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

						<form class="form-horizontal" method="post" id="form-processo-juris"
							action="sistema?page=processo&action=salvarCadastroJurisprudencia" accept-charset="UTF-8" enctype="multipart/form-data">

							
							<c:choose>
								    <c:when test="${usuarioSessao.orgaoEmpresa==53}">
								     	<p class="breadcrumb-ged">Dados do Fornecedor</p>

								    </c:when>								    
								    <c:otherwise>
								       <p class="breadcrumb-ged">Requerente</p>
								        
								    </c:otherwise>
							</c:choose>	
							
							<div class="form-group" style="display: none;">
								<label class="col-sm-2 control-label"></label>
								<div class="col-sm-4 inputFile">
									<div class="radio">
										
										<c:choose>
										    <c:when test="${usuarioSessao.orgaoEmpresa==54}">
										     	
										     	<label> <input type="radio"
											name="optionsRadios" id="radioOAB" value="oab" checked="checked">
											OAB
										</label>&nbsp; 
										<label> 
										 <input type="radio" name="optionsRadios"
											id="radioCpf" value="cpf"> CPF
										</label> &nbsp; 
										<label> <input type="radio"
											name="optionsRadios" id="radioCnpj" value="cnpj">
											CNPJ
										</label>
										     	
										     	  								       
										    </c:when>									    
										    <c:otherwise>
										    
										    	<label> <input type="radio"
											name="optionsRadios" id="radioOAB" value="oab">
											OAB
										</label>&nbsp; 
										<label> 
										 <input type="radio" name="optionsRadios"
											id="radioCpf" value="cpf" > CPF
										</label> &nbsp; 
										<label> <input type="radio"
											name="optionsRadios" id="radioCnpj" value="cnpj" checked="checked">
											CNPJ
										</label>
										    	
										    								        
										    </c:otherwise>
										</c:choose>
			
										
										
									</div>
								</div>
							</div>


							<div class="form-group">
								<label class="col-sm-2 control-label">CPF/CNPJ:</label>
								<div class="col-sm-3">
									<c:choose>
										    <c:when test="${usuarioSessao.orgaoEmpresa==54}">
										     	
														<input type="text" style='text-transform: uppercase'
												name="cpfCnpj" id="cpfCnpj"
												class="form-control input-sm"
												placeholder="Defina o tipo" readonly="readonly">    	
										
										     	
										     	  								       
										    </c:when>									    
										    <c:otherwise>									    
										    	
												    	<input type="text" style='text-transform: uppercase'
												name="cpfCnpj" id="cpfCnpj"
												class="form-control input-sm cpfMask"
												placeholder="Defina o tipo" readonly="readonly">
														    								        
										    </c:otherwise>
										</c:choose>										</div>
								<div class="col-sm-4">
									<a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#consultaRequerente"> <span
										class="glyphicon glyphicon-search"></span> Pesquisar
									</a> 
									<c:if test="${fn:contains(permissoesPerfil, 14)}">
									<a class="btn btn-default btn-sm" data-toggle="modal"
										data-target="#novoRequerente" id="clienteCadAjaxButton"> <span
										class="glyphicon glyphicon-inbox"></span> Novo
									</a>
									</c:if>
									<a class="btn btn-default btn-sm" id="clienteCadLimpar"> <span
                                    	class="glyphicon glyphicon-ban-circle"></span> Limpar
                            		</a>
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Nome/RazãoSocial:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="nomeRequerente" name="nomeRequerente" class="form-control input-sm"
										placeholder="Confirme OAB/CPF/CNPJ acima" readonly>
									<input type="hidden" id="nomeRequerenteHidden" name="representante">
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Marca:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="marca" name="marca" class="form-control input-sm"
										placeholder="Marca">
									
								</div>
								<label class="col-sm-2 control-label">Tipo:</label>
								<div class="col-sm-2">
								    <select class="form-control input-sm" name="tipoEmpresa">
								        <option value="1" ${dados.tipoEmpresa eq 1 ? 'selected' : ''}>Prospect</option>
								        <option value="2" ${dados.tipoEmpresa eq 2 ? 'selected' : ''}>Terceiro</option>
								    </select>
								</div>
<!-- 								<div> -->
<!-- 									<label for="tipo_requerente">Tipo:</label> -->
<!-- 									<select id="tipo_requerente" name="tipo_requerente"> -->
<!--     									<option value="Prospect">Prospect</option> -->
<!--     									<option value="Terceiro">Terceiro</option> -->
<!-- 									</select> -->
<!-- 								</div> -->

							</div>
							

							<br>

							<p class="breadcrumb-ged">Observação / Notas</p>


							<div id="loadModelo">
								<textarea name="texto"></textarea>
							</div>
							<br>
							
							<p class="breadcrumb-ged">Arquivo para upload</p>

                                    <div class="form-group">
                                        <label class="col-sm-2 text-right">Responsável: </label>
                                        <div class="col-sm-5">
                                            <b>${usuarioSessao.usuario}&nbsp</b>
                                        </div>
                                    </div>
                                    

                                    

                                    <div class="form-group">
                                        <label class="col-sm-2 control-label">Tipo/Classe:</label>
                                        <div class="col-sm-5">
                                            <select class="form-control input-sm" name="tipoDoc"
                                                    id="selectSubtipo">
                                                <option value="">--</option>
                                                <c:forEach var="tipo" items="${listTipo}">
                                                    <option value="${tipo.idTipo}">${tipo.idTipo} - ${tipo.descricaoTipo}</option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <label class="col-sm-2 control-label">Subtipo/Subclasse:</label>
                                        <div class="col-sm-5">
                                            <select class="form-control input-sm" name="subTipoDoc"
                                                    id="subtipos">
                                                <option>--</option>
                                            </select>
                                        </div>
                                    </div>
                                   

                                    <div class="form-group">
                                        <label class="col-sm-2 control-label"> <span
                                                class="glyphicon glyphicon-paperclip"></span> Anexar:<br><small style="color: red"><strong>Tamanho m&aacute;ximo permitido ${maxFileSizeView}</strong></small>
                                        </label>
                                        <div class="col-sm-6 inputFile">
                                            <input type="file" id="arquivoUpload" onchange="checkFile();" name="arquivo" multiple required>
                                        </div>
                                        <script>
                                            function checkFile(){
                                                var count=1;
                                                var input = document.getElementById('arquivoUpload');
                                                var files = input.files; // puts all files into an array
                                                // call them as such; files[0].size will get you the file size of the 0th file
                                                for (var x in files) {
                                                    if (files[x].size >= ${maxFileSize}) {
                                                        alert("O arquivo " + files[x].name + " é muito grande! Tamanho máximo permitido: ${maxFileSizeView}");
                                                        $("#arquivoUpload").val("");
                                                        return false;
                                                    }
                                                }

                                            };
                                        </script>
                                    </div>
							
							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-success" type="submit" id="btnFormSubmit">Cadastrar
										Jurisprudência</button>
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




	<!-- Modal -->
	<div class="modal fade" id="consultaRequerente" tabindex="-1"
		role="dialog" aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<i class="fa fa-search"></i> Consulta requerente
					</h4>
				</div>
				<div class="modal-body form-horizontal">

					<div class="form-group">
						<div class="col-sm-12">
							<input type="text" style='text-transform: uppercase'
								id="nomeRequerenteConsult" name="requerenteModal"
								class="form-control input-sm"
								placeholder="Digite o Nome ou Razão Social">
						</div>
					</div>
					<p class="breadcrumb-ged">Resultado</p>
					<div id="conteudoAjaxModal">Digite para carregar os
						requerentes</div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-default btn-sm"
						data-dismiss="modal">Fechar</button>
				</div>
			</div>
		</div>
	</div>

	<div class="modal fade" id="novoRequerente" tabindex="-1" role="dialog"
		aria-labelledby="myModalLabel">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<span class="fa fa-inbox"></span> Novo Requerente
					</h4>
				</div>
				<div class="modal-body" id="clienteCadAjax"></div>
			</div>
		</div>

	</div>

	<%@ include file="//includes/scriptText.jsp"%>

	<script>
	document.getElementById("assunto").addEventListener("change", function(event) {
		var rc = event.target.options[event.target.selectedIndex].dataset.fluxo;
		var modId = event.target.options[event.target.selectedIndex].dataset.modelo;
		if (modId > 0){
			document.getElementById("modelos").value = modId;
		}
		if (rc > 0) {
			document.getElementById("locDes").value = rc;
			getUsers();
			document.getElementById('locDes').disabled = true;
		} else if (rc < 0) {
			document.getElementById("locDes").value = ${usuarioSessao.local};
			document.getElementById('locDes').disabled = true;
		} else {
			getUsers();
			document.getElementById('locDes').disabled = false;
		}
		$('#locDes').selectpicker('refresh');
	});
	
	function getUsers(){
		var valor = document.getElementById("locDes").value;
		$.ajax({
			url : 'ajax',
			data : {
				getListaSetor : valor
			},
			success : function(dados) {
				$('#usuario').empty();
				$('#usuario').html(dados);
				$('#usuario').selectpicker('refresh');
			}
		});
	}
	
	document.getElementById("locDes").addEventListener("change", function(event) {
		var valor = $('#locDes').val().toString();
		$.ajax({
			url : 'ajax',
			type:'POST',
			data : {
				getListaSetor : valor
			},
			success : function(dados) {
				$('#usuario').empty();
				$('#usuario').html(dados);
				$('#usuario').selectpicker('refresh');
			}
		});
	}); 
	
	function DoSubmit(){
		document.getElementById('locDes').disabled = false;
		return true;
	}
	
	$(document).ready(function() {
		$('#clienteCadLimpar').click(function() {

		$('#nomeRequerente').val('');
		$('#nomeRequerenteHidden').val('');
		$('#nomeRequerente-two').val('');
		$('#cpfCnpj').val('');
		$('#cpfCnpj-two').val('');

		});
	});
	
	$('#btnFormSubmit').on('click', function() {
		$('#btnFormSubmit').attr("disabled","disabled");
	    if ($("#form-processo-juris").valid()){
	    	$("#form-processo-juris").submit();
	    } else {
	    	$('#btnFormSubmit').prop("disabled", false);
	    }
	});
	</script>
</body>

</html>