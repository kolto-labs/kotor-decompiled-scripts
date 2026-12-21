#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetItemPossessedBy(OBJECT_SELF, "g_i_pazdeck");
	ActionGiveItem(oItem, oPC);
 }
