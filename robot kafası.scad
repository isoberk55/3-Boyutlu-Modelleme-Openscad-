$fn = 30;

color("Gold") {
    difference() {
        cube(40, center=true);

        translate([-10, -20, 5]) 
            rotate([90, 0, 0]) 
            cylinder(h=10, r=5, center=true);

        translate([10, -20, 5]) 
            rotate([90, 0, 0]) 
            cylinder(h=10, r=5, center=true);

        translate([0, -20, -10]) 
            cube([25, 10, 5], center=true);
    }
    
    translate([20, 0, 0]) 
        rotate([0, 90, 0]) 
        cylinder(h=5, r=10);

    translate([-20, 0, 0]) 
        rotate([0, -90, 0]) 
        cylinder(h=5, r=10);

    translate([0, 0, 20]) 
        cylinder(h=15, r=5);

    translate([0, 0, 35]) 
        sphere(r=10);
}