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
		

		<div id="page-wrapper2">

			<div class="container-fluid">

				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12" align="center">
						<h3 style="color: #64a9a3">
							<b>DENÚNCIA VIRTUAL PROCON FORTALEZA</b>
						</h3>
						<h3>						
								<img src="web-files-new/img/logo-procon.png">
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

						<form class="form-horizontal" method="post" id="form-denuncia"
							action="procon">
							<input type="hidden" name="action" value="salvarDenuncia">

							
							<p class="breadcrumb-ged-procon">Dados do Denunciante &nbsp; | &nbsp; <span class="btn btn-default btn-xs" id="showDadosConsumidor">Ativar Denúncia Anônima</span> </p>
							
														
							<div id="dadosConsumidor" style="display: visible;">
								
								<div class="form-group">
									<label class="col-sm-2 control-label">CPF:</label>
									<div class="col-sm-2">
										<input type="text" style='text-transform: uppercase' 
											name="cpfConsumidor" id="cpfConsumidor" class="form-control input-sm"
											placeholder="CPF Consumidor">	 																	
	 								</div>								
								</div>
	
								<div class="form-group">
									<label class="col-sm-2 control-label">Nome:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase'
											id="nomeConsumidor" name="nomeConsumidor" value="" class="form-control input-sm"
											placeholder="Nome" >
									</div>
								</div>						
													
								
									<div class="form-group">
										<label class="col-sm-2 control-label">Endereço:</label>
										<div class="col-sm-5">
											<input type="text" style='text-transform: uppercase' name="enderecoConsumidor"
												class="form-control input-sm" placeholder="Endereço">
										</div>
										<label class="col-sm-1 control-label">Nº:</label>
										<div class="col-sm-1">
											<input type="text" style='text-transform: uppercase' name="numeroConsumidor"
												class="form-control input-sm" placeholder="Nº">
										</div>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">Complemento:</label>
										<div class="col-sm-5">
											<input type="text" style='text-transform: uppercase' name="complementoConsumidor"
												class="form-control input-sm" placeholder="Complemento">
										</div>
									</div>
									<div class="form-group">
										<label class="col-sm-2 control-label">Bairro:</label>
										<div class="col-sm-3">
											<input type="text" style='text-transform: uppercase' name="bairroConsumidor"
												class="form-control input-sm" placeholder="Bairro">
										</div>
										<label class="col-sm-1 control-label">CEP:</label>
										<div class="col-sm-3">
											<input type="text" style='text-transform: uppercase' name="cepConsumidor"
												class="form-control input-sm cep" placeholder="CEP">
										</div>
									</div>					
								
									<div class="form-group">
										<label class="col-sm-2 control-label">Tel. Residencial:</label>
										<div class="col-sm-3">
											<input type="text" style='text-transform: uppercase' name="telefoneConsumidor"
												class="form-control input-sm celular" placeholder="Telefone">
										</div>
										<label class="col-sm-1 control-label">Celular:</label>
										<div class="col-sm-3">
											<input type="text" style='text-transform: uppercase' name="celularConsumidor"
												class="form-control input-sm celular" placeholder="Celular">
										</div>
									</div>
							</div>	
								
								<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: lowercase'
										name="emailConsumidor" value="" class="form-control input-sm"
										placeholder="email">										
								</div>
							</div>				
							
							
							<p class="breadcrumb-ged-procon">Dados da Denúncia</p>			
							
							<div class="form-group">
							<label class="col-sm-2 control-label">Protocolo:</label>
								<div class="col-sm-2">
									<label class="control-label">Geração Automática</label>
								</div>
							</div>
							
							<div class="form-group">
							<label class="col-sm-2 control-label">Data Abertura:</label>
								<div class="col-sm-5">
									<label class="control-label">${dataHoje}</label>									
								</div>
							</div>						
							
							<div class="form-group">
								<label class="col-sm-2 control-label">Motivo:</label>
								<div class="col-sm-5">
									<select class="form-control input-sm selectpicker" data-live-search="true" name="motivoDenuncia">
										<option value="">--Selecione--</option>
										<c:forEach var="motivo" items="${motivoList}">
											<option value="${motivo.id}">${motivo.descricao}</option>
										</c:forEach>
									</select>
								</div>
							</div>	
							<br/>
							<div class="form-group">
								<label class="col-sm-2 control-label">Dias de ocorrência:</label>
								<div class="col-sm-4">
									<input type="text" style='text-transform: uppercase'
										id="denunciado" name="diasOcorrenciaDenuncia" value="" class="form-control input-sm"
										placeholder="Dias de ocorrência" >
								</div>
													
								<label class="col-sm-2 control-label">Hora da vistoria:</label>
								<div class="col-sm-1">
									<select class="form-control input-sm" name="horaVistoriaDenuncia">
										<option value="DIA">DIA</option>										
										<option value="NOITE">NOITE</option>
									</select>
								</div>
							</div>	
							
							
							

							<div class="form-group">
								<label class="col-sm-2 control-label">Denunciado:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										id="nomeDenunciado" name="nomeDenunciado" value="" class="form-control input-sm"
										placeholder="DENUNCIADO" >
								</div>
							</div>
							
								<div class="form-group">
									<label class="col-sm-2 control-label">Endereço:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="enderecoDenunciado"
											class="form-control input-sm" placeholder="Endereço">
									</div>
									<label class="col-sm-1 control-label">Nº:</label>
									<div class="col-sm-1">
										<input type="text" style='text-transform: uppercase' name="numeroEnderecoDenunciado"
											class="form-control input-sm" placeholder="Nº">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Ponto de Referência:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' name="pontoReferenciaDenunciado"
											class="form-control input-sm" placeholder="Complemento">
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Bairro:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="bairroDenunciado"
											class="form-control input-sm" placeholder="Bairro">
									</div>
									<label class="col-sm-1 control-label">CEP:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' name="cepDenunciado"
											class="form-control input-sm cep" placeholder="CEP">
									</div>
								</div>		
							
																										
							<br>

							<p class="breadcrumb-ged-procon">Descrição da Denúncia</p>

													
							<div id="loadModelo">
								<textarea name="texto"></textarea>
								<div align="right"><b id="charcount">500</b> caracteres restantes</div>
																
							</div>
							<br>
							
							<div class="form-group">								
								<label class="col-sm-0 control-label">									 
								</label>
								<div class="col-sm-12">
								<input name="confirmaDenuncia" id="confirmaDenuncia" type="checkbox" value="checkbox" required="required" /> 
								<span><b>DECLARO SOB OS AUSPÍCIOS DO ART. 340 DO CÓDIGO PENAL QUE AS INFORMAÇÕES PRESTADAS SÃO VERDADEIRAS.</b></span>
								</div>								
							</div>								   
							
							<div class="form-group">								
								<label class="col-sm-0 control-label">									 
								</label>
								<div class="col-sm-12">								 
								<span style="color: red"><b>ATENÇÃO! POR MOTIVO DE SEGURANÇA E PARA EVITAR FRAUDES SEU (IP) ESTÁ SENDO ARMAZENADO JUNTO COM A DENÚNCIA.</b></span>
								</div>								
							</div>
							
							<hr>
							<div class="form-group">
								<div class="col-sm-6 col-xs-9">
									<button class="btn btn-primary" style="color: #fff; font-weight: bold;" type="submit" id="enviarDenuncia" >Próximo
										</button>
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

	<%@ include file="//includes/scriptText.jsp"%>


	<script type="text/javascript">
	
		$(document).on('click', '#showDadosConsumidor', function() {

			if ($('#dadosConsumidor').is(':visible')) {
				$('#dadosConsumidor').hide();
				$('#showDadosConsumidor').text("Desativar Denúncia Anônima");
			} else {
				$('#dadosConsumidor').show();
				$('#showDadosConsumidor').text("Ativar Denúncia Anônima");
			}

		});

		$(document).ready(function() {

			$("#cpfConsumidor").bind("keyup blur focus", function(e) {
				e.preventDefault();
				var expre = /[^\d]/g;
				$(this).val($(this).val().replace(expre, ''));
			});

		});	
		
		tinymce.init({

			selector : "textarea",
		    setup : function(ed) {

		        var limit = 500;

		        ed.on("KeyUp", function(ed,evt) {
		var chars = (tinymce.activeEditor.getContent()).replace(/<[^>]*>/ig, '').replace(/<\/[^>]*>/ig, '').replace(/&nbsp;|&#160;/gi, '').replace(/\s+/ig, '').trim().length;		

		            var charcount = document.getElementById('charcount');

		             if (chars <= limit)charcount.innerHTML =  limit-chars;
		             if (chars >= limit){		           
		                 alert('Você atingiu o limite de caracteres.');
		                 e.preventDefault();
		            }
		        });
		        ed.on("KeyDown", function(ed,evt) {
		var chars = (tinymce.activeEditor.getContent()).replace(/<[^>]*>/ig, '').replace(/<\/[^>]*>/ig, '').replace(/&nbsp;|&#160;/gi, '').replace(/\s+/ig, '').trim().length;
		            var charcount = document.getElementById('charcount');
		            if(chars <= limit)charcount.innerHTML =  limit-chars;
		            if(chars >= limit){		            	 
		                 alert('Você atingiu o limite de caracteres.');
		                 e.preventDefault();
		            }
		        });
		   }
		});
	</script>

</body>

</html>
