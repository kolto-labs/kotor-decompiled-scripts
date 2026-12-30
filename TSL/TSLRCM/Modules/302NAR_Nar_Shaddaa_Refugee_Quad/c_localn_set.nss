#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	if ((GetLocalNumber(OBJECT_SELF, nParam1) == nParam2)) {
		return 1;
	}
	return 0;
}
