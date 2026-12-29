// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 int StartingConditional() {
 	if (GetRaceCompleteGlobal() == 0) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
