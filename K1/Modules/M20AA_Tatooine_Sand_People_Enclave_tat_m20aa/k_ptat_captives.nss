#include "k_inc_tat"

 int StartingConditional() {
 	if (((((GetJawaCaptiveGlobal() == 1) || (GetIzizCaptiveGlobal() == 1)) || (GetGriffCaptiveGlobal() == 1)) || (GetMissionCaptiveGlobal() == 1))) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
