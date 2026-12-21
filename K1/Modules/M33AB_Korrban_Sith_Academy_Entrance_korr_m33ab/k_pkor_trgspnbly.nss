#include "k_inc_kor33b"

void SpawnBelaya(int nObjectType, string sResRef, location lSpawn) {
	object oBelaya = CreateObject(nObjectType, sResRef, lSpawn, 0);
}

void main() {
	object oLeader = GetPartyMemberByIndex(0);
	if (((((GetEnteringObject() == oLeader) && (!GetBelayaTriggerFiredLocal())) && (GetGlobalBoolean("DAN_BELAYA_DEFECT") == 1)) && (GetGlobalNumber("DAN_JUHANI_PLOT") == 2))) {
		SetBelayaTriggerFiredLocal(1);
		object oK33b_way_belaya = GetObjectByTag("k33b_way_belaya", 0);
		location lBelayaSpawn = GetLocation(oK33b_way_belaya);
		DelayCommand(0.5, SpawnBelaya(1, "kor33b_belaya", lBelayaSpawn));
	}
}
