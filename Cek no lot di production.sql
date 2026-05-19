

begin
  declare @SRCH varchar(50),
  @KD_PRO varchar(20),
  @NM_PRO varchar(100),
  @QTY decimal(18,2),
  @QTY_EST decimal(18,2),
  @KD_PRO2 varchar(20),
  @QTY2 decimal(18,2),
  @NOBUKTI varchar(20),
  @PID integer,
  @ROWNUM integer

  create table #tbMenu(
    PID integer not null default autoincrement,
    NOBUKTI varchar(20) null,
    KD_PRO varchar(20) null,
    NM_PRO varchar(100) null,
    QTY decimal(18,2) null,
    QTY_EST decimal(18,2) null,
    ROWNUM integer null,
    primary key( PID) ,
    )
  create table #tbMenu1(
    NOBUKTI varchar(20) null,
    KD_PRO varchar(20) null,
    NM_PRO varchar(100) null,
    QTY decimal(18,2) null,
    QTY_EST decimal(18,2) null,
    )
set @SRCH  = '13L0045'
select distinct NOBUKTI from TbJobCard where NO_LOT like '%'+@SRCH+'%'
select a.KD_PRO,a.NM_PRO,a.QTY,a.QTY_EST from(
	select a.NOBUKTI,a.KD_PRO,c.NM_PRO,ISNULL(a.QTY,0)QTY,ISNULL(d.QTY_EST,0)QTY_EST from 
	TBJOBCARD a join
	OB_POR_DETAIL b on a.NOBUKTI = b.NOBUKTI and a.KD_PRO = b.KD_PRO join
    IM_PRODUCT c on a.KD_PRO = c.KD_PRO left outer join
    TbPOR_Est d on a.NOBUKTI = d.NOBUKTI and a.KD_PRO = d.KD_PRO 
	where a.NOBUKTI = @NOBUKTI and a.NO_LOT like '%'+@SRCH+'%'
		 union
          
	select a.NOBUKTI,a.KD_PRO,c.NM_PRO,ISNULL(a.QTY,0)QTY,ISNULL(d.QTY_EST,0)QTY_EST from 
	TBJOBCARD a join
	TbTDTI b on a.NOBUKTI = b.NOREFF and a.KD_PRO = b.KD_PRO join
    IM_PRODUCT c on a.KD_PRO = c.KD_PRO left outer join
    TbPOR_Est d on a.NOBUKTI = d.NOBUKTI and a.KD_PRO = d.KD_PRO 
	where a.NOBUKTI = @NOBUKTI and a.NO_LOT like '%'+@SRCH+'%'

) order by KD_PRO asc


end


  declare curs_nobukti dynamic scroll cursor for select distinct NOBUKTI from TbJobCard where NO_LOT like '%'+@SRCH+'%'
  open curs_nobukti
  fetch next curs_nobukti into @NOBUKTI
  while @@FETCH_STATUS = 0
    begin
      declare curs_kd_pro dynamic scroll cursor for select a.KD_PRO,a.NM_PRO,a.QTY,a.QTY_EST from(
          select a.NOBUKTI,a.KD_PRO,b.NM_PRO,a.QTY,c.QTY_EST from
            OB_POR_DETAIL as a join
            IM_PRODUCT as b on a.KD_PRO = b.KD_PRO left outer join
            TbPOR_Est as c on a.NOBUKTI = c.NOBUKTI and a.KD_PRO = c.KD_PRO union
          select NOBUKTI=a.NOREFF,a.KD_PRO,b.NM_PRO,a.QTY_TRL,c.QTY_EST from
            TbTDTI as a join
            IM_PRODUCT as b on a.KD_PRO = b.KD_PRO left outer join
            TbPOR_Est as c on a.NOREFF = c.NOBUKTI and a.KD_PRO = c.KD_PRO) as a where
          a.NOBUKTI = @NOBUKTI order by
          a.KD_PRO asc
      open curs_kd_pro
      fetch next curs_kd_pro into @KD_PRO,@NM_PRO,@QTY,@QTY_EST
      set @ROWNUM=1
      while @@FETCH_STATUS = 0
        begin
          insert into #tbMenu
            select @PID,@NOBUKTI,a.KD_PRO,a.NM_PRO,a.QTY,a.QTY_EST,ROWNUM=@ROWNUM from(
              select distinct a.NOBUKTI,a.KD_PRO,b.NM_PRO,a.QTY,c.QTY_EST from
                OB_POR_DETAIL as a join
                IM_PRODUCT as b on a.KD_PRO = b.KD_PRO left outer join
                TbPOR_Est as c on a.NOBUKTI = c.NOBUKTI and a.KD_PRO = c.KD_PRO union
              select NOBUKTI=a.NOREFF,a.KD_PRO,b.NM_PRO,a.QTY_TRL,c.QTY_EST from
                TbTDTI as a join
                IM_PRODUCT as b on a.KD_PRO = b.KD_PRO left outer join
                TbPOR_Est as c on a.NOREFF = c.NOBUKTI and a.KD_PRO = c.KD_PRO) as a where
              a.NOBUKTI = @NOBUKTI and a.KD_PRO = @KD_PRO order by
              a.KD_PRO asc
          if exists(select* from tbbomproddet where KD_PRO1 = @KD_PRO)
            begin
              insert into #tbMenu
                select @PID,@NOBUKTI,a.KD_PRO2,b.NM_PRO,Qty=(@QTY*a.Qty),c.QTY_EST,ROWNUM=@ROWNUM from
                  tbbomproddet as a join
                  IM_PRODUCT as b on a.KD_PRO2 = b.KD_PRO left outer join
                  TbPOR_Est as c on a.KD_PRO2 = c.KD_PRO where
                  a.KD_PRO1 = @KD_PRO
            end
          set @ROWNUM=@ROWNUM+1
          fetch next curs_kd_pro into @KD_PRO,@NM_PRO,@QTY,@QTY_EST end
      close curs_kd_pro
      deallocate cursor curs_kd_pro
      fetch next curs_nobukti into @NOBUKTI end
  close curs_nobukti
  select b.NO_LOT,a.NOBUKTI,a.KD_PRO,a.NM_PRO,b.NO_CARD,a.QTY,a.QTY_EST
 from #tbMenu a left join TbJobCard b on a.NOBUKTI = b.NOBUKTI and a.KD_PRO = b.KD_PRO
    --where b.NO_LOT is not null and b.FLTYPE = 'M'
	where b.NO_LOT like '%'+@SRCH+'%'  and b.FLTYPE = 'M'

order by PID asc
  deallocate cursor curs_nobukti
end

