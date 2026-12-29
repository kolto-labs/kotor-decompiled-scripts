#include "k_inc_unk"

void main() {

	object oEntering = GetEnteringObject();

	if (GetIsPC(oEntering) && !UT_GetTalkedToBooleanFlag(OBJECT_SELF))
		{
			UT_SetTalkedToBooleanFlag(OBJECT_SELF, TRUE);
			UT_NPC_InitConversation("darkjedi441", "unk44_darkjed001", OBJECT_INVALID);
		}
}
