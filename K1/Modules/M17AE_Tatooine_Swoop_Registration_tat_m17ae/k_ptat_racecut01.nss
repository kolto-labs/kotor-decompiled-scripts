// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 void main() {
 	object oPC = GetFirstPC();
 	object oTat17_04sfanf_01 = GetObjectByTag("tat17_04sfanf_01", 0);
 	object oTat17_04swoop_01 = GetObjectByTag("tat17_04swoop_01", 0);
 	object oTat17_race_wp_01 = GetWaypointByTag("tat17_race_wp_01");
 	object oTat17_race_wp_02 = GetWaypointByTag("tat17_race_wp_02");
 	SetGlobalBoolean("tat_OfficialRace", 0);
 	ActionPauseConversation();
 	AssignCommand(oTat17_04sfanf_01, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
 	AssignCommand(oTat17_04swoop_01, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1));
 	AssignCommand(oTat17_04sfanf_01, SetFacingPoint(GetPosition(oTat17_race_wp_02)));
 	AssignCommand(oTat17_04swoop_01, SetFacingPoint(GetPosition(oTat17_race_wp_02)));
 	AssignCommand(oPC, ClearAllActions());
 	AssignCommand(oPC, ActionJumpToObject(oTat17_race_wp_01, 1));
 	AssignCommand(oPC, ActionMoveToObject(oTat17_race_wp_02, 0, 1.0));
 	DelayCommand(3.0, ActionResumeConversation());
 }
