#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetItemPossessedBy(OBJECT_SELF, "g_i_pazdeck");
	SetGlobalBoolean("G_PazzakDeck", 1);
	TakeGoldFromCreature(100, oPC, 0);
	ActionGiveItem(oItem, oPC);
 }
