#include "k_inc_tat"

int StartingConditional() {
	object oPC = GetFirstPC();
	object oItem = GetItemPossessedBy(oPC, "tat20_banthafod");
	if ((GetDragonSpawnLocal() == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
