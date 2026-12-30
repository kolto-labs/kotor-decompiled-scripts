#include "k_inc_utility"
#include "k_inc_generic_v1"

void sub1() {
	object oAreaObject;
	SetGlobalNumber("Unk_redvill", 99);
	SetGlobalBoolean("Unk_RedHostile", 1);
	oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while (GetIsObjectValid(oAreaObject)) {
		if (((((GetTag(oAreaObject) != "unk42_breed01") && (GetTag(oAreaObject) != "unk42_breed02")) && (GetTag(oAreaObject) != "unk42_breed03")) && (GetTag(oAreaObject) != "unk41_gizka")) && (IsObjectPartyMember(oAreaObject) == 0)) {
			ChangeToStandardFaction(oAreaObject, 1);
			AssignCommand(oAreaObject, ClearAllActions());
			AssignCommand(oAreaObject, GN_DetermineCombatRound(OBJECT_INVALID));
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
}

void main() {
	SetGlobalNumber("unk_redvill", 99);
	sub1();
}
