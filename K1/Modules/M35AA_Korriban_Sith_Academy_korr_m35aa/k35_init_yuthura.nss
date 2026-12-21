#include "k_inc_kor35"

void main() {

	object oPC = GetFirstPC();
	object oPM0 = GetPartyMemberByIndex(0);

	if (((GetEnteringObject() == oPM0) && (GetEncounterState() == FALSE)))
		{
			SetEncounterState(TRUE);
			UT_NPC_InitConversation("kor35_yuthura", "", OBJECT_INVALID);
		}
}
