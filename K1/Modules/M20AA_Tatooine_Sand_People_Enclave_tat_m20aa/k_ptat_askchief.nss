#include "k_inc_tat"

int StartingConditional() {
	object oSpeaker = GetPCSpeaker();
	object oItem = GetItemPossessedBy(oSpeaker, "tat20_gaffichief");
	object oTat18_tuskanfac = GetObjectByTag("tat18_tuskanfac", 0);
	if (((GetIsObjectValid(oItem) == 0) && (GetIsEnemy(oSpeaker, oTat18_tuskanfac) == 1))) {
		return 1;
	}
	else {
		return 0;
	}
 }
