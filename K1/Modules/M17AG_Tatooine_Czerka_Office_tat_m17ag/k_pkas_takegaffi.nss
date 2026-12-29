#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object object3 = GetItemPossessedBy(oPC, "tat20_gaffistick");
	if (GetIsObjectValid(object3) == TRUE) {
		GiveGoldToCreature(oPC, (GetNumStackedItems(object3) * 50));
		UT_AlterItemStack(object3, GetNumStackedItems(object3), 1);
	}
}
