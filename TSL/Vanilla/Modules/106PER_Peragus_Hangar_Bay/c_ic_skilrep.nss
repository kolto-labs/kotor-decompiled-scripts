#include "k_inc_utility"

int StartingConditional() {
	if ((!GetHasSkill(5, GetPCSpeaker()))) {
		return 0;
	}
	int nParam1 = GetScriptParameter(1);
	if ((UT_ReturnSpikePartAmount(5) >= nParam1)) {
		return 1;
	}
	return 0;
}
