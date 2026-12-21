#include "k_inc_utility"

int StartingConditional() {
	object oPC = GetFirstPC();
	if ((GetIsInCombat(oPC) == 0)) {
		return 1;
	}
	else {
		return 0;
	}
}
