// GetStringByStrRef hotfix

#include "k_inc_tat"

 int StartingConditional() {
 	if ((GetGlobalNumber("man_ManaanRaceState") == 3) && (GetYukaSaidSwoopChampionLocal() == 0)) {
 		SetYukaSaidSwoopChampionLocal(1);
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
