#include "k_inc_tat"

 int StartingConditional() {
 	if ((GetGlobalBoolean("tat_HunterDead") == 1)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
