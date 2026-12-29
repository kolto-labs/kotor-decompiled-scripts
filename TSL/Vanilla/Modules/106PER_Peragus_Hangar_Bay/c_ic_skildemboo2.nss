#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	if (((!GetHasSkill(1, GetPCSpeaker())) || GetLocalBoolean(OBJECT_SELF, nParam1))) {
		return 0;
	}
	return 1;
}
