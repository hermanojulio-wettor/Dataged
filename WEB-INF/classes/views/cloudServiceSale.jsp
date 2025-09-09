<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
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

		<div id="page-wrapper2">

			<div class="container-fluid">
					

				<!-- Page Heading -->
				<div class="row">
					<div class="col-lg-12">
						<h3 class="page-header">
							
							Contratação de Solução em Nuvem <small>
								</small><img src="web-files-new/img/login-default.png" width="200" height="40"  />
						</h3>
						
							
						
					</div>
					
					
					
				</div>
				<!-- /.row -->
				
				

				<div class="row">
				
					<c:if test="${not empty mensagemSucesso}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								 ${mensagemSucesso}
							</p>
						</div>
					</c:if>
					<c:if test="${not empty mensagemErro}">
						<div class="alerta animated bounceInRight">
							<p class="alerta-fechar text-right">×</p>
							<p class="alerta-mensagem">
								<i class="fa fa-fw fa-check" style="color: red;"></i>&nbsp&nbsp ${mensagemErro}
							</p>
						</div>
					</c:if>
				

					<div class="col-sm-12">

						<form class="form-horizontal" method="post"
							action="cloudService?action=salvarCadastro&codigoPlano=${codPlan}" id="form-orgaoEmpresa">					
								
							<p class="breadcrumb-ged">Informe seus dados para criar o cadastro</p>						
														
							<div class="form-group">
								<label class="col-sm-2 control-label">Razão Social:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="razaoSocial" class="form-control input-sm"
										placeholder="Razão Social">
								</div>								
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Nome Fantasia:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="nomeFantasia" class="form-control input-sm"
										placeholder="Nome Fantasia">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">CNPJ:</label>
								<div class="col-sm-3">
									<!-- <input type="text" style='text-transform: uppercase'
										id="consultaCnpjOrgao" name="cnpj"
										class="form-control input-sm cnpjMask" placeholder="CNPJ"> -->
									<input type="text" style='text-transform: uppercase'
										name="cnpj"	class="form-control input-sm cnpjMask" placeholder="CNPJ">	
								</div>
								<div class="col-sm-4 checkCpfCnpj"></div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Email:</label>
								<div class="col-sm-5">
									<input type="text" name="email" class="form-control input-sm"
										placeholder="Email">
								</div>
							</div>

							<div class="form-group">
								<label class="col-sm-2 control-label">Telefone:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="telefone" class="form-control input-sm celular"
										placeholder="Fone">
								</div>
							</div>
							
							<p class="breadcrumb-ged">Seu plano escolhido do Dataged nas Nuvens</p>	
												
													
							
							<div class="form-group">								
								<label class="col-sm-2 control-label"><i class="fa fa-fw fa-2x fa-retweet"></i></label>
								<div class="col-sm-3">
								 	<h5>Workflow</h5>							
								</div>	
																				
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">
									<i class="fa fa-fw fa-2x fa-caret-square-o-right"></i>
								</label>									
								<div class="col-sm-3">
								 	<h5>Vídeo treinamento</h5>							
								</div>															
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">
									<i class="fa fa-fw fa-2x fa-cloud"></i>
								</label>									
								<div class="col-sm-3">
								 <h5>Servidor nas nuvens</h5>								
								</div>															
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">
									<i class="fa fa-fw fa-2x fa-users"></i>
								</label>																																
								<div class="col-sm-3">
								 <h5>Sem limite de usuários</h5>									
								</div>	
							</div>
							
							<div class="form-group">
								<label class="col-sm-2 control-label">
									<i class="fa fa-fw fa-2x fa-cloud-upload"></i>
								</label>
								<div class="col-sm-3">
								 <h5>${namePlan}</h5>						
								</div>									
																								
							</div>						


							<%-- <p class="breadcrumb-ged">Dados do Comprador</p>

							<div class="form-group">
								<label class="col-sm-2 control-label">Endereço:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="endereco" class="form-control input-sm"
										placeholder="Endereço">
								</div>
								<label class="col-sm-1 control-label">Nº:</label>
								<div class="col-sm-1">
									<input type="text" style='text-transform: uppercase'
										name="numero" class="form-control input-sm" placeholder="Nº">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Complemento:</label>
								<div class="col-sm-5">
									<input type="text" style='text-transform: uppercase'
										name="complemento" class="form-control input-sm"
										placeholder="Complemento">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Bairro:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase'
										name="bairro" class="form-control input-sm"
										placeholder="Bairro">
								</div>
								<label class="col-sm-1 control-label">CEP:</label>
								<div class="col-sm-3">
									<input type="text" style='text-transform: uppercase' name="cep"
										class="form-control input-sm cep" placeholder="CEP">
								</div>
							</div>
							<div class="form-group">
								<label class="col-sm-2 control-label">Estado:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="estado"
										id="selectCidade">
										<option value="">--</option>
										<c:forEach var="estado" items="${listaEstado}">
											<option value="${estado.idEstado}">${estado.nomeEstado}</option>
										</c:forEach>
									</select>
								</div>
								<label class="col-sm-1 control-label">Cidade:</label>
								<div class="col-sm-3">
									<select class="form-control input-sm" name="cidade"
										id="cidades">
										<option value="">--</option>
									</select>
								</div>
							</div> --%>

														

							<hr>
							<div class="form-group">
								<label class="col-sm-5 control-label"><b>Será encaminhado para o email cadastrado as instruções de utilização.</b></label>			
							</div>
							
							<div class="form-group">
								<div align="center">
									<button class="btn btn-primary fa fa-1x fa-shopping-cart" type="submit">&nbsp;&nbsp;COMPRAR AGORA</button>									
								</div>					
								
							</div>
							
							<div class="form-group">
							<div align="center">									
									<img src="web-files-new/img/bandeiras/seguranca/paypal-security.png" />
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

</body>

</html>
