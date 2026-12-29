#include "k_inc_utility"

int StartingConditional() {
	object oPC = GetFirstPC();
	object oInvItem = GetFirstItemInInventory(oPC);
	while ((oInvItem != OBJECT_INVALID)) {
		if ((((GetTag(oInvItem) == "G_I_TRAPKIT004") || (GetTag(oInvItem) == "G_I_TRAPKIT005")) || (GetTag(oInvItem) == "G_I_TRAPKIT006"))) {
			UT_AlterItemStack(oInvItem, 1, 1);
			return 1;
		}
		oInvItem = GetNextItemInInventory(oPC);
	}
	return 0;
}
