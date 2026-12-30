#include "k_inc_utility"
#include "k_inc_generic_v1"
#include "k_inc_debug"

void sub2() {
	ClearAllActions();
	ActionMoveToObject(GetFirstPC(), 1, 1.0);
}

void main() {
	object oNearestDavikguard02;
	object oPtar_thronedoor = GetObjectByTag("ptar_thronedoor", 0);
	AssignCommand(oPtar_thronedoor, ActionOpenDoor(oPtar_thronedoor));
	if (GetIsObjectValid(oNearestDavikguard02 = GetNearestObjectByTag("davikguard02", OBJECT_SELF, 1))) {
		Db_PostString("GUARD1 SUMMONED", 5, 5, 5.0);
		AssignCommand(oNearestDavikguard02, sub2());
	}
	if (GetIsObjectValid(oNearestDavikguard02 = GetNearestObjectByTag("davikguard02", OBJECT_SELF, 2))) {
		Db_PostString("GUARD2 SUMMONED", 5, 6, 5.0);
		AssignCommand(oNearestDavikguard02, sub2());
	}
	ChangeToStandardFaction(OBJECT_SELF, 1);
	GN_DetermineCombatRound(OBJECT_INVALID);
}
