<%--
  Created by IntelliJ IDEA.
  User: isaac
  Date: 21/03/2023
  Time: 10:13
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=iso-8859-1"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<iframe style="width: 100%;height: 100vh;border: 0;" name="rfframe" src="http://189.112.15.202/registrafacil/financeiro/contrato_geral.asp?cod_proposta=${proposta.numContratoRF}&cod_contrato=${proposta.numContratoRF}&token=IWezvwG08MDbJgdPc7JHVHlm1GvQEvep7zoIGrjD4JtnBp+d5t3mPdflgBd/h2/JTH+Smt9bA/AP" id="rfframe"></iframe>
