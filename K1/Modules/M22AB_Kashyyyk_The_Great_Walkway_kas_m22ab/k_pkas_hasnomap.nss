#include "k_inc_kas"

int StartingConditional() {
	if ((GetStarMapRecievedGlobal() == 1)) {
		return 0;
	}
	else {
		return 1;
	}
}
