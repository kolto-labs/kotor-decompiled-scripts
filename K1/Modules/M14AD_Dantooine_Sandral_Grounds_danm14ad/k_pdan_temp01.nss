#include "k_inc_utility"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 3) == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, 3, 1);
		CreateItemOnObject("g_i_drdutldev012", GetPCSpeaker(), 1);
		GiveGoldToCreature(GetPCSpeaker(), 400);
	}
}
