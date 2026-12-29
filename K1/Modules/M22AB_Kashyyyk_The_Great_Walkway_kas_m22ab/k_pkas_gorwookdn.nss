#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oKas22_gorwook_01 = GetObjectByTag("kas22_gorwook_01", 0);
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering)) {
		if (GetIsObjectValid(oKas22_gorwook_01) == TRUE) {
			UT_NPC_InitConversation("kas22_gorwook_01", "", OBJECT_INVALID);
		}
		else {
			UT_NPC_InitConversation("kas22_baskettalk", "", OBJECT_INVALID);
		}
	}
}
