#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oNearestLev40_airlockin = GetNearestObjectByTag("lev40_airlockin", OBJECT_SELF, 1);
	object oDarthmalak400 = GetObjectByTag("darthmalak400", 0);
	if (((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && (GetDistanceBetween(OBJECT_SELF, oDarthmalak400) < 10.0))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(oNearestLev40_airlockin, ActionCloseDoor(oNearestLev40_airlockin));
		SetLocked(oNearestLev40_airlockin, 1);
		ChangeToStandardFaction(oDarthmalak400, 1);
	}
}
