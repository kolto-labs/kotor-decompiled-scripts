#include "k_inc_utility"

void main() {
	object oNearestBP_JUMP0_WP = GetNearestObjectByTag("BP_JUMP0_WP", OBJECT_SELF, 1);
	object oNearestBP_JUMP1_WP = GetNearestObjectByTag("BP_JUMP1_WP", OBJECT_SELF, 1);
	object oNearestBP_JUMP2_WP = GetNearestObjectByTag("BP_JUMP2_WP", OBJECT_SELF, 1);
	object oNearestOTrooper = GetNearestObjectByTag("oTrooper", OBJECT_SELF, 1);
	object oNPC = GetPartyMemberByIndex(1);
	UT_ActionPauseConversation(3.0);
	UT_TeleportWholeParty(oNearestBP_JUMP0_WP, oNearestBP_JUMP1_WP, oNearestBP_JUMP2_WP);
	SetLockOrientationInDialog(oNPC, 1);
	ExecuteScript("k_act_cmusic_on", OBJECT_SELF, 0xFFFFFFFF);
}
