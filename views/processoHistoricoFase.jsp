<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<c:choose>
	<c:when test="${empty faseList}">
		<div class="text-center">
			<i class="fa fa-info-circle fa-3x" style="color: #ccc;"></i><br>
			Nenhum prazo encontrado para esse processo!
		</div>
	</c:when>
	<c:otherwise>
		<table class="table table-striped" style="font-size: 12px;">
			<thead>
				<tr>
					<th>Descrição</th>
					<th class="text-center">Qtde dias aviso</th>
					<th class="text-center">Qtde dias venc</th>
					<th>Local</th>
					<th class="text-center">Data do cadastro</th>
					<th class="text-center">Data do aviso</th>
					<th class="text-center">Data do venc</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="dadosFase" items="${faseList}">
					<tr>
						<td>${dadosFase.descricao}&nbsp</td>
						<td class="text-center">${dadosFase.qtdeDiasAviso}&nbsp</td>
						<td class="text-center">${dadosFase.qtdeDiasVenc}&nbsp</td>
						<td>${dadosFase.descLocal}&nbsp</td>
						<td class="text-center"><fmt:formatDate value="${dadosFase.dataCadastro}" type="date"
								pattern="dd/MM/yyyy HH:mm" /></td>
						<td class="text-center">${dadosFase.dataAviso}&nbsp</td>
						<td class="text-center">${dadosFase.dataVenc}&nbsp</td>
					</tr>					
				</c:forEach>
			</tbody>
		</table>
	</c:otherwise>
</c:choose>