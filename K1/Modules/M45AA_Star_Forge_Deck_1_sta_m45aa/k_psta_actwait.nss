#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oPartyMember = GetPartyMemberByIndex(1);
	object object5 = GetPartyMemberByIndex(2);
	object oNearestSTA_JUMP0_WP = GetNearestObjectByTag("STA_JUMP0_WP", OBJECT_SELF, 1);
	object oNearestSTA_JUMP1_WP = GetNearestObjectByTag("STA_JUMP1_WP", OBJECT_SELF, 1);
	object oNearestSTA_JUMP2_WP = GetNearestObjectByTag("STA_JUMP2_WP", OBJECT_SELF, 1);
	location lLocation = GetLocation(GetNearestObjectByTag("STA_MOVE0_WP", OBJECT_SELF, 1));
	location location3 = GetLocation(GetNearestObjectByTag("STA_MOVE1_WP", OBJECT_SELF, 1));
	location location5 = GetLocation(GetNearestObjectByTag("STA_MOVE2_WP", OBJECT_SELF, 1));
	UT_ActionPauseConversation(5.6);
	UT_TeleportWholeParty(oNearestSTA_JUMP0_WP, oNearestSTA_JUMP1_WP, oNearestSTA_JUMP2_WP);
	DelayCommand(0.01, AssignCommand(oNPC, UT_PlotMoveLocation(lLocation, 0)));
	DelayCommand(0.02, AssignCommand(oPartyMember, UT_PlotMoveLocation(location3, 0)));
	DelayCommand(0.03, AssignCommand(object5, UT_PlotMoveLocation(location5, 0)));
}
