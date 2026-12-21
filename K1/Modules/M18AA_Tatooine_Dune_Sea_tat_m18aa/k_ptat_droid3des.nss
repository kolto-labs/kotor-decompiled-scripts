#include "k_inc_tat"

int StartingConditional() {
	object oTat18_10droid_03 = GetObjectByTag("tat18_10droid_03", 0);
	if ((GetIsObjectValid(oTat18_10droid_03) == 0)) {
		return 1;
	}
	else {
		return 0;
	}
 }
