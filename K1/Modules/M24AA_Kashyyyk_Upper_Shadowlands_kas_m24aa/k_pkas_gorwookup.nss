#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oKas24_gorwook_01 = GetObjectByTag("kas24_gorwook_01", 0);
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!GetIsInCombat(oEntering)))) {
		if ((GetIsObjectValid(oKas24_gorwook_01) == 1)) {
			UT_NPC_InitConversation("kas24_gorwook_01", "", OBJECT_INVALID);
		}
		else {
			UT_NPC_InitConversation("kas24_baskettalk", "", OBJECT_INVALID);
		}
	}
}
