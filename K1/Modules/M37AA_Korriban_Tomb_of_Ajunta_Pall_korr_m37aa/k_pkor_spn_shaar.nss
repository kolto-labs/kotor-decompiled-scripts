#include "k_inc_kor37"

void SpawnTombCreature(int nObjectType, string sResRef, location lSpawn) {
	object oCreature = CreateObject(nObjectType, sResRef, lSpawn, 0);
}

void main() {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(1);
	object oSecondCompanion = GetPartyMemberByIndex(2);
	object oItem = GetItemPossessedBy(oPC, "k37_itm_freedont");
	object object9 = GetItemPossessedBy(oNPC, "k37_itm_freedont");
	object object11 = GetItemPossessedBy(oSecondCompanion, "k37_itm_freedont");
	if ((((GetTombTriggerFired() == 0) && ((GetIsObjectValid(oItem) || GetIsObjectValid(object9)) || GetIsObjectValid(object11))) && (GetEnteringObject() == oPC))) {
		SetTombTriggerFired(1);
		object oK37_way_shaardan = GetObjectByTag("k37_way_shaardan", 0);
		location lShaardanSpawn = GetLocation(oK37_way_shaardan);
		SpawnTombCreature(1, "kor37_shaardan", lShaardanSpawn);
	}
}
