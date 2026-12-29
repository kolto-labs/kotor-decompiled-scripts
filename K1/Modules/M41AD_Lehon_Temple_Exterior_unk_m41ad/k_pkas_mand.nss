#include "k_inc_util_old"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	location lLoc = GetLocation(GetNearestObjectByTag("kas25_wp_mandenc1", OBJECT_SELF, 1));
	string string1 = "kas25_mandalor01";
	if (!GetIsObjectValid(GetObjectByTag("kas25_mandtrig2", 0))) {
		string1 = "kas25_mand_end";
	}
	UT_ActionPauseConversation(2.3);
	CreateObject(1, string1, lLoc, 0);
}
