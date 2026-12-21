#include "k_inc_utility"

int StartingConditional() {
	object oPC = GetFirstPC();
	int int1 = 0;
	object oInvItem = GetFirstItemInInventory(oPC);
	while ((oInvItem != OBJECT_INVALID)) {
		if ((((GetTag(oInvItem) == "G_I_TRAPKIT004") || (GetTag(oInvItem) == "G_I_TRAPKIT005")) || (GetTag(oInvItem) == "G_I_TRAPKIT006"))) {
			int1 = 1;
		}
		oInvItem = GetNextItemInInventory(oPC);
	}
	if ((int1 == 1)) {
		return 1;
	}
	else {
		return 0;
	}
}
