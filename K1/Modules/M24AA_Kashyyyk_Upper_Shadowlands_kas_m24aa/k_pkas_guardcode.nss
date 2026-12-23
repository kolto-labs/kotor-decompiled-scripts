#include "k_inc_kas"

int StartingConditional() {
	if ((GetPoacherAlarmLocal(OBJECT_SELF) == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
