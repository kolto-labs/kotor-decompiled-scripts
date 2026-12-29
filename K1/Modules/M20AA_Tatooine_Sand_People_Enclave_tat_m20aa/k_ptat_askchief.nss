#include "k_inc_tat"

 int StartingConditional() {
 	object oSpeaker = GetPCSpeaker();
 	object object3 = GetItemPossessedBy(oSpeaker, "tat20_gaffichief");
 	object oTat18_tuskanfac = GetObjectByTag("tat18_tuskanfac", 0);
 	if ((GetIsObjectValid(object3) == FALSE) && (GetIsEnemy(oSpeaker, oTat18_tuskanfac) == TRUE)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
