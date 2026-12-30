#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	if ((GetLocalBoolean(OBJECT_SELF, nParam1) && GetLocalBoolean(OBJECT_SELF, nParam2))) {
		return 1;
	}
	return 0;
}
