// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 void main() {
 	object oPC = GetFirstPC();
 	object oTat17_race_wp_02 = GetWaypointByTag("tat17_race_wp_02");
 	AssignCommand(oPC, JumpToObject(oTat17_race_wp_02, 1));
 	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
 }
