#include "k_inc_kor36"

void main() {
	object oLeader = GetPartyMemberByIndex(0);
	object oKor36_endsith1 = GetObjectByTag("kor36_endsith1", 0);
	if (((GetIsObjectValid(oKor36_endsith1) && (!GetAcademyTriggerFiredLocal())) && (GetEnteringObject() == oLeader))) {
		SetAcademyTriggerFiredLocal(1);
		UT_NPC_InitConversation("kor36_endsith1", "", OBJECT_INVALID);
	}
}
