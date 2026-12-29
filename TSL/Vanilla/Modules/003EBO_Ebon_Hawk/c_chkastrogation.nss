#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	if ((GetGlobalNumber("000_Astrogation") == nParam1)) {
		return 1;
	}
	return 0;
}
