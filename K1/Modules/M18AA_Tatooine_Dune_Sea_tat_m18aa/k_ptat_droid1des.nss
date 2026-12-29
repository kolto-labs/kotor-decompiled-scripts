#include "k_inc_tat"

 int StartingConditional() {
 	object oTat18_10droid_01 = GetObjectByTag("tat18_10droid_01", 0);
 	if ((GetIsObjectValid(oTat18_10droid_01) == 0)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
