#include "k_inc_utility"

void main() {
	object oSta45c_malak = GetObjectByTag("sta45c_malak", 0);
	location location1 = GetLocation(GetObjectByTag("sta_way_evilbast", 0));
	UT_ActionPauseConversation(1.9499999);
	AssignCommand(oSta45c_malak, ClearAllActions());
	AssignCommand(oSta45c_malak, JumpToLocation(location1));
}
