#include "k_inc_utility"

int StartingConditional() {
	if (GetGlobalBoolean("TAR_10ACREVEALED")) {
		return 0;
	}
	return 1;
}
