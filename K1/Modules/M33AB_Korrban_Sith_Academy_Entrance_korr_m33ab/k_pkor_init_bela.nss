#include "k_inc_kor33b"

void main() {
	object oLeader = GetPartyMemberByIndex(0);
	object oKor33b_belaya = GetObjectByTag("kor33b_belaya", 0);
	if ((((GetEnteringObject() == oLeader) && (!GetBelayaTriggerFiredLocal())) && GetIsObjectValid(oKor33b_belaya))) {
		SetBelayaTriggerFiredLocal(1);
		UT_NPC_InitConversation("kor33b_belaya", "", OBJECT_INVALID);
	}
}
