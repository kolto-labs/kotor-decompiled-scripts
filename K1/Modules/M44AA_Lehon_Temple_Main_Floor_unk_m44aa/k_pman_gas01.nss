#include "k_inc_utility"

int StartingConditional() {
	if (GetGlobalBoolean("MAN_GAS1")) {
		return 0;
	}
	return 1;
}
