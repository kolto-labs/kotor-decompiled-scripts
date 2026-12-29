#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering) == TRUE) {
		UT_NPC_InitConversation("kas22_darkjedi01", "", oEntering);
		DestroyObject(OBJECT_SELF, 1.0, 0, 0.0);
	}
}
