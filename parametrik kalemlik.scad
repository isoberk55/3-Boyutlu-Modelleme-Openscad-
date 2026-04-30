//Parametreler
bolme_sayisi = 3;       // Bölme sayısını belirleyen değişken.
bolme_genisligi = 30;   // Bölme genişliğini belirleyen değişken.
duvar = 2;              // Duvar kalınlığını belirleyen değişken.
yukseklik = 60;         // Kalemlik yüksekliğini belirleyen değişken.

toplam_genislik=bolme_sayisi*(bolme_genisligi+duvar)+duvar;
toplam_derinlik=bolme_genisligi+(duvar*2); 
difference(){
    dis_kasa();
    delikler();
}
module dis_kasa(){
    cube([toplam_genislik, toplam_derinlik, yukseklik]);
}
module delikler(){
    // For döngüsü: 1)Bölmeleri yan yana otomatik olarak oyar.
    //              2)'i' değişkeni 0'dan başlayarak bölme_sayisi kadar döner.
    //              3)Bu sayede her bir bölmeyi tek tek kodlamak yerine döngüyle otomatik oluşturuyoruz.
    for (i = [0:bolme_sayisi-1]){
        translate([duvar+i*(bolme_genisligi+duvar),duvar,duvar])
        cube([bolme_genisligi,bolme_genisligi,yukseklik]);
    }
}