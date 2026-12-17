#include "k_inc_utility"

int StartingConditional() {
	if (GetGlobalBoolean("MAN_FDROID")) {
		return 0;
	}
	return 1;
}
