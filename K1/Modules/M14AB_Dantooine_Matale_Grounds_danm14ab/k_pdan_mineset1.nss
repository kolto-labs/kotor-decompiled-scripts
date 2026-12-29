#include "k_inc_utility"

void main() {
	SetGlobalNumber("K_Geno_Zuulan", 2);
	object oPC = GetFirstPC();
	object oInvItem = GetFirstItemInInventory(oPC);
	while ((oInvItem != OBJECT_INVALID)) {
		if ((((GetTag(oInvItem) == "G_I_TRAPKIT004") || (GetTag(oInvItem) == "G_I_TRAPKIT005")) || (GetTag(oInvItem) == "G_I_TRAPKIT006"))) {
			UT_AlterItemStack(oInvItem, 1, 1);
			return;
		}
		oInvItem = GetNextItemInInventory(oPC);
	}
}
