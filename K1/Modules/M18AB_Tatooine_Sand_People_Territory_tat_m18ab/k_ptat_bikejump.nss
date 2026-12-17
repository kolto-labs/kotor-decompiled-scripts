#include "k_inc_utility"

void main() {
	object oTat_party0_bike_jump = GetObjectByTag("tat_party0_bike_jump", 0);
	object oTat_party1_bike_jump = GetObjectByTag("tat_party1_bike_jump", 0);
	object oTat_party2_bike_jump = GetObjectByTag("tat_party2_bike_jump", 0);
	object oVornsdroid = GetObjectByTag("vornsdroid", 0);
	location lLocation = GetLocation(GetObjectByTag("wp_vorndroidspawn", 0));
	UT_ActionPauseConversation(4.0);
	UT_TeleportWholeParty(oTat_party0_bike_jump, oTat_party1_bike_jump, oTat_party2_bike_jump);
	AssignCommand(oVornsdroid, JumpToLocation(lLocation));
}
