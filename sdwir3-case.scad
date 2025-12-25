$fn = 120;

module rounded_cube_4edges(width, depth, height, r) {
    assert(r >= 0);
    assert(width  > 2*r);
    assert(depth > 2*r);

    hull() {
        translate([r, r, 0])
            cylinder(h = height, r = r, $fn = 64);

        translate([width - r, r, 0])
            cylinder(h = height, r = r, $fn = 64);

        translate([r, depth - r, 0])
            cylinder(h = height, r = r, $fn = 64);

        translate([width - r, depth - r, 0])
            cylinder(h = height, r = r, $fn = 64);
    }
}

module dummy() {
    rounded_cube_4edges(27, 30, 4, 5);
    translate([0, 15, 0])
        cube([27, 15, 4]);
}


difference() {
    rounded_cube_4edges(33, 30, 10, 2);
    translate([3, 0, 3])
        dummy();
    translate([33/2-20/2, 0, 3])
        cube([20, 5, 4]); 
    translate([12+3, 27/2, 0])
        cube([15+3, 15+3, 3]);
}