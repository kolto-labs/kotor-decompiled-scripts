#include "k_inc_utility"

int StartingConditional() {
	if (((!GetLocalBoolean(OBJECT_SELF, 50)) && (GetGlobalNumber("402DXN_Quest_Boma") >= 3))) {
		return 1;
	}
	return 0;
}
