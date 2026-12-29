// GetStringByStrRef hotfix

#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_man_swoop_early"

 int sub1() {
 	return GetGlobalBoolean("man_PlayerLostLast");
 }

 int StartingConditional() {
 	return (GetGlobalBoolean("MAN_JUST_RACED") && (sub1() == 1));
 }
