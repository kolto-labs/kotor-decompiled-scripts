// GetStringByStrRef hotfix

#include "k_inc_tat"

 int StartingConditional() {
 	if ((GetGlobalBoolean("kas_ChuundarDead") == TRUE) && (GetYukaSaidWookieesRevoltedGlobal() == 0)) {
 		SetYukaSaidWookieesRevoltedGlobal(1);
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
