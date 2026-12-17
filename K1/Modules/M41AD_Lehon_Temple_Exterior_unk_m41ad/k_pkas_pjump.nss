#include "k_inc_utility"

void main() {
	object oNearestBP_JUMP0_WP = GetNearestObjectByTag("BP_JUMP0_WP", OBJECT_SELF, 1);
	object oNearestBP_JUMP1_WP = GetNearestObjectByTag("BP_JUMP1_WP", OBJECT_SELF, 1);
	object oNearestBP_JUMP2_WP = GetNearestObjectByTag("BP_JUMP2_WP", OBJECT_SELF, 1);
	object oNPC = GetPartyMemberByIndex(0);
	object oPartyMember = GetPartyMemberByIndex(1);
	object object11 = GetPartyMemberByIndex(2);
	location lLocation = GetLocation(GetNearestObjectByTag("BP_MOVE0_WP", OBJECT_SELF, 1));
	location location3 = GetLocation(GetNearestObjectByTag("BP_MOVE1_WP", OBJECT_SELF, 1));
	location location5 = GetLocation(GetNearestObjectByTag("BP_MOVE2_WP", OBJECT_SELF, 1));
	UT_ActionPauseConversation(4.0);
	SetPartyLeader(0xFFFFFFFF);
	AssignCommand(oNPC, ClearAllActions());
	if (GetIsObjectValid(oPartyMember)) {
		AssignCommand(oPartyMember, ClearAllActions());
	}
	if (GetIsObjectValid(object11)) {
		AssignCommand(object11, ClearAllActions());
	}
	UT_TeleportWholeParty(oNearestBP_JUMP0_WP, oNearestBP_JUMP1_WP, oNearestBP_JUMP2_WP);
	DelayCommand(0.1, AssignCommand(GetPartyMemberByIndex(0), ActionMoveToLocation(lLocation, 0)));
	DelayCommand(0.90000004, AssignCommand(GetPartyMemberByIndex(1), ActionMoveToLocation(location3, 0)));
	DelayCommand(1.5, AssignCommand(GetPartyMemberByIndex(2), ActionMoveToLocation(location5, 0)));
}
