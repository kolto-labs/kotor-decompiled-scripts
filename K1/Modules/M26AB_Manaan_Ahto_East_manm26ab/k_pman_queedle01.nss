#include "k_inc_man_old"

int StartingConditional() {
	if (((GetManaanRaceStateGlobal() == 3) && (GetQueedleStateGlobal() == 2))) {
		return 1;
	}
	else {
		return 0;
	}
}
