#include "k_inc_utility"

int StartingConditional() {
	int int1 = ((GetGlobalNumber("lev_elevator") == 1) && (GetGlobalNumber("LEV_LEVEL") != 2));
	return int1;
}
