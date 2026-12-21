#include "k_inc_utility"

void main() {
	object oLev40_bdgdoor = GetObjectByTag("lev40_bdgdoor", 0);
	object oNPC;
	int int1 = 0;
	while ((int1 < GetPartyMemberCount())) {
		oNPC = GetPartyMemberByIndex(int1);
		UT_TeleportPartyMember(GetPartyMemberByIndex(int1), GetLocation(GetObjectByTag("WP_PartyLeader", 0)));
		(int1++);
	}
	AssignCommand(oLev40_bdgdoor, ActionCloseDoor(oLev40_bdgdoor));
	SetLocked(oLev40_bdgdoor, 1);
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
}
