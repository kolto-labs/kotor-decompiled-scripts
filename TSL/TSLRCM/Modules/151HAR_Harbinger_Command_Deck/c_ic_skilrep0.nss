#include "k_inc_utility"

int StartingConditional() {
	if ((!GetHasSkill(5, GetPCSpeaker()))) {
		return 0;
	}
	int nParam = GetScriptParameter(0);
	if ((UT_ReturnSpikePartAmount(5) == nParam)) {
		return 1;
	}
	return 0;
}
