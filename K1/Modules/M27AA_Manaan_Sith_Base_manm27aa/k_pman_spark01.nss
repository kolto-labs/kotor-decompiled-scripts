#include "k_inc_utility"

int StartingConditional() {
	if (GetGlobalBoolean("MAN_SSPARK1")) {
		return 0;
	}
	return 1;
}
