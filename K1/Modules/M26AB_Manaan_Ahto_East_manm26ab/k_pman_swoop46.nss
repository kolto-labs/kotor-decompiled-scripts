// GetStringByStrRef hotfix

#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_man_swoop_early"

 int sub1() {
 	return GetGlobalNumber("man_ManaanRaceState");
 }

 int StartingConditional() {
 	return (sub1() == 3);
 }
