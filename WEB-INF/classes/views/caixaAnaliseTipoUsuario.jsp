<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<br>
<script src="web-files-new/js/jquery.min.js"></script>		

<c:choose>
<c:when test="${empty usuarioList}">
		<div class="text-center">
				<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
				Nenhum resultado encontrado para a pesquisa realizada!
		</div>
</c:when>

<c:otherwise>
	
<div id="usuarioLista">
	<table class="table table-striped table-hover">
		<thead>
			<tr>
				<th>Email</th>
				<th class="col-sm-2 text-center">Qtde de processos</th>
				<th class="col-sm-1 text-center">Ação</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="dadosUsuario" items="${usuarioList}">		
							
				<tr>
					<td>${dadosUsuario.usuario} - ${dadosUsuario.email}</td>
					<td class="col-sm-1 text-center">${dadosUsuario.countProc}</td>
					<td class="col-sm-1 text-center">

						<button class="btn btn-default btn-xs" type="submit"
							data-placement="top" data-hover="tooltip"
							data-value="${dadosUsuario.cpfCnpj}"
							data-nome="${dadosUsuario.email}"
							title="Visualizar processos do usuario: ${dadosUsuario.email}"
							id="caixaAnaliseByUsuario${dadosUsuario.idUsuario}">
							<i class="fa fa-list-alt"></i> Listar
						</button>

					</td>
				</tr>
				<script>
				$(document).ready(function() {
					
					$('#caixaAnaliseByUsuario${dadosUsuario.idUsuario}').click(function() {
						$varValue = $(this).data('value');
						$varNome = $(this).data('nome');
						$.ajax({
							url : 'ajax',
							data : {
								caixaAnaliseUsuario : $varValue,
							},
							success : function(dados) {
								$("#usuarioLista").hide();
								$("#listagemPorUsuario").fadeIn();
								$('#descricaoUsuario').html($varNome);
								$('#retornoUsuario').html(dados);
							}
						});

					});
					$('#voltarListaUsuario').click(function() {
						$("#listagemPorUsuario").hide();
						$("#usuarioLista").fadeIn();						
							
					}); 
					
				});	
				</script>
			</c:forEach>
		</tbody>	
	</table>
	<script type="text/javascript">
	$.ajax({
		url : 'grafico',
		data : {
			action : 'caixaAnalisePorUsuario',
		},
		success : function(dados) {
			
			$('#graficoUsuario').html(dados);
		}
	});
	</script>
	<!-- <div id="graficoUsuario"></div>	 -->				
							
</div>				
</c:otherwise>
</c:choose>


<div id="listagemPorUsuario" style="display: none;">
	<br> Listagem do usuário: <b id="descricaoUsuario"></b>
	<button class="btn btn-default btn-xs pull-right"
		id="voltarListaUsuario">
		<i class="fa fa-angle-double-left "></i> Voltar listagem de Usuários
	</button>
	<hr>

	<div id="retornoUsuario"></div>	
</div>
<br>