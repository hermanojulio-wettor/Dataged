<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<p class="text-center">Tramitação do processo</p>
<h4 class="text-center">
	Legenda: &nbsp <i class="fa fa-caret-square-o-right"
		style="color: #2e6da4;"></i> Início &nbsp&nbsp <i
		class="fa fa-square-o" style="color: #f0ad4e;"></i> Aberto &nbsp&nbsp
	<i class="fa fa-check-square-o" style="color: #4cae4c;"></i> Concluído
	&nbsp&nbsp <i class="fa fa-long-arrow-right" style="color: #2e6da4;"></i>
	Sequência
</h4>
<hr>

<c:forEach var="dados" items="${fluxoList}">

	<div class="flux-box">
		<div class="flux-ini">

			<c:if test="${dados.sequencial == 1}">
				<i class="fa fa-caret-square-o-right fa-2x info-ini"
					data-placement="top" data-hover="tooltip" title="Início"></i>
			</c:if>


			<c:choose>
				<c:when test="${dados.flagTrami == 0}">
					<i class="fa fa-square-o fa-2x info-aberto pull-right"
						data-placement="top" data-hover="tooltip" title="Aberto"></i>
				</c:when>
				<c:when test="${dados.flagTrami == 1}">
					<i class="fa fa-square-o fa-2x info-aberto pull-right"
						data-placement="top" data-hover="tooltip" title="Aberto"></i>
				</c:when>
				<c:when test="${dados.flagTrami == 2}">
					<i class="fa fa-square-o fa-2x info-aberto pull-right"
						data-placement="top" data-hover="tooltip" title="Aberto"></i>
				</c:when>
				<c:when test="${dados.flagTrami == 8}">
					<i class="fa fa-check-square-o fa-2x info-concluido pull-right"
						data-placement="top" data-hover="tooltip" title="Concluído"></i>
				</c:when>
				<c:when test="${dados.flagTrami == 9}">
					<i class="fa fa-check-square-o fa-2x info-concluido pull-right"
						data-placement="top" data-hover="tooltip" title="Concluído"></i>
				</c:when>
			</c:choose>



			<p class="text-center">
				<b>${dados.locTramiDesc}</b>&nbsp
			</p>
			<p class="text-center">
				<fmt:formatDate value="${dados.dataTrami}" type="date"
					pattern="dd/MM/yyyy HH:mm" />
			</p class="text-center">
			<p class="text-center">
				<small>${dados.usuTrami}</small>&nbsp
			</p>
		</div>


		<c:if test="${dados.sequencial != sequencial}">
			<i class="fa fa-long-arrow-right seta"></i>
		</c:if>



		<c:choose>
			<c:when test="${dados.flagTrami == 0}">
				<i class="fa fa-long-arrow-right seta"></i>
			</c:when>
			<c:when test="${dados.flagTrami == 1}">
				<i class="fa fa-long-arrow-right seta"></i>
			</c:when>
			<c:when test="${dados.flagTrami == 2}">
				<i class="fa fa-long-arrow-right seta"></i>
			</c:when>
		</c:choose>

	</div>

</c:forEach>