// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 void main() {
 	object oPC = GetFirstPC();
 	TakeGoldFromCreature(100, oPC, 0);
 }
