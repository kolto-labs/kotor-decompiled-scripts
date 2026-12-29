#include "k_inc_tat"

 void main() {
 	object oPC = GetFirstPC();
 	object object3 = GetItemPossessedBy(OBJECT_SELF, "g_i_pazdeck");
 	ActionGiveItem(object3, oPC);
 }
