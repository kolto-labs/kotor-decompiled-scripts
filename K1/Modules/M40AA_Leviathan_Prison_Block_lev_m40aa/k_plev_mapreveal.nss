#include "k_inc_utility"

int StartingConditional() {
	if (GetGlobalBoolean("LEV_40AAREVEALED")) {
		return 0;
	}
	return 1;
}
