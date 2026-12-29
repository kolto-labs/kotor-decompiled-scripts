#include "k_inc_tat"

 int StartingConditional() {
 	if (((GetGlobalNumber("tat_AmbushDead") == 0) && (Random(3) == 0))) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
