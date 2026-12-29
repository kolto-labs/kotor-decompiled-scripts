#include "k_inc_utility"

int StartingConditional() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	if ((GetLocalBoolean(OBJECT_SELF, nParam1) && (GetSkillRank(3, GetPCSpeaker()) > nParam2))) {
		return 1;
	}
	return 0;
}
