<%@ page language="java" contentType="text/html; charset=iso-8859-1"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<%@ include file="//includes/head.jsp"%>
<meta http-equiv="refresh" content="10; url=${url}">
</head>
<body>
	<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
					<h4 class="modal-title" id="myModalLabel">
						<font color="red">${msg}</font>
					</h4>
				</div>
	

					<div class="modal-body">
						
						<div class="form-group" align="center">
							<label id="viewReturn">&nbsp;&nbsp;&nbsp;&nbsp;</label>							
						</div>

					</div>				
			</div>
		</div>				

</body>
<script type="text/javascript">
$(document).ready(function(){    
    $loading = "<div class='spinner'><div class='rect1'></div>&nbsp<div class='rect2'></div>&nbsp<div class='rect3'></div>&nbsp<div class='rect4'></div>&nbsp<div class='rect5'></div>&nbsp</div><br><b>Redirecionando para o site Dataged...</b>";
					$.ajax({						
						beforeSend : function() {						
							$("#viewReturn").html($loading);
						}						
					});
});
</script>

</html>