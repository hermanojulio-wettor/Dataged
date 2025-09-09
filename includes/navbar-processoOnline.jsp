<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!-- Navigation -->
<nav class="navbar navbar-default navbar-static-top" role="navigation"
	style="margin-bottom: 0">
	<div class="navbar-header" style="float: none;">
		<button type="button" class="navbar-toggle" data-toggle="collapse"
			data-target=".navbar-collapse">
			<span class="sr-only">Toggle navigation</span> <span class="icon-bar"></span>
			<span class="icon-bar"></span> <span class="icon-bar"></span>
		</button>
		<a href="sistema?page=processoOnline"> 
					
								
								
								        <img
			src="web-files-new/img/login-default.png" class="pull-left home-processoOnline" />	  
								    
								
		</a>
		
			

		<ul class="nav navbar-top-links navbar-right">			
			
			<li><a href="sistema?page=usuario&action=alterarSenhaProcessoOnline"><i class="fa fa fa-envelope"></i>
					${usuarioSessao.usuario} </a></li>

			<c:if test="${usuarioSessao.orgaoEmpresa==49}">
   				<li><a href="logout?redirect=detran.jsp"><i class="fa fa-fw fa-power-off"></i>Sair</a></li>
			</c:if>
			
			<c:if test="${usuarioSessao.orgaoEmpresa!=49}">
   				<li><a href="logout?redirect=index.jsp"><i class="fa fa-fw fa-power-off"></i>Sair</a></li>
			</c:if>	
				
			
		</ul>
		
		<ul class="nav navbar-top-links navbar-right">			
			
			<li><a href="sistema?page=usuario&action=alterarSenhaProcessoOnline"><i class="fa fa-user fa-fw"></i>
					${usuarioSessao.nome} </a></li>			
		</ul>
		
		<ul class="nav navbar-top-links navbar-right">			
			
			<li><a href="#"><i class="fa fa-credit-card fa-fw"></i>
					${usuarioSessao.cpfCnpj} </a></li>			
		</ul>			
		
		<%-- <ul class="nav navbar-top-links navbar-right">			
			
			<li><a href="#"><i class="fa fa-thumb-tack fa-fw"></i>
					${usuarioSessao.descLocal} </a></li>			
		</ul> --%>
												
		<ul class="nav navbar-top-links navbar-right">			
			
			<li><a href="sistema?page=processoOnline"><i class="fa fa-home fa-fw"></i>PÁGINA PRINCIPAL</i></a></li>
						
		</ul>	
			
			
					
	</div>
</nav>