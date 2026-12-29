// GetStringByStrRef hotfix

#include "k_inc_tat"

 int StartingConditional() {
 	if ((GetGlobalNumber("MAN_PLANET_PLOT") == 4) && (GetYukaSaidKoltoGoneLocal() == 0)) {
 		SetYukaSaidKoltoGoneLocal(1);
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
