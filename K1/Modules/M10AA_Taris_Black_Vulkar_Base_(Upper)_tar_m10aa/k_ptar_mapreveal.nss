#include "k_inc_utility"

int StartingConditional() {
	if (GetGlobalBoolean("TAR_10AAREVEALED")) {
		return 0;
	}
	return 1;
}
