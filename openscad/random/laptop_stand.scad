

base_width = 100;
base_length = 150;
base_height = 35;

wall_width = 5;
wall_height = 60;
wall_top_length = 100;

base_thikness = 4;
small_offset = 1;

difference() {
  cube([base_width, base_length, base_height], center=true);

  cube([base_width - base_thikness * 2, base_length + small_offset, base_height - base_thikness * 2], center=true);
}

module wall(base_height = base_height, wall_height = wall_height, wall_width = wall_width, wall_top_length = wall_top_length) {
  translate([0, 0, base_height / 2]) {
    hull() {
      translate([0, 0, wall_height]) {
        linear_extrude(1) {
          square([wall_width, wall_top_length], center=true);
        }
      }
      linear_extrude(1) {
        square([wall_width, base_length], center=true);
      }
    }
  }
}

module wall_light(wall_width = wall_width) {
  difference() {
    wall();
    translate([0, 0, -5])
      wall(wall_width=wall_width + small_offset);
  }
}

module wall_with_cuts() {
  cuts_offset = 7;
  cuts_count = 17;
  intersection() {
    wall(wall_width=wall_width + small_offset);
    union() {
      for (i = [0:cuts_count]) {
        translate([0, i * (cuts_offset + small_offset)]) {
          wall_light();
        }
      }

      for (i = [0:cuts_count]) {
        translate([0, -i * (cuts_offset + small_offset)]) {
          wall_light();
        }
      }
    }
  }
}

module wall_with_cuts_forsed() {
  wall_with_cuts();
  difference() {
    wall();

    translate([0, 0, base_height / 2]) {
      hull() {
        translate([0, 0, wall_height - 10]) {
          linear_extrude(1) {
            square([wall_width + small_offset, wall_top_length - 10], center=true);
          }
        }
        linear_extrude(1) {
          square([wall_width + small_offset, base_length - 20], center=true);
        }
      }
    }
  }
}

wall_spacing = 35;

translate([-wall_spacing / 2, 0, 0]) {
  wall_with_cuts_forsed();
}

translate([wall_spacing / 2, 0, 0]) {
  wall_with_cuts_forsed();
}
