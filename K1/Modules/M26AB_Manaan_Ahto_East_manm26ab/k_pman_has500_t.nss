// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 void main() {
 	object oPC = GetFirstPC();
 	UT_LightMed(oPC);
 	TakeGoldFromCreature(500, oPC, 0);
 }
