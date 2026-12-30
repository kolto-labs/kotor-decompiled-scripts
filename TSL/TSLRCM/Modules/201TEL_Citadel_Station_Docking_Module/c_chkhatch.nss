#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	if ((GetGlobalNumber("101PER_Open_Hatch") == nParam1)) {
		return 1;
	}
	return 0;
}
