#include "k_inc_debug"
#include "k_inc_utility"
#include "k_inc_generic_v1"

void sub80() {
	object oAreaObject;
	Db_PostString("SCANNING...", 5, 5, 5.0);
	SetGlobalBoolean("UNK_BLACKHOSTILE", 1);
	oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	Db_PostString("FOUND OBJ...", 5, 5, 5.0);
	while (GetIsObjectValid(oAreaObject)) {
		if (((GetTag(oAreaObject) != "unk41_gizka") && (IsObjectPartyMember(oAreaObject) == 0)) && (GetTag(oAreaObject) != "unk43_redpris")) {
			Db_PostString("IN LOOP...", 5, 5, 5.0);
			Db_PostString("RAKATA HOSTILE", 5, 5, 5.0);
			ChangeToStandardFaction(oAreaObject, 1);
			AssignCommand(oAreaObject, ClearAllActions());
			AssignCommand(oAreaObject, GN_DetermineCombatRound(OBJECT_INVALID));
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
}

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
	sub1();
	sub80();
	DestroyObject(GetObjectByTag("unk41_rakguider", 0), 0.0, 1, 0.0);
}
