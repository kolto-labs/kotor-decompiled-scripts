#include "k_inc_utility"

void main() {
	object oNearestBP_JUMP0_WP = GetNearestObjectByTag("BP_JUMP0_WP", OBJECT_SELF, 1);
	object oNearestBP_JUMP1_WP = GetNearestObjectByTag("BP_JUMP1_WP", OBJECT_SELF, 1);
	object oNearestBP_JUMP2_WP = GetNearestObjectByTag("BP_JUMP2_WP", OBJECT_SELF, 1);
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	location lLoc = GetLocation(GetNearestObjectByTag("BP_MOVE0_WP", OBJECT_SELF, 1));
	location lLoc2 = GetLocation(GetNearestObjectByTag("BP_MOVE1_WP", OBJECT_SELF, 1));
	location lLoc3 = GetLocation(GetNearestObjectByTag("BP_MOVE2_WP", OBJECT_SELF, 1));
	UT_ActionPauseConversation(4.0);
	SetPartyLeader(0xFFFFFFFF);
	AssignCommand(oNPC, ClearAllActions());
	if (GetIsObjectValid(oMember)) {
		AssignCommand(oMember, ClearAllActions());
	}
	if (GetIsObjectValid(oMember2)) {
		AssignCommand(oMember2, ClearAllActions());
	}
	UT_TeleportWholeParty(oNearestBP_JUMP0_WP, oNearestBP_JUMP1_WP, oNearestBP_JUMP2_WP);
	DelayCommand(0.1, AssignCommand(GetPartyMemberByIndex(0), ActionMoveToLocation(lLoc, 0)));
	DelayCommand(0.90000004, AssignCommand(GetPartyMemberByIndex(1), ActionMoveToLocation(lLoc2, 0)));
	DelayCommand(1.5, AssignCommand(GetPartyMemberByIndex(2), ActionMoveToLocation(lLoc3, 0)));
}
