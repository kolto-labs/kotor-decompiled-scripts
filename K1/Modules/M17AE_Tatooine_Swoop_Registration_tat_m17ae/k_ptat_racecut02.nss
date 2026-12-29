// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 void main() {
 	object oTat17_04sfanf_01 = GetObjectByTag("tat17_04sfanf_01", 0);
 	object oTat17_04swoop_01 = GetObjectByTag("tat17_04swoop_01", 0);
 	AssignCommand(oTat17_04sfanf_01, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
 	AssignCommand(oTat17_04swoop_01, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
 }
