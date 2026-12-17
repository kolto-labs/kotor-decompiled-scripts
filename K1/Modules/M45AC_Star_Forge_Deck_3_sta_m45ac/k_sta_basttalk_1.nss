#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oSta_way_party0 = GetObjectByTag("sta_way_party0", 0);
	object oSta_way_party1 = GetObjectByTag("sta_way_party1", 0);
	object oSta_way_party2 = GetObjectByTag("sta_way_party2", 0);
	object oSta_bastila = GetObjectByTag("sta_bastila", 0);
	location location1 = GetLocation(GetObjectByTag("STA_BAST_JUMP2", 0));
	int int1 = (GetGlobalNumber("Sta_BastTalk") + 1);
	SetGlobalNumber("Sta_BastTalk", int1);
	Db_PostString(("Bast Talk=" + IntToString(int1)), 10, 10, 5.0);
	UT_ActionPauseConversation(2.5);
	SetPartyLeader(0xFFFFFFFF);
	UT_TeleportWholeParty(oSta_way_party0, oSta_way_party1, oSta_way_party2);
	DelayCommand(0.3, UT_TeleportWholeParty(oSta_way_party0, oSta_way_party1, oSta_way_party2));
}
