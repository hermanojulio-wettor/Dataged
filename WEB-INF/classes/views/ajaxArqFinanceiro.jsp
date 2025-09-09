<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<fmt:formatDate value="${model.vencimento}" pattern="yyy-MM-dd"
	var="dateObject" />

<c:choose>
	<c:when test="${not empty model.id}">
		<form action="sistema?page=Inlite?action=atualizar" method="post" id="arqfinanceiro">
			<input type="hidden" value="${model.numPro}" name="numPro"> <input
				type="hidden" value="${model.idArq}" name="idArq">
				<input type="hidden" value="${model.id}" name="idFinanceiro">
			<input type="hidden" value="atualizar" name="action">
			<div class="form-horizontal" id="arq-financeiro">
				<div class="form-group">
					<label class="col-sm-2 text-right">Classe:</label>
					<div class="col-sm-6">
						<select class="form-control input-sm" name="classe" id="classe">
							<option value="${model.tipo}">${model.tipoDesc}</option>
							<c:forEach var="tipo" items="${classeList}">
								<option value="${tipo.id}">${tipo.descricao}</option>
							</c:forEach>
						</select>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right">Vencimento:</label>
					<div class="col-sm-6">
						<input type="date" name="vencimento" class="form-control input-sm"
							placeholder="Vencimento" value="${dateObject}">
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right control-label">Valor:</label>
					<div class="col-sm-6">
						<input type="text" name="valor" class="form-control input-sm"
							placeholder="Valor" value="${model.valor}">
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right control-label">Código de
						Barras:</label>
					<div class="col-sm-6">
						<input type="text" name="codigo" class="form-control input-sm"
							placeholder="Código" value="${model.codigo}">
					</div>
				</div>
			</div>
	</c:when>
	<c:otherwise>
		<form action="sistema?page=Inlite?action=salvar" method="post" id="arqfinanceiro">
			<input type="hidden" value="${model.numPro}" name="numPro"> <input
				type="hidden" value="${model.idArq}" name="idArq">
			<input type="hidden" value="salvar" name="action">
			<c:choose>
			<c:when test="${not empty model.codigo}">
			<div class="form-horizontal" id="arq-financeiro">
				<div class="form-group">
					<label class="col-sm-2 text-right">Classe:</label>
					<div class="col-sm-6">
						<select class="form-control input-sm" name="classe" id="classe">
							<c:forEach var="tipo" items="${classeList}">
								<option value="${tipo.id}">${tipo.descricao}</option>
							</c:forEach>
						</select>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right">Vencimento:</label>
					<div class="col-sm-6">
						<input type="date" name="vencimento" class="form-control input-sm"
							placeholder="Vencimento" value="${dateObject}">
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right control-label">Valor:</label>
					<div class="col-sm-6">
						<input type="text" name="valor" class="form-control input-sm"
							placeholder="Valor" value="${model.valor}">
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right control-label">Código de
						Barras:</label>
					<div class="col-sm-6">
						<input type="text" name="codigo" class="form-control input-sm"
							placeholder="Código de Barras" value="${model.codigo}">
					</div>
				</div>
			</div>
			</c:when>
			<c:otherwise>
			<div class="form-horizontal" id="arq-financeiro">
						<c:if test="${not empty msgError}">
							<div>
							<p style="color: #D40000;font-weight:bold;">${msgError}</p>
							</div>
						</c:if>
						<div class="form-group">
					<label class="col-sm-2 text-right">Classe:</label>
					<div class="col-sm-6">
						<select class="form-control input-sm" name="classe" id="classe">
							<c:forEach var="tipo" items="${classeList}">
								<option value="${tipo.id}">${tipo.descricao}</option>
							</c:forEach>
						</select>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right">Vencimento:</label>
					<div class="col-sm-6">
						<input type="date" name="vencimento" class="form-control input-sm"
							placeholder="Vencimento" required>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right control-label">Valor:</label>
					<div class="col-sm-6">
						<input type="text" name="valor" class="form-control input-sm"
							placeholder="Valor" required>
					</div>
				</div>

				<div class="form-group">
					<label class="col-sm-2 text-right control-label">Código de
						Barras:</label>
					<div class="col-sm-6">
						<input type="text" name="codigo" class="form-control input-sm"
							placeholder="Código de Barras" required>
					</div>
				</div>
			</div>
			</c:otherwise>
			</c:choose>
	</c:otherwise>
</c:choose>
<c:choose>
	<c:when test="${not empty msgError}">
		<div class="form-horizontal" id="arq-financeiro">
			<button class="btn btn-primary">
				<i class="fa fa-refresh"></i> Atualizar
			</button>
		</div>
	</c:when>
	<c:otherwise>
		<div class="form-horizontal" id="arq-financeiro">
			<div class="col-sm-10 col-sm-offset-2">
				<button class="btn btn-primary" type="submit">
					&nbsp;<i class="fa fa-refresh"></i>&nbsp; Atualizar
				</button>
			</div>
		</div>
	</c:otherwise>
</c:choose>
<script>
	$("#arqfinanceiro").submit(function(e) {

		e.preventDefault(); // avoid to execute the actual submit of the form.

		var form = $(this);
		var url = form.attr('action');

		$.ajax({
			type : "POST",
			url : url,
			data : form.serialize(), // serializes the form's elements.
			success : function(data) {
				alert(data);
			}
		});
	});
</script>
</form>