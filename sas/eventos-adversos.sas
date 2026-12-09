/* Eventos adversos - practica SAS, datos falsos inventados para aprender */
/* Dominio AE estilo SDTM: un renglon por evento */

data eventos_adversos;
  input USUBJID $ AETERM $ AESEV $ AESER $;
  datalines;
001 Dolor_de_cabeza Leve No
002 Nausea Moderada No
003 Fatiga Leve No
004 Mareo Moderada No
005 Dolor_de_cabeza Grave Si
006 Nausea Leve No
;
run;

/* Ver la tabla completa */
proc print data=eventos_adversos;
run;

/* Contar cuantos hubo de cada evento, de cada severidad y cuantos serios */
proc freq data=eventos_adversos;
  tables AETERM AESEV AESER;
run;
