#include "k_inc_utility"

void main() {
	object oSta45c_malak = GetObjectByTag("sta45c_malak", 0);
	location lLocation = GetLocation(GetObjectByTag("sta_way_evilbast", 0));
	AssignCommand(oSta45c_malak, ClearAllActions());
	AssignCommand(oSta45c_malak, JumpToLocation(lLocation));
	UT_ActionPauseConversation(1.8);
}
