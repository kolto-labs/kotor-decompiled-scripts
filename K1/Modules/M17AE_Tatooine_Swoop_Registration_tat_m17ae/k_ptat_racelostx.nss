// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 int StartingConditional() {
 	SetGlobalBoolean("tat_OfficialRace", 0);
 	if ((GetLostLastRaceGlobal() == 1) && (GetGlobalBoolean("tat_OfficialRace") == TRUE)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
