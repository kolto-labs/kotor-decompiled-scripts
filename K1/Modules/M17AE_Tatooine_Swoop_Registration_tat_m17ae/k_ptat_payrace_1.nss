// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 int StartingConditional() {
 	if ((GetRaceCompleteGlobal() == 1) && (GetRaceWonNotPaidGlobal() == 1)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
