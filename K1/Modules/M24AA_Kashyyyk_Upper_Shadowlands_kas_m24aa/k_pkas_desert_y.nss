#include "k_inc_kas"

int StartingConditional() {
	object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	if ((GetDesertLocal(OBJECT_SELF) == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
