#include "k_inc_utility"

void main() {
	if (GetGlobalBoolean("Tar_HawkSec")) {
		SetLocked(OBJECT_SELF, 0);
		ActionOpenDoor(OBJECT_SELF);
	}
}
