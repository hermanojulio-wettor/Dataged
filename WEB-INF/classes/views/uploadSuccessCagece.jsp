<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<br/>
<button class="btn btn-default btn-xs pull-right" onclick="window.print();" style="margin-top: -20px;">
<i class="fa fa-print" aria-hidden="true"></i>Imprimir</button>

<h3><b>${cliente}</b></h3>
<h3><b>${tipoRelatorio} - <fmt:formatDate type="both" dateStyle="short" timeStyle="short" value="${data}" /></b></h3>
<h3><b>${totalComprovantes}</b></h3>
<h3 style="color:green">${totalOk}</h3>
<h3 style="color:red">${totalFalha}</h3>
<hr>
<h3>${mensagem}</h3>
