#include "k_inc_fab"

void main() {
	object oOlddroid = GetObjectByTag("olddroid", 0);
	AssignCommand(oOlddroid, ClearAllActions());
	ActionPauseConversation();
	location lLoc = GetLocation(GetObjectByTag("wp_droidholo", 0));
	AssignCommand(oOlddroid, ActionJumpToLocation(lLoc));
	location lLoc2 = GetLocation(GetObjectByTag("wp_pc_holo", 0));
	AssignCommand(GetFirstPC(), ActionJumpToLocation(lLoc2));
	FAB_Spawn("vandar_holo", 0);
	FAB_Spawn("vrook_holo", 0);
	ActionResumeConversation();
}
