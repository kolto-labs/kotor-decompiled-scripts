#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

int StartingConditional() {
	if (GetStarMapRecievedGlobal() == 1) {
		return 0;
	}
	else {
		return 1;
	}
}
