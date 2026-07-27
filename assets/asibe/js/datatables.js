(function($){
  window.asibeDataTable=function(selector,url,columns){
    return $(selector).DataTable({processing:true,serverSide:true,responsive:true,searchDelay:450,ajax:{url:url,type:'POST',data:function(d){return $.extend(d,ASIBE.csrfData());}},columns:columns,language:{processing:'Memuat data...',search:'Cari:',lengthMenu:'Tampilkan _MENU_',info:'Menampilkan _START_–_END_ dari _TOTAL_',infoEmpty:'Tidak ada data',zeroRecords:'Data tidak ditemukan',paginate:{first:'Awal',last:'Akhir',next:'Berikut',previous:'Sebelum'}}});
  };
})(jQuery);
