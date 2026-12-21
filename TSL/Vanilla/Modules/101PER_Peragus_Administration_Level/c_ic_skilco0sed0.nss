#include "k_inc_utility"

int StartingConditional() {
	if (((!GetHasSkill(0, GetPCSpeaker())) || (GetGlobalNumber("101PER_XP_Sedatives") > 0))) {
		return 0;
	}
	int nParam = GetScriptParameter(0);
	if ((UT_ReturnSpikePartAmount(0) == nParam)) {
		return 1;
	}
	return 0;
}
