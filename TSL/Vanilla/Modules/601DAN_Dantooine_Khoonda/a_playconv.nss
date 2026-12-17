#include "k_inc_fab"

void main() {
	object oOlddroid = GetObjectByTag("olddroid", 0);
	AssignCommand(oOlddroid, ClearAllActions());
	ActionPauseConversation();
	location lLocation = GetLocation(GetObjectByTag("wp_droidholo", 0));
	AssignCommand(oOlddroid, ActionJumpToLocation(lLocation));
	location location3 = GetLocation(GetObjectByTag("wp_pc_holo", 0));
	AssignCommand(GetFirstPC(), ActionJumpToLocation(location3));
	FAB_Spawn("vandar_holo", 0);
	FAB_Spawn("vrook_holo", 0);
	ActionResumeConversation();
}
