select a.PrdID KODE_PRODUKSI,
CONVERT(CHAR(20),d.PrdDate, 105)TANGGAL,
f.shiftnm SHIFT,
d.operatorid NIK,
e.NAMA_KARYAWAN,
g.workstnm WORKSTATION,
h.nm_pro PRODUK,
c.NG,
c.OK,
(c.NG+c.OK)QTY
 from tbproductionTm a join 
tbproductionDet b on a.prdid=b.prdid join 
tbproductionrslt c on b.pid1=c.pid1 join
tbproduction d on a.prdid=d.prdid join 
tbkaryawan e on a.nik = e.nik join
tbshift f on d.shiftid = f.shiftid join
tbworkstation g on d.workstid = g.workstid join
im_product h on c.kd_pro = h.kd_pro
order by a.prdid, d.prddate









