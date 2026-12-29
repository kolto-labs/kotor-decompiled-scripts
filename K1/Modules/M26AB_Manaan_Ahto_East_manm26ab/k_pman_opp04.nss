// GetStringByStrRef hotfix

#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_man_swoop_early"

 void sub1(int intParam1) {
 	SetGlobalNumber("MAN_SWOOP_OPP", intParam1);
 }

 void main() {
 	sub1(QUEEDLE_CHAMP);
 }
