#include "k_inc_man_old"

int StartingConditional() {
	if (((GetManaanRaceStateGlobal() > 0) && (GetManaanRaceStateGlobal() < 3))) {
		return 1;
	}
	else {
		return 0;
	}
}
