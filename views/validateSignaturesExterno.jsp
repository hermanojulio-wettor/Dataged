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

<body style="background: #fff;">
	<div id="wrapper">

		<div class="container-fluid">


			<div class="form-horizontal">

				<div class="col-sm-6" style="margin: 0 auto; float: none;">
					<br>
					<div class="breadcrumb-ged">
						<p class="text-center" style="margin-top:5px">
							<img src="web-files-new/img/login-default.png" width="200" />
						</p>
						<h3 class="page-header text-center">
							<i class="fa fa-check" aria-hidden="true"></i> Validação de Documento
						</h3>
					</div>
				</div>
				<div class="col-sm-6" style="margin: 0 auto; float: none;">
					<h5 class="ls-subtitle">
						O arquivo contém <span>${signature.getSigners().size()}</span>
						assinaturas:
					</h5>
				</div>

				<div class="col-sm-6" style="margin: 0 auto; float: none;">
					<div id="accordion">
						<c:forEach var="signer" items="${signature.getSigners()}"
							varStatus="theCount">
							<div class="card">
								<div class="card-header open-header">
									<a class="collapsed" role="button" data-toggle="collapse"
										href="#signer_${theCount.count}_collapse" aria-expanded="true"
										attr="aria-controls=signer_${theCount.count}_collapse">
										${signer.getCertificate().getSubjectName().getCommonName()}</a> <span>&nbsp;</span>
									<c:choose>
										<c:when test="${signer.getValidationResults().isValid()}">
											<span class="badge badge-success">Valida</span>
										</c:when>
										<c:otherwise>
											<span class="badge badge-danger">Invalida</span>
										</c:otherwise>
									</c:choose>
								</div>
								<div id="signer_${theCount.count}_collapse" class="collapse" role="tabpanel" 
								attr="aria-labelledby=signer_${theCount.count}_heading" data-parent="#accordion">
									<div class="card-body">
										<c:if test="${signer.getSigningTime() != null}">
											<p>
												<strong>Hora da Assinatura</strong>: <span>${signer.getSigningTime()}</span>
											</p>
										</c:if>
										<%-- <p>
											<strong>Message digest</strong>: <span>${signer.getMessageDigest().getAlgorithm().getName()}</span>
										</p> --%>
										<c:if test="${signer.getSignaturePolicy() != null}">
											<p>
												<strong>Política de Assinatura</strong>: <span>${signer.getSignaturePolicy().getOid()}</span>
											</p>
										</c:if>
										<p>
											<strong>Informação do Assinante</strong>:
										</p>
										<ul>
											<li><strong>Sujeito</strong>: <span>${signer.getCertificate().getSubjectName().getCommonName()}</span>
											</li>
											<li><strong>Email</strong>: <span>${signer.getCertificate().getEmailAddress()}</span>
											</li>
											<li><strong>ICP-Brasil</strong>:
												<ul>
													<li><strong>Tipo de certificado</strong>: <span>${signer.getCertificate().getPkiBrazil().getCertificateType()}</span>
													</li>
													<li><strong>CPF</strong>: <span>${signer.getCertificate().getPkiBrazil().getCpfFormatted()}</span>
													</li>
													<li><strong>Responsavel</strong>: <span>${signer.getCertificate().getPkiBrazil().getResponsavel()}</span>
													</li>
													<li><strong>Empresa</strong>: <span>${signer.getCertificate().getPkiBrazil().getCompanyName()}</span>
													</li>
													<li><strong>CNPJ</strong>: <span>${signer.getCertificate().getPkiBrazil().getCnpjFormatted()}</span>
													</li>
													<li><strong>RG</strong>: <span>${signer.getCertificate().getPkiBrazil().getRGNumero()}</span>
														<span>${signer.getCertificate().getPkiBrazil().getRGEmissor()}</span>
														<span>${signer.getCertificate().getPkiBrazil().getRGEmissorUF()}</span>
													<li><strong>OAB</strong>: <span>${signer.getCertificate().getPkiBrazil().getOabNumero()}</span>
														<span>${signer.getCertificate().getPkiBrazil().getOabUF()}</span>
													</li>
												</ul></li>
										</ul>
										<c:if test="${signer.getValidationResults() != null}">
											<p>
												<label for="vrHtml">Validation Results</label>:
												<textarea id="vrHtml" style="width: 100%" rows="20">
											[[${signer.getValidationResults().toString()}]]</textarea>
											</p>
										</c:if>
									</div>
								</div>
							</div>
						</c:forEach>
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
