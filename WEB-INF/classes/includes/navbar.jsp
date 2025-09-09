<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<nav class="navbar navbar-default navbar-static-top" role="navigation"
	style="margin-bottom: 0">
	<script type="text/javascript">
// 	 document.addEventListener('DOMContentLoaded', function() {
//          setTimeout(function() {
//              var warningElement = document.querySelector('.cke_notification_warning');
//              if (warningElement) {
//                  warningElement.style.display = 'none'; 
//              }
//          }, 400); 
//      });
        var eventSource = new EventSource("TarefaNotifier");
        eventSource.onmessage = function(event) {
        	document.getElementById('tarefaAlert').innerHTML = event.data;
        	document.getElementById('mensagemTarefa').style.display = 'block';
        };
        
       
        
	</script>
		<div class="alerta animated bounceInRight" id="mensagemTarefa" style="display: none;">
			<p class="alerta-fechar text-right"
				onclick="document.getElementById('mensagemTarefa').style.display = 'none'">×</p>
			<p class="alerta-mensagem" id="tarefaAlert"></p>
		</div>
	<div class="navbar-header" style="float: none;">
		<button type="button" class="navbar-toggle" data-toggle="collapse"
			data-target=".navbar-collapse">
			<span class="sr-only">Toggle navigation</span> <span class="icon-bar"></span>
			<span class="icon-bar"></span> <span class="icon-bar"></span>
		</button>
		<a href="sistema?page=home" style="display:inline-block;position:relative;z-index:2;" class="pull-left"> <img
			src="web-files-new/img/logomarcas/logotipo-default.png"
			class="pull-left home-logo" style="margin-top: 8px;" />
		</a>



		<c:if
			test="${!(usuarioSessao.descNivel == 'CERTIDÃO' || usuarioSessao.descNivel == 'GERENTE CERTIDÃO')}">

			<div class="col-lg-4">
				<form method="post" action="sistema?page=consulta">
					<input type="hidden" name="action" value="consultarDataged">
					<div class="input-group">
						<input type="text" name="valor"
							class="form-control space-search-input"
							placeholder="Busca completa dataged"> <span
							class="input-group-btn">
							<button type="submit" class="buttonNewCall space-search-btn">
								<i class="fa fa-search"></i>
							</button>
						</span>
					</div>
				</form>
			</div>

			<div class="col-lg-1">
				<%-- <button class="buttonBox pull-right" id="databox"
					style="margin-top: 10px;" data-box="${dadosProc.numero}"
					onclick='javascript:window.open("ckfinder/api/databox.jsp", "_blank", "scrollbars=1,resizable=1,height=600,width=1000");'>
					<i class="fa fa-inbox"></i> DataBox
				</button> --%>
				<a href="sistema?page=databox" class="btn btn-success"
					style="margin-top: 8px;"><i class="fa fa-inbox"></i> DataBox</a>
			</div>








		</c:if>





		<ul class="nav navbar-top-links navbar-right">

			<li><a href="sistema?page=usuario&action=alterarSenha"><i
					class="fa fa-user fa-fw"></i> ${usuarioSessao.usuario} </a></li>

			<li><a href="logout?redirect=${failRedirect}"><i
					class="fa fa-fw fa-power-off"></i>Sair</a></li>

		</ul>


		<c:if test="${usuarioSessao.orgaoEmpresa!=53}">
			<p class="navbar-text pull-right">${usuarioSessao.descGrupo}</p>
		</c:if>

		<p class="navbar-text pull-right">${usuarioSessao.descLocal}</p>


		<div class="navbar-default sidebar" role="navigation"   style="margin-top: 100px !important">
			<div class="sidebar-nav navbar-collapse">
				<ul class="nav" id="side-menu">


					<c:choose>
						<c:when
							test="${usuarioSessao.descNivel == 'CERTIDÃO' || usuarioSessao.descNivel == 'GERENTE CERTIDÃO'}">
							<li class="active"><a href="#"><i
									class="fa fa-file-o fa-fw"></i>Certidões<span class="fa arrow"></span></a>
								<ul class="nav nav-second-level">
									<li><a href="sistema?page=certidao&action=cadastrar">
											<i class=""></i> Cadastrar
									</a></li>
									<li><a href="sistema?page=certidao&action=listar"> <i
											class=""></i> Editar
									</a></li>
									<li><a
										href="sistema?page=certidao&action=consultarCertidaoCompleta">
											<i class=""></i> Emitir certidão
									</a></li>
									<c:if test="${usuarioSessao.descNivel == 'GERENTE CERTIDÃO'}">
										<li><a href="sistema?page=usuario&action=listar&mdl=ctd">
												<i class=""></i> Usuários
										</a></li>
									</c:if>
								</ul></li>
						</c:when>
						<c:otherwise>


							<li class="active"><a href="#"><i
									class="fa fa-bars fa-fw"></i>Fluxo de documentos<span
									class="fa arrow"></span></a>

								<ul class="nav nav-second-level">

									<li><a href="sistema?page=workflow&action=caixaUsuario">
											&nbsp;<i class="fa fa-user"></i>&nbsp; Caixa de usuário
									</a></li>



									<c:if test="${usuarioSessao.restrito != 1}">


										<c:forEach var="dados" items="${linksMenuFluxo}">


											<c:choose>
												<c:when test="${dados.id == 1 }">
													<li><a href="${dados.path}"> <i
															class="${dados.icon}"></i> ${dados.descricao} <span
															class="badge pull-right"
															style="border-radius: 5px; margin-left: 1px;">${caixaAnalise}</span>
															<span class="badge pull-right"
															style="border-radius: 5px; background-color: #e27b7b;">${valorCaixaAnaliseNaoVisualizados}</span>
													</a></li>
												</c:when>

												<c:when test="${dados.id == 2}">
													<li><a href="${dados.path}"> <i
															class="${dados.icon}"></i> ${dados.descricao} <span
															class="badge pull-right" style="border-radius: 5px;">${valorCaixaSaida}</span>
													</a></li>
												</c:when>

												<c:when test="${dados.id == 3}">
													<li><a href="${dados.path}"> <i
															class="${dados.icon}"></i> ${dados.descricao} <span
															class="badge pull-right" style="border-radius: 5px;">${valorItensEnviados}</span>
													</a></li>
												</c:when>

												<c:when test="${dados.id == 4}">
													<li><a href="${dados.path}"> <i
															class="${dados.icon}"></i> ${dados.descricao} <span
															class="badge pull-right" style="border-radius: 5px;">${processoArquivado}</span>
													</a></li>
												</c:when>

												<c:when test="${dados.id == 5}">
													<li><a href="${dados.path}"> <i
															class="${dados.icon}"></i> ${dados.descricao} <span
															class="badge pull-right" style="border-radius: 5px;">${processoArquivadoPermanente}</span>
													</a></li>
												</c:when>

												<c:when test="${dados.id == 6}">
													<li><a href="${dados.path}"> <i
															class="${dados.icon}"></i> ${dados.descricao} <%-- <span class="badge pull-right" style="border-radius: 5px;">${processoStatusGuardaEmCliente}</span> --%>
													</a></li>
												</c:when>

												<c:when test="${dados.id == 7}">
													<li><a href="${dados.path}"> <i
															class="${dados.icon}"></i> ${dados.descricao} <span
															class="badge pull-right" style="border-radius: 5px;">${valorAlertasPrioridades}</span>
													</a></li>
												</c:when>

											</c:choose>

										</c:forEach>


									</c:if>
									
									
									<li><a
										href="sistema?page=eventoTarefa&action=caixaTarefas">
											&nbsp;<i class="fa fa-calendar"></i>&nbsp; Caixa tarefas
									</a></li>



								</ul></li>


							<li><a href="sistema?page=consulta?action=null"><i
									class="fa fa-fw fa-search"></i> Consulta de cadastros</a></li>

							<li><a href="#"><i class="fa fa-inbox fa-fw"></i>Cadastro<span
									class="fa arrow"></span></a>

								<ul class="nav nav-second-level">
									<c:forEach var="dados" items="${linksMenuCadastro}">
										<li><a href="${dados.path}"> <i class="${dados.icon}"></i>
												${dados.descricao}
										</a></li>
									</c:forEach>
									<!-- <li><a href="sistema?page=perfil&action=cadastrar"> <i class=""></i> Perfil
									</a></li> -->
									<c:choose>
										<c:when
											test="${usuarioSessao.usuario == 'dataged@dataged.com' 
										 || usuarioSessao.nivel == 1 
										 || usuarioSessao.usuario == 'reyson@dataged.com' 
										 || usuarioSessao.usuario == 'laercio@dataged.com' 
										 || usuarioSessao.usuario == 'kelvey@dataged.com' 
										 || usuarioSessao.usuario == 'thomas@dataged.com' 
										 || usuarioSessao.usuario == 'nikolas@dataged.com'}">

											<!-- <li><a href="sistema?page=perfil&action=cadastrar">
													<i class=""></i> Perfil
											</a></li> -->
											<li><a href="sistema?page=orgaoEmpresa&action=cadastrar">
													<i class=""></i> Órgão/Empresa
											</a></li>

										</c:when>
									</c:choose>

								</ul></li>

							<li><a href="#"><i class="fa fa-retweet fa-fw"></i>Manutenção<span
									class="fa arrow"></span></a>

								<ul class="nav nav-second-level">

									<c:forEach var="dados" items="${linksMenuManutencao}">
										<li><a href="${dados.path}"> <i class="${dados.icon}"></i>
												${dados.descricao}
										</a></li>
									</c:forEach>

									<c:choose>
										<c:when
											test="${usuarioSessao.usuario == 'dataged@dataged.com' || usuarioSessao.usuario == 'kelvey@dataged.com' || usuarioSessao.usuario == 'nikolas@dataged.com' }">

											<li><a href="sistema?page=orgaoEmpresa&action=listar">
													<i class=""></i> Órgão/Empresa
											</a></li>

										</c:when>
									</c:choose>

								</ul></li>

							<li><a href="#"><i class="fa fa-anchor fa-fw"></i>Utilitários<span
									class="fa arrow"></span></a>

								<ul class="nav nav-second-level">
									<c:forEach var="dados" items="${linksMenuUtilitarios}">
										<li><a href="${dados.path}"> <i class="${dados.icon}"></i>
												${dados.descricao}
										</a></li>
									</c:forEach>
								</ul></li>



							<c:if test="${usuarioSessao.descNivel == 'ADMINISTRADOR' }">
								<li><a target="_blank"
									href="http://dataged-nuvem.dynns.com/dataged/peticionamentodataged?action=home&cnpj=${usuarioSessao.cpfCnpjEmpresa}&nome=${usuarioSessao.nome}&email=${usuarioSessao.usuario}&setor=${usuarioSessao.descLocal}"><i
										class="fa fa-gears fa-fw"></i> Suporte On-line</a></li>
							</c:if>



							<!-- <li><a href="sistema?page=home&suporte=true"><i
									class="fa fa-gears fa-fw"></i> Suporte On-line</a></li> -->

								<%-- <c:if test="${fn:contains(permissoesPerfil, 88)}">
									<li><a href="#"><i class="fa fa-file-o fa-fw"></i>Certidões<span
											class="fa arrow"></span></a>
										<ul class="nav nav-second-level">
											<li><a href="sistema?page=certidao&action=cadastrar">
													<i class=""></i> Cadastrar
											</a></li>
											<li><a href="sistema?page=certidao&action=listar"> <i
													class=""></i> Editar
											</a></li>
											<li><a
												href="sistema?page=certidao&action=consultarCertidaoCompleta">
													<i class=""></i> Emitir certidão
											</a></li>
											<c:if test="${usuarioSessao.descNivel == 'GERENTE CERTIDÃO'}">
												<li><a href="sistema?page=usuario&action=listar&mdl=ctd">
														<i class=""></i> Usuários
												</a></li>
											</c:if>
										</ul></li>
								</c:if> --%>




						</c:otherwise>


					</c:choose>





				</ul>
			</div>
		</div>
	</div>
</nav>