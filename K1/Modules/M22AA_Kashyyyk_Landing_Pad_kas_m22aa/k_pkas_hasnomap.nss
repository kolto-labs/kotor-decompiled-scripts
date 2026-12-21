#include "k_inc_kas"

int StartingConditional() {
	if ((GetStarMapRecievedGlobal() == 0)) {
		return 1;
	}
	else {
		return 0;
	}
}
