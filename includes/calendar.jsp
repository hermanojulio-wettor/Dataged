<link href='web-files-new/calendar/core/main.css' rel='stylesheet' />
<link href='web-files-new/calendar/daygrid/main.css' rel='stylesheet' />
<script src='web-files-new/calendar/core/main.js'></script>
<script src='web-files-new/calendar/daygrid/main.js'></script>
<script src='web-files-new/calendar/core/pt-br.js'></script>

<script>
	$(document).ready(function() {
	    $.getJSON("ajax?getTarefasByLocal=${usuarioSessao.local}", function(event) {
	    	var calendarEl = document.getElementById('calendar');
	
			var calendar = new FullCalendar.Calendar(calendarEl, {
				locale : 'pt-br',
				plugins : [ 'dayGrid' ],
				events : event,
			});
	
			calendar.render();
	    });
	});
</script>

<div style="height: 600px; width:800px; margin: 0 auto;">
	<div id='calendar'></div>
</div>
<br>
<br>
<br>