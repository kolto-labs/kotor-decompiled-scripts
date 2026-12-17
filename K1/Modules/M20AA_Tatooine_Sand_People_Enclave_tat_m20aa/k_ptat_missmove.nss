#include "k_inc_utility"

void main() {
	object oMission = GetObjectByTag("Mission", 0);
	object oTat20_missmove = GetWaypointByTag("tat20_missmove");
	if ((GetIsObjectValid(oMission) == 1)) {
		AssignCommand(oMission, ClearAllActions());
		AssignCommand(oMission, JumpToObject(oTat20_missmove, 1));
	}
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
}
