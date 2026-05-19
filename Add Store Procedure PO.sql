CREATE procedure DBA.spRFQView(@SRCH varchar(20))
/* RESULT ( column-name, ... ) */
begin
  --DECLARE @SRCH VARCHAR (20)
  --SET @SRCH = 'RFA-PUR-A5A'
  select a.NOBUKTI,a.TGL,a.REFF_PR,a.REFF_CONTACT,a.KD_PLG_SUP,b.NM_PLG from
    PO_RFQ_HEADER as a join ARAP_MASTER as b on a.KD_PLG_SUP = b.KD_PLG_SUP where
    a.STATUS = 'O' and a.NOBUKTI like '%'+@SRCH+'%'
end
