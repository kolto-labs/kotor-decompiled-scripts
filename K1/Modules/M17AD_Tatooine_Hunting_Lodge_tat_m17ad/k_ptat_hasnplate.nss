#include "k_inc_utility"

int StartingConditional() {
	object oPC = GetFirstPC();
	if ((UT_GetNumItems(oPC, "tat17_wraidplate") == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
