#include "k_inc_utility"

void main() {
	object oNPC = GetPartyMemberByIndex(1);
	object oMember = GetPartyMemberByIndex(2);
	object oSta_way_party1 = GetObjectByTag("sta_way_party1", 0);
	object oSta_way_party2 = GetObjectByTag("sta_way_party2", 0);
	location lLoc = GetLocation(oSta_way_party1);
	location lLoc2 = GetLocation(oSta_way_party2);
	effect efParalyze = EffectParalyze();
	effect efVisual = EffectVisualEffect(2008, 0);
	if (GetIsObjectValid(oNPC)) {
		UT_TeleportPartyMember(oNPC, lLoc);
	}
	if (GetIsObjectValid(oMember)) {
		UT_TeleportPartyMember(oMember, lLoc2);
	}
}
