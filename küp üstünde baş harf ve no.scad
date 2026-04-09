kup_kenar=20;
derinlik=20;
puruzsuzluk=100;
silindircap=3;
silindiryukseklik=20;
basharfboyut=10;
numaraboyut=10;

difference(){
    //Küp
    cube([kup_kenar,kup_kenar,kup_kenar]);
    
    //Baş Harf
    translate([8,5,6])
    rotate([90,0,0])
    linear_extrude(derinlik)
    text("i",
    size=basharfboyut);

    //Okul Numarası
    translate([15,3,6])
    rotate([90,0,90])
    linear_extrude(derinlik)
    text("02",
    size=numaraboyut,
    $fn=puruzsuzluk);

    //Ortadaki Silindir Delik
    translate([10,10,0])
    cylinder(h=silindiryukseklik,
    r=silindircap,
    $fn=puruzsuzluk);
}