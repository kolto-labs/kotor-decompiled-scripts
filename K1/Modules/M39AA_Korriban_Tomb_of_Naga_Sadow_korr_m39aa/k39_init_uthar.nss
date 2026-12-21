#include "k_inc_kor39"

void main() {

	object oUthar = GetObjectByTag("kor39_utharwynn", 0);
	object oPC = GetPartyMemberByIndex(0);

	if ((((GetFlag() == FALSE) && (GetEnteringObject() == oPC)) && GetIsObjectValid(oUthar)))
		{
			SetFlag(TRUE);
			UT_NPC_InitConversation("kor39_utharwynn", "", OBJECT_INVALID);
		}
}
