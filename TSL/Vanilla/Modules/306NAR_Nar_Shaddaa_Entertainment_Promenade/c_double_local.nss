#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	object object1 = OBJECT_SELF;
	if ((GetLocalBoolean(object1, nParam1) == FALSE) && (GetLocalBoolean(object1, nParam2) == FALSE)) {
		return 1;
	}
	return 0;
}
