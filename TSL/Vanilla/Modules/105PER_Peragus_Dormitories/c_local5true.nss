#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	int nParam3 = GetScriptParameter(3);
	int nParam4 = GetScriptParameter(4);
	int nParam5 = GetScriptParameter(5);
	if (((((GetLocalBoolean(OBJECT_SELF, nParam1) || GetLocalBoolean(OBJECT_SELF, nParam2)) || GetLocalBoolean(OBJECT_SELF, nParam3)) || GetLocalBoolean(OBJECT_SELF, nParam4)) || GetLocalBoolean(OBJECT_SELF, nParam5))) {
		return 1;
	}
	else {
		return 0;
	}
}
