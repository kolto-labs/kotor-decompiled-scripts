#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oPC = GetFirstPC();
	object oSta_way_party0 = GetObjectByTag("sta_way_party0", 0);
	location location1 = GetLocation(oSta_way_party0);
	object oSta_bastila = GetObjectByTag("sta_bastila", 0);
	int int1 = (GetGlobalNumber("Sta_BastTalk") + 1);
	SetGlobalNumber("Sta_BastTalk", int1);
	Db_PostString(("Bast Talk=" + IntToString(int1)), 10, 10, 5.0);
	UT_ActionPauseConversation(2.5);
}
