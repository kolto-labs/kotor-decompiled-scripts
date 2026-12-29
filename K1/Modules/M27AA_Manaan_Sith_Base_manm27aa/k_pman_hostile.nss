// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	ChangeToStandardFaction(OBJECT_SELF, 1);
 	GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0);
 	DelayCommand(0.1, ExecuteScript("k_ai_master", OBJECT_SELF, 3001));
 }
