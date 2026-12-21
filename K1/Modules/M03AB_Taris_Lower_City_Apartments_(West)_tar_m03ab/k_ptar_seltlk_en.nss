#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oSelven031 = GetObjectByTag("selven031", 0);
	if (((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && (GetStandardFaction(oSelven031) == 5))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		UT_NPC_InitConversation("selven031", "", OBJECT_INVALID);
	}
}
