#include "k_inc_debug"
#include "k_inc_utility"
#include "k_inc_gen_early"

void SummonGuard() {
	ClearAllActions();
	ActionMoveToObject(GetFirstPC(), 1, 1.0);
}

void main() {
	object oGuard;
	object oThroneDoor = GetObjectByTag("ptar_thronedoor", 0);
	AssignCommand(oThroneDoor, ActionOpenDoor(oThroneDoor));
	if (GetIsObjectValid(oGuard = GetNearestObjectByTag("davikguard02", OBJECT_SELF, 1))) {
		Db_PostString("GUARD1 SUMMONED", 5, 5, 5.0);
		AssignCommand(oGuard, SummonGuard());
	}
	if (GetIsObjectValid(oGuard = GetNearestObjectByTag("davikguard02", OBJECT_SELF, 2))) {
		Db_PostString("GUARD2 SUMMONED", 5, 6, 5.0);
		AssignCommand(oGuard, SummonGuard());
	}
	ChangeToStandardFaction(OBJECT_SELF, 1);
	GN_DetermineCombatRound(OBJECT_INVALID);
}
