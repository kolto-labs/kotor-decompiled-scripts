// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 int StartingConditional() {
 	if (GetRaceWonNotPaidGlobal() == 1) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
