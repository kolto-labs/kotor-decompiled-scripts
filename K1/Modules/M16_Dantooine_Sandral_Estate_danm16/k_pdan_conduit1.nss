#include "k_inc_utility"

int StartingConditional() {
	if (GetGlobalBoolean("DAN_CONDUIT1")) {
		return 0;
	}
	return 1;
}
