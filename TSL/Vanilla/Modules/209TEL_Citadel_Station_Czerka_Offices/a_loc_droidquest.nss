#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	SetLocalBoolean(OBJECT_SELF, nParam1, 1);
	SetGlobalNumber("301NAR_Droid_Quest", 4);
}
