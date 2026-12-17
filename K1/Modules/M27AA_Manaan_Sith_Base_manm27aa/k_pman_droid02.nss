#include "k_inc_utility"

int StartingConditional() {
	if (GetGlobalBoolean("MAN_RDROID")) {
		return 0;
	}
	return 1;
}
