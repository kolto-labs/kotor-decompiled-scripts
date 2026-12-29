// GetStringByStrRef hotfix

#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_man_swoop_early"

 int sub1() {
 	return GetGlobalNumber("man_ManaanRaceState");
 }

 int StartingConditional() {
 	if ((sub1() > 0) && (sub1() < 3)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
