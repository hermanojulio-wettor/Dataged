<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<body>

<div>
	<h2 class="ls-title">Authentication with REST PKI</h2>
	<h5 class="ls-subtitle">Authentication succeeded <i class="fas fa-check-circle text-success"></i></h5>

	<div class="ls-content">

		<p>
			User certificate information:
			<ul>
				<li><strong>Subject</strong>: <span>${userCert.getSubjectName().getCommonName()}</span></li>
				<li><strong>Email</strong>: <span>${userCert.getEmailAddress()}</span></li>
				<li>
					<strong>ICP-Brasil fields</strong>:
					<ul>
						<li><strong>Tipo de certificado</strong>: <span>${userCert.getPkiBrazil().getCertificateType()}</span></li>
						<li><strong>CPF</strong>: <span>${userCert.getPkiBrazil().getCpfFormatted()}</span></li>
						<li><strong>Responsavel</strong>: <span>${userCert.getPkiBrazil().getResponsavel()}</span></li>
						<li><strong>Empresa</strong>: <span>${userCert.getPkiBrazil().getCompanyName()}</span></li>
						<li><strong>CNPJ</strong>: <span>${userCert.getPkiBrazil().getCnpjFormatted()}</span></li>
						<li><strong>RG</strong>: <span>${userCert.getPkiBrazil().getRGNumero()}</span> <span>${userCert.getPkiBrazil().getRGEmissor()}</span> <span>${userCert.getPkiBrazil().getRGEmissorUF()}</span></li>
						<li><strong>OAB</strong>: <span>${userCert.getPkiBrazil().getOabNumero()}</span> <span>${userCert.getPkiBrazil().getOabUF()}</span></li>
					</ul>
				</li>
			</ul>
		</p>

	</div>
</div>

</body>
</html>
