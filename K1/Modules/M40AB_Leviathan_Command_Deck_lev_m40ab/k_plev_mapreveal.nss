#include "k_inc_utility"

int StartingConditional() {
	if (GetGlobalBoolean("LEV_40ABREVEALED")) {
		return 0;
	}
	return 1;
}
