#include "k_inc_kor37"

void main() {

	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(0);
	object oShaardan = GetObjectByTag("kor37_shaardan", 0);

	if (GetShaardanFlag() == FALSE && GetEnteringObject() == oNPC && GetIsObjectValid(oShaardan))
		{
			SetShaardanFlag(TRUE);
			UT_NPC_InitConversation("kor37_shaardan", "", OBJECT_INVALID);
		}
}
