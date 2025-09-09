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
							<i class="fa fa-fw fa-inbox"></i> Certificado <small>Emiss&#227;o de Certificado</small>
						</h3>
					</div>
				</div>
				<!-- /.row -->


				<div class="row">
					<div class="">

						<c:if test="${not empty mensagem}">
							<div class="alerta animated bounceInRight">
								<p class="alerta-fechar text-right">×</p>
								<p class="alerta-mensagem">
									 ${mensagem}
								</p>
							</div>
						</c:if>

						<div class="col-sm-12">

							<form class="form-horizontal" method="post" id="form-cliente" action="sistema?page=AmpliaCert">
								<input type="hidden" name="action" value="salvarCadastro">

								<p class="breadcrumb-ged">Dados cadastrais</p>

								<div class="form-group">
									<label class="col-sm-2 control-label">Nome:</label>
									<div class="col-sm-5">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											   name="nome" value="${nome}" class="form-control input-sm" placeholder="nome" required>
									</div>

								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">CPF/CNPJ:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' style='text-transform:uppercase'
											name="cpfCnpj" id="cpfCnpj" value="${cpfCnpj}"  class="form-control input-sm
												<c:if test="${not empty invalidcpf}">
													is-invalid invalid
												</c:if>
												"
											placeholder="CPF/CNPJ" required>
										<c:if test="${not empty invalidcpf}">
											<div id="validationcpfCnpjFeedback" class="invalid invalid-feedback">
												CPF inv&#225;lido.
											</div>
										</c:if>
									</div>
								</div>
								<div class="form-group">
									<label class="col-sm-2 control-label">Celular:</label>
									<div class="col-sm-3">
										<input type="text" style='text-transform: uppercase' value="${Celular}"  name="Celular"
											   class="form-control input-sm celular
												<c:if test="${not empty invalidnumber}">
													is-invalid invalid
												</c:if>
												" placeholder="Telefone Celular" required>
										<c:if test="${not empty invalidnumber}">
											<div id="validationCelularFeedback" class="invalid invalid-feedback">
												N&#250;mero de telefone celular inv&#225;lido.
											</div>
										</c:if>
									</div>
								</div>
								<div class="form-group">
									<div class="col-sm-6 col-xs-9">
										<button class="btn btn-success" type="submit">Emitir</button>
									</div>
								</div>

								<br>

							</form>
						</div>

					</div>


				</div>

				<hr>
				<div class="row">
					<div class="">

						<div class="col-sm-12">

							<form class="form-horizontal" method="post" id="form-usuario" action="sistema?page=AmpliaCert">
								<input type="hidden" name="action" value="salvarCadastroUser">
								<input type="hidden" id="nomeUser" name="nome" value="">
								<input type="hidden" id="cpfUser" name="cpfCnpj" value="">
								<input type="hidden" id="celularUser" name="Celular" value="">

								<p class="breadcrumb-ged">Dados cadastrais</p>

								<div class="form-group">
									<label class="col-sm-2 control-label">Usuário:</label>
									<div class="col-sm-5">
										<select class="form-control input-sm"
												id="usuarioCert">
											<option value="">--</option>
											<c:forEach var="user" items="${userList}">
												<option value="${user.email}">${user.usuario}</option>
											</c:forEach>
										</select>

									</div>
								</div>
								<div id="usuarioFeedbeck" class="invalid invalid-feedback">
									${errorUserCert}
								</div>
								<div class="form-group">
									<div class="col-sm-6 col-xs-9">
										<button class="btn btn-success" type="submit">Emitir</button>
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

	<script type="text/javascript">
		$("#usuarioCert").change(function(){
			console.log('Valor alterado');
			let valor = $(this).val();
			$.ajax({
				type : 'get',
				url : 'sistema?page=ajax&getUserJson='+valor,
				success : function(data) {
					console.log('Data carregada');
					let user = JSON.parse(data);
					let userFeedbeck = $("#usuarioFeedbeck");
					if(user.nome && user.cpf && user.celular){
						console.log('Campos atualizados');
						userFeedbeck.html('');
						$('#nomeUser').val(user.nome);
						$('#cpfUser').val(user.cpf);
						$('#celularUser').val(user.celular);
					}else{
						console.log('Erro nos dados');
						let error = '';

						if(!user.cpf)
							error = error + 'Usuário com cadastro incompleto: Atualize o CPF para continuar. <br>';
						if(!user.celular)
							error = error + 'Usuário com cadastro incompleto: Atualize o campo SMS para continuar. <br>';
						if(!user.nome)
							error = error + 'Usuário com cadastro incompleto: Atualize o nome para continuar. <br>';

						userFeedbeck.html(error);
					}
				}
			});
		})
	</script>
</body>

</html>
