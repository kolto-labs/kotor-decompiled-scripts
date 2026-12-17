#include "k_inc_utility"

int StartingConditional() {
	object oPC = GetFirstPC();
	if ((UT_GetNumItems(oPC, "tat18_dragonprl") == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
