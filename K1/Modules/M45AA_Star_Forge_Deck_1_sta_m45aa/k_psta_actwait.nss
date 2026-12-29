#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oNearestSTA_JUMP0_WP = GetNearestObjectByTag("STA_JUMP0_WP", OBJECT_SELF, 1);
	object oNearestSTA_JUMP1_WP = GetNearestObjectByTag("STA_JUMP1_WP", OBJECT_SELF, 1);
	object oNearestSTA_JUMP2_WP = GetNearestObjectByTag("STA_JUMP2_WP", OBJECT_SELF, 1);
	location lLoc = GetLocation(GetNearestObjectByTag("STA_MOVE0_WP", OBJECT_SELF, 1));
	location lLoc2 = GetLocation(GetNearestObjectByTag("STA_MOVE1_WP", OBJECT_SELF, 1));
	location lLoc3 = GetLocation(GetNearestObjectByTag("STA_MOVE2_WP", OBJECT_SELF, 1));
	UT_ActionPauseConversation(5.6);
	UT_TeleportWholeParty(oNearestSTA_JUMP0_WP, oNearestSTA_JUMP1_WP, oNearestSTA_JUMP2_WP);
	DelayCommand(0.01, AssignCommand(oNPC, UT_PlotMoveLocation(lLoc, 0)));
	DelayCommand(0.02, AssignCommand(oMember, UT_PlotMoveLocation(lLoc2, 0)));
	DelayCommand(0.03, AssignCommand(oMember2, UT_PlotMoveLocation(lLoc3, 0)));
}
