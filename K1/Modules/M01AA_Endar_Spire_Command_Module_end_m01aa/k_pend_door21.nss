#include "k_inc_end"

void main() {
	SetLocked(OBJECT_SELF, 0);
	ActionOpenDoor(OBJECT_SELF);
	SetTraskState(TRASK_LEVEL_DONE);
	DestroyObject(GetCarth(), 0.0, 0, 0.0);
}
