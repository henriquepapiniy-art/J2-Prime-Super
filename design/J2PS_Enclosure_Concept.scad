// J2-Prime-Super — envelope and internal mock-up
// Conceptual OpenSCAD model. NOT a manufacturing drawing.
// All dimensions below are provisional placeholders in millimetres.

$fn = 48;

// External envelope — initial study values only; replace after module selection.
phone_w = 76;
phone_h = 151;
phone_t = 10.5;
corner_r = 9;

// Shell visualization
wall = 1.2;
front_lip = 0.9;
rear_cover_t = 1.0;

// Display opening placeholder
display_w = 68;
display_h = 139;
display_offset_y = 0.5;

// Simplified component blocks, positioned for packaging study only.
mainboard = [48, 57, 2.0];
battery   = [57, 76, 5.5];
subboard  = [48, 17, 1.6];
camera    = [22, 18, 7];
icecore   = [43, 50, 0.6];

show_shell = true;
show_display = true;
show_components = true;
show_back_cover = false;
explode = 0; // increase to separate layers for inspection

module rounded_box(x,y,z,r) {
    linear_extrude(height=z)
        offset(r=r)
            square([x-2*r,y-2*r], center=true);
}

module body_outline(z) {
    rounded_box(phone_w, phone_h, z, corner_r);
}

module shell() {
    difference() {
        body_outline(phone_t);
        translate([0,0,wall])
            body_outline(phone_t - wall + 0.05);
        // Display aperture — simplified rectangular opening.
        translate([0,display_offset_y,phone_t-front_lip])
            cube([display_w,display_h,front_lip+0.2], center=true);
        // USB-C opening at bottom edge.
        translate([0,-phone_h/2,phone_t/2])
            cube([10,wall*3,5], center=true);
        // 3.5 mm jack opening at top edge.
        translate([phone_w*0.24,phone_h/2,phone_t/2])
            rotate([90,0,0]) cylinder(d=4.2,h=wall*4,center=true);
    }
}

module block(x,y,z,px,py,pz) {
    translate([px,py,pz]) cube([x,y,z],center=true);
}

module components() {
    // Mainboard in upper-central region
    color([0.25,0.42,0.68,0.85])
        block(mainboard[0],mainboard[1],mainboard[2],
              0, phone_h*0.20, wall+mainboard[2]/2+explode);
    // Battery in central-lower region; no fastener or screw features.
    color([0.20,0.55,0.38,0.85])
        block(battery[0],battery[1],battery[2],
              0, -phone_h*0.12, wall+battery[2]/2+explode);
    // Bottom daughterboard
    color([0.72,0.48,0.20,0.9])
        block(subboard[0],subboard[1],subboard[2],
              0, -phone_h*0.42, wall+subboard[2]/2+explode);
    // Camera island
    color([0.40,0.40,0.45,0.9])
        block(camera[0],camera[1],camera[2],
              0, phone_h*0.42, wall+camera[2]/2+explode);
    // Thermal spreader above SoC zone — conceptual only
    color([0.72,0.72,0.78,0.75])
        block(icecore[0],icecore[1],icecore[2],
              0, phone_h*0.18, wall+mainboard[2]+icecore[2]/2+explode);
}

module display_panel() {
    color([0.12,0.20,0.30,0.75])
        translate([0,display_offset_y,phone_t+0.15+explode])
            cube([display_w,display_h,0.3],center=true);
}

module rear_cover() {
    color([0.12,0.12,0.16,0.85])
        translate([0,0,-rear_cover_t/2-explode])
            body_outline(rear_cover_t);
}

if (show_shell) color([0.18,0.18,0.22,0.45]) shell();
if (show_components) components();
if (show_display) display_panel();
if (show_back_cover) rear_cover();

// Reference note: coordinates are a packaging sketch, not component keep-outs.
