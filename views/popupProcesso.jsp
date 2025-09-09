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

<body>
	<div id="protocolo">
		<table width="300" border="1" align="center" class="text-center">
			<tr>
				<td width="100" rowspan="3" style="padding: 10px 10px"><img
					src="web-files-new/img/logo-etiquetaProtocolo.png" width="50" height="50"></td>
				<td width="250"><b>DATA: <fmt:formatDate
							value="${dadosProc.dataCadastro}" type="date"
							pattern="dd/MM/yyyy HH:mm" /></b></td>
			</tr>
			<tr></tr>
			<tr>
				<td><b>Protocolo: ${dadosProc.protocolo}</b></td>
			</tr>
			<tr>
				<td colspan="2" style="padding: 10px 0;">${codeBar}</td>
			</tr>
			<tr>
				<td colspan="2" style="font-size: 10px;"><b>CONCORDO EM
						RECEBER INTIMAÇÕES POR E-MAIL</b></td>
			</tr>

			<tr>
				<td>Galpão:</td><td>${dadosProc.galpaoGuarda} - ${dadosProc.descGalpao}</td>
			</tr>
			<tr>
				<td>Rua:</td><td>${dadosProc.ruaGuarda} - ${dadosProc.descRua}</td>
			</tr>
			<tr>
				<td>Bloco:</td><td>${dadosProc.blocoGuarda} - ${dadosProc.descBloco}</td>
			</tr>	
			<tr>
				<td>Andar:</td><td>${dadosProc.andarGuarda} - ${dadosProc.descAndar}</td>
			</tr>
			<tr>
				<td>Pilha/Palete:</td><td>${dadosProc.paleteGuarda} -	${dadosProc.descPalete}</td>
			</tr>
			
			<tr>
				<td>Caixa:</td><td>${dadosProc.caixaGuarda} - ${dadosProc.descCaixa}</td>
			</tr>
			
			<tr>
				<td>RFID:</td> <td>${dadosProc.rfid}</td>
			</tr>
			<tr>
				<td>Caixa Física:</td><td>${dadosProc.caixaFisica}&nbsp</td>
			</tr>
			<tr>
			<td>Status Guarda:</td>
			<td>
				<c:choose>
							<c:when test="${dadosProc.statusGuarda == 0}">
									<font class="label label-success">Armazenado</font>
							</c:when>
							<c:when test="${dadosProc.statusGuarda == 1}">
									<font class="label label-success">Em cliente</font>
							</c:when>
							<c:when test="${dadosProc.statusGuarda == 2}">
									<font class="label label-info">Digitalizado</font>
							</c:when>
							<c:when test="${dadosProc.statusGuarda == 9}">
									<span class="label label-danger">Descartado</span>
							</c:when>
				</c:choose>
			</td>
			</tr>	

		</table>
	</div>
</body>
</html>
