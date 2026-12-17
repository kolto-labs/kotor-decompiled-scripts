#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(4, 5);
	UT_RemoveRepairParts(nAmount);
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_REPAIR_TARGETING_COMPUTER, 1);
	effect efAttackInc = EffectAttackIncrease(4, 0);
	ApplyEffectToObject(2, efAttackInc, OBJECT_SELF, 0.0);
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
