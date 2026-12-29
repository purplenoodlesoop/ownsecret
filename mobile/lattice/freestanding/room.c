// Where a page puts what it hands over and finds what it gets back.

#include <stddef.h>
#include <stdint.h>

static uint8_t room[64 * 1024];

__attribute__((export_name("lattice_room"))) uint8_t *lattice_room(void) {
  return room;
}

__attribute__((export_name("lattice_room_size"))) size_t lattice_room_size(
    void) {
  return sizeof room;
}
