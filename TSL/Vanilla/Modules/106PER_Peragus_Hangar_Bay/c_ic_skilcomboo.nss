#include "k_inc_utility"

int StartingConditional() {
	if (((!GetHasSkill(0, GetPCSpeaker())) || GetLocalBoolean(OBJECT_SELF, 36))) {
		return 0;
	}
	int nParam1 = GetScriptParameter(1);
	if ((UT_ReturnSpikePartAmount(0) == nParam1)) {
		return 1;
	}
	return 0;
}
