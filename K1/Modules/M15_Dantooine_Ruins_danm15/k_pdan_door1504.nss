#include "k_inc_dan"

void main() {
	if ((GetGlobalBoolean("DAN_LIFE_DONE") && GetGlobalBoolean("DAN_DEATH_DONE"))) {
		SetLocked(OBJECT_SELF, 0);
		ActionOpenDoor(OBJECT_SELF);
	}
}
