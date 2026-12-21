#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetItemPossessedBy(oPC, "tat20_gaffistick");
	if ((GetIsObjectValid(oItem) == 1)) {
		GiveGoldToCreature(oPC, (GetNumStackedItems(oItem) * 50));
		UT_AlterItemStack(oItem, GetNumStackedItems(oItem), 1);
	}
}
