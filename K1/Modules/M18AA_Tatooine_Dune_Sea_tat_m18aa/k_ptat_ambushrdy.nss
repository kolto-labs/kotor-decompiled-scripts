#include "k_inc_tat"

int StartingConditional() {
	if ((GetGammoreanAmbushLocal(OBJECT_SELF) == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
