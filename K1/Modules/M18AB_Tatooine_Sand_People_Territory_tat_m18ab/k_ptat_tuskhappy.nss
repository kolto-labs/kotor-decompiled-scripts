#include "k_inc_tat"

 int StartingConditional() {
 	if (((GetTuskenJobGlobal() == 1) && (GetGlobalBoolean("tat_TuskenMad") == 0))) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
