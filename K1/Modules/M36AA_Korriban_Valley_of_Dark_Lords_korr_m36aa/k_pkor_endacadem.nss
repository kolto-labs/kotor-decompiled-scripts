#include "k_inc_kor36"

void main() {
	object oLeader = GetPartyMemberByIndex(0);
	if (((((GetGlobalNumber("KOR_FINAL_TEST") == 4) || (GetGlobalNumber("KOR_FINAL_TEST") == 7)) && (!GetAcademyTriggerFiredLocal())) && (GetEnteringObject() == oLeader))) {
		object oK36_way_endsith1 = GetObjectByTag("k36_way_endsith1", 0);
		object oK36_way_endsith2 = GetObjectByTag("k36_way_endsith2", 0);
		object oK36_way_endsith3 = GetObjectByTag("k36_way_endsith3", 0);
		location lFirstSith = GetLocation(oK36_way_endsith1);
		location lSecondSith = GetLocation(oK36_way_endsith2);
		location lThirdSith = GetLocation(oK36_way_endsith3);
		DelayCommand(0.5, SpawnValleyCreature(1, "kor36_endsith1", lFirstSith));
		DelayCommand(0.5, SpawnValleyCreature(1, "kor36_endsith2", lSecondSith));
		DelayCommand(0.5, SpawnValleyCreature(1, "kor36_endsith3", lThirdSith));
		DelayCommand(0.5, SetAcademyTriggerFiredLocal(1));
		object oKor36_lashowe = GetObjectByTag("kor36_lashowe", 0);
		if (GetIsObjectValid(oKor36_lashowe)) {
			DestroyObject(oKor36_lashowe, 0.0, 1, 0.0);
		}
	}
}
