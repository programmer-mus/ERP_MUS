--call spCurrentStock('TGR','valve','200200','2','PRC-PUR-B4G0003')
ALTER procedure 
DBA.spCurrentStock(@LOKASI varchar(3),@SRCH varchar(20),@DEPT_ID varchar(20),@FLAG_FORM int,@NOBUKTI varchar(20))
as
begin
  declare @Tgl_From datetime,
  @Tgl_To datetime,
  @mmid integer
  --@SRCH varchar(20),
  --@LOKASI varchar(20),
  --@DEPT_ID varchar(20),
  --@FLAG_FORM varchar(2),
  --@NOBUKTI varchar(20)
  create table #TRANSAKSI(
    KD_PRO varchar(50) null,
    NM_PRO varchar(100) null,
    QTY_AWAL decimal(20,2) null,
    QTY_MASUK decimal(20,2) null,
    QTY_KELUAR decimal(20,2) null,
    )
  create table #MS_PRO(
    KD_PRO varchar(50) null,
    NM_PRO varchar(100) null,
    SATUAN varchar(20) null,
    )
  --set @SRCH = 'VALVE'
  --set @LOKASI = 'TGR'
  --set @DEPT_ID = '200200'
  --set @FLAG_FORM = '2'
  --set @NOBUKTI = 'PRQ-PUR-A4L0130'
  --set @Tgl_From=convert(date,(select period_trans from im_lokasi where period_trans <= GETDATE(*) and kd_lokasi = @kd))
  set @Tgl_From=convert(date,(select DefaultValue from TBDEFAULT where IDDefault = 'MonthProcessCogs'))
  set @Tgl_To=convert(date,(GETDATE(*)))
  if @FLAG_FORM = 1 --(PR)
    begin
      if @DEPT_ID = '200200' or @DEPT_ID = '300300' or @DEPT_ID = '600600' /*Production Division (PPIS)*/ /*Quality Assurance*/ /*PROCUREMENT*/
        begin
          insert into #MS_PRO
            select KD_PRO,NM_PRO,SATUAN from IM_PRODUCT where(KD_GROUP not in( '90','99') and NM_PRO like '%'+@SRCH+'%' or KD_PRO like '%'+@SRCH+'%')
        end
      else if @DEPT_ID = '100100' /*Marketing Division*/
          begin
            insert into #MS_PRO
              select KD_PRO,NM_PRO,SATUAN from IM_PRODUCT where(KD_GROUP in( '10','20','40','50') and NM_PRO like '%'+@SRCH+'%' or KD_PRO like '%'+@SRCH+'%')
          end
        else if @DEPT_ID = '800800' or @DEPT_ID = '500500' or @DEPT_ID = '000000' /*IT*/ /*HR & GA*/ /*Director*/
            begin
              insert into #MS_PRO
                select KD_PRO,NM_PRO,SATUAN from IM_PRODUCT where(KD_GROUP = '99' and NM_PRO like '%'+@SRCH+'%' or KD_PRO like '%'+@SRCH+'%')
            end
    end
  else if @FLAG_FORM = 0 --(RFQ)
      begin
        insert into #MS_PRO
          select a.KD_PRO,b.NM_PRO,b.SATUAN from PO_RFQ_DETAIL as a join IM_PRODUCT as b on a.KD_PRO = b.KD_PRO where
            a.NOBUKTI = @NOBUKTI
      end
    else if @FLAG_FORM = 2 --(RFQ Insert)
        begin
          insert into #MS_PRO
            select a.KD_PRO,b.NM_PRO,b.SATUAN from PO_PR_DETAIL as a join IM_PRODUCT as b on a.KD_PRO = b.KD_PRO where
              a.NOBUKTI = @NOBUKTI
        end
      else if @FLAG_FORM = 3 --(PO)
          begin
            insert into #MS_PRO
              select a.KD_PRO,b.NM_PRO,b.SATUAN from PO_PO_DETAIL as a join IM_PRODUCT as b on a.KD_PRO = b.KD_PRO where
                a.NOBUKTI = @NOBUKTI
          end
        else if @FLAG_FORM = 4 --(Price Comp)
            begin
              insert into #MS_PRO
                select a.KD_PRO,b.NM_PRO,b.SATUAN from PO_RFQ_DETAIL as a join IM_PRODUCT as b on a.KD_PRO = b.KD_PRO where
                  a.NOBUKTI = @NOBUKTI
            end
  insert into #TRANSAKSI
    -- ============= AWAL ================= --  
    select IP.KD_PRO,IP.NM_PRO,QTY_AWAL=ISNULL(TCC.BEGINSTOCK,0),QTY_MASUK=0,QTY_KELUAR=0 from
      #MS_PRO as IP join
      TBCOGSCURR as TCC on IP.KD_PRO = TCC.KD_PRO where
      TCC.KD_LOKASI = @LOKASI union all
    select ITD.KD_PRO,IP.NM_PRO,QTY_AWAL=0,QTY_MASUK=ISNULL(ITD.QTY,0),QTY_KELUAR=0 from
      IM_TRANS_DETAIL as ITD join
      IM_TRANS_HEADER as ITH on ITD.KD_LOKASI = @LOKASI and
      ITD.NOBUKTI = ITH.NOBUKTI and
      "DATE"(ITH.TGL) between @Tgl_From and @Tgl_To and
      ITH.TIPE_TRANS in( 'PDA','PDB','PDC','PDD','PDE','PDF','MRA','MRB','MRC','MRD','MRN','MRY','KOR+') join
      #MS_PRO as IP on ITD.KD_PRO = IP.KD_PRO union all
    select ITD.KD_PRO,IP.NM_PRO,QTY_AWAL=0,QTY_MASUK=ISNULL(ITD.QTY,0),QTY_KELUAR=0 from
      IM_TRANS_DETAIL as ITD join
      IM_TRANS_HEADER as ITH on ITD.NOBUKTI = ITH.NOBUKTI and
      "DATE"(ITH.TGL) between @Tgl_From and @Tgl_To and
      ITH.KD_LOKASI2 = @LOKASI and
      ITH.TIPE_TRANS = 'TRAN' join
      #MS_PRO as IP on ITD.KD_PRO = IP.KD_PRO union all
    select ITD.KD_PRO,IP.NM_PRO,QTY_AWAL=0,QTY_MASUK=0,QTY_KELUAR=ISNULL(ITD.QTY,0) from
      IM_TRANS_DETAIL as ITD join
      IM_TRANS_HEADER as ITH on ITD.NOBUKTI = ITH.NOBUKTI and
      "DATE"(ITH.TGL) between @Tgl_From and @Tgl_To and
      ITH.TIPE_TRANS = 'TRAN' and
      ITH.KD_LOKASI = @LOKASI join
      #MS_PRO as IP on ITD.KD_PRO = IP.KD_PRO union all
    select ITD.KD_PRO,IP.NM_PRO,QTY_AWAL=0,QTY_MASUK=0,QTY_KELUAR=ISNULL(ITD.QTY,0) from
      IM_TRANS_DETAIL as ITD join
      IM_TRANS_HEADER as ITH on ITD.KD_LOKASI = @LOKASI and
      ITD.NOBUKTI = ITH.NOBUKTI and
      "DATE"(ITH.TGL) between @Tgl_From and @Tgl_To and
      ITH.TIPE_TRANS in( 'MRG','MRH','MRI','MRJ','MRK','MRL','MRM','MRS','KOR-') join
      #MS_PRO as IP on ITD.KD_PRO = IP.KD_PRO union all
    select ODD.KD_PRO,IP.NM_PRO,QTY_AWAL=0,QTY_MASUK=0,QTY_KELUAR=ISNULL(ODD.QTY,0) from
      OB_DO_DETAIL as ODD join
      OB_DO_HEADER as ODH on ODD.KD_LOKASI = @LOKASI and
      ODD.NOBUKTI = ODH.NOBUKTI and
      "DATE"(ODH.TGL) between @Tgl_From and @Tgl_To join
      #MS_PRO as IP on ODD.KD_PRO = IP.KD_PRO
  if @FLAG_FORM = 0 --(PR)
    begin
      select a.NOBUKTI,
          a.NOLINE,
          a.KD_PRO,
          BALANCE_QTY=ISNULL(c.BALANCE_QTY,0),
          QTY=ISNULL(a.QTY,0),
          OST_QTY=ISNULL(a.OST_QTY,0),
          a.EAD,
          a.CURR_ID,
          HARGA=ISNULL(a.HARGA,0),
          a.PID from
          PO_RFQ_DETAIL as a join
          #MS_PRO as b on a.KD_PRO = b.KD_PRO left outer join
          (select KD_PRO,
            AWAL=SUM(QTY_AWAL),
            MASUK=SUM(QTY_MASUK),
            KELUAR=SUM(QTY_KELUAR),
            BALANCE_QTY=SUM(QTY_AWAL)+SUM(QTY_MASUK)-SUM(QTY_KELUAR) from
            #TRANSAKSI group by KD_PRO) as c on a.KD_PRO = c.KD_PRO where
          a.NOBUKTI = @NOBUKTI order by
          a.PID asc
    end
  else if @FLAG_FORM = 1 --(RFQ VIEW)
      begin
select x.KD_PRO,x.NM_PRO,z.AWAL,z.MASUK,z.KELUAR,z.BALANCE_QTY from
        #MS_PRO as x left outer join
        (select KD_PRO,
          AWAL=SUM(QTY_AWAL),
          MASUK=SUM(QTY_MASUK),
          KELUAR=SUM(QTY_KELUAR),
          BALANCE_QTY=SUM(QTY_AWAL)+SUM(QTY_MASUK)-SUM(QTY_KELUAR) from
          #TRANSAKSI group by KD_PRO) as z on x.KD_PRO = z.KD_PRO order by
        z.KD_PRO asc        


      end
    else if @FLAG_FORM = 2 --(RFQ INSERT)
        begin
          select distinct a.NOLINE,
            a.KD_PRO,
            b.NM_PRO,
            QTY=ISNULL(a.QTY,0),
            BALANCE_QTY=ISNULL(c.BALANCE_QTY,0),
            OST_QTY=ISNULL(a.OST_QTY,0),
            EAD="DATE"(a.EAD),
            a.KETERANGAN from
            PO_PR_DETAIL as a join
            #MS_PRO as b on a.KD_PRO = b.KD_PRO left outer join
            (select KD_PRO,
              AWAL=SUM(QTY_AWAL),
              MASUK=SUM(QTY_MASUK),
              KELUAR=SUM(QTY_KELUAR),
              BALANCE_QTY=SUM(QTY_AWAL)+SUM(QTY_MASUK)-SUM(QTY_KELUAR) from
              #TRANSAKSI group by KD_PRO) as c on b.KD_PRO = c.KD_PRO where
            a.NOBUKTI = @NOBUKTI order by
            a.NOLINE asc
        end
      else if @FLAG_FORM = 3 --(PO)
          begin
            select a.PID,
              a.NOLINE,
              a.KD_PRO,
              b.NM_PRO,
              SATUAN=d.NM_SATUAN,
              a.QTY,
              c.BALANCE_QTY,
              a.OST_QTY,
              a.HARGA,
              a.CURR_ID,
              a.RATE_CURR,
              TTL_PRICE=((a.QTY)*(a.HARGA)),
              a.EAD,
              a.QTY_REV,
              a.POT,
              DISC_VALUE=((TTL_PRICE)*((a.POT)/100)),
              a.REFF_PR,
              a.QTY_RETUR,
              a.QTY_ADJ from
              PO_PO_DETAIL as a join
              #MS_PRO as b on a.KD_PRO = b.KD_PRO left outer join
              (select KD_PRO,
                AWAL=SUM(QTY_AWAL),
                MASUK=SUM(QTY_MASUK),
                KELUAR=SUM(QTY_KELUAR),
                BALANCE_QTY=SUM(QTY_AWAL)+SUM(QTY_MASUK)-SUM(QTY_KELUAR) from
                #TRANSAKSI group by KD_PRO) as c on a.KD_PRO = c.KD_PRO join
              IM_SATUAN as d on b.SATUAN = d.KD_SATUAN where
              a.NOBUKTI = @NOBUKTI order by
              a.PID asc,a.KD_PRO asc
          end
        else if @FLAG_FORM = 4 --(Price Comp)
            begin
            end
end
--select * from PO_RFQ_HEADER order by TGL desc
--select * from PO_PR_HEADER order by TGL desc
--select * from PO_PO_HEADER order by TGL desc
