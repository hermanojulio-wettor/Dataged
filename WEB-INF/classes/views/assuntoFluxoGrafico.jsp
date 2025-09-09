<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>



<div class="row">
	<div class="col-sm-12">

		<div class="flux-box">

			<c:forEach var="dados" items="${dadosList}">

				<div class="flux-ini-2">
					<p class="text-center">
						<b>${dados.descricao}</b>&nbsp
					</p>
					<p class="text-center">
						<small>#${dados.idSL}</small>
					</p>
				</div>
				<i class="fa fa-long-arrow-right seta-2"></i>

			</c:forEach>

		</div>

	</div>
</div>