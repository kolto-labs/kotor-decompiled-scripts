#include "k_inc_tat"

int StartingConditional() {
	object oPC = GetFirstPC();
	object oItem = GetItemPossessedBy(oPC, "tat20_banthafod");
	if (((GetIsObjectValid(oItem) == 1) && (GetBanthaFollowLocal() == 0))) {
		return 1;
	}
	else {
		return 0;
	}
}
