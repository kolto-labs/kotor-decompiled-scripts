#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(1);
	object oPartyMember = GetPartyMemberByIndex(2);
	object oSta_way_party1 = GetObjectByTag("sta_way_party1", 0);
	object oSta_way_party2 = GetObjectByTag("sta_way_party2", 0);
	location lLocation = GetLocation(oSta_way_party1);
	location location3 = GetLocation(oSta_way_party2);
	effect efParalyze = EffectParalyze();
	effect efVisual = EffectVisualEffect(2008, 0);
	if (GetIsObjectValid(oNPC)) {
		UT_TeleportPartyMember(oNPC, lLocation);
	}
	if (GetIsObjectValid(oPartyMember)) {
		UT_TeleportPartyMember(oPartyMember, location3);
	}
}
