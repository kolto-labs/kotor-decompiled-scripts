#include "k_inc_utility"
#include "k_inc_generic_v1"
#include "k_inc_debug"

void sub1() {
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

void main() {
	sub1();
	DestroyObject(GetObjectByTag("unk43_oneatk", 0), 0.0, 0, 0.0);
}
