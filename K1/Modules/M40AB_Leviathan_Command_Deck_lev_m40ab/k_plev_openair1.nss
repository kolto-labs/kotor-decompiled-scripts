#include "k_inc_utility"

void main() {
	object oLev40_airlock1 = GetObjectByTag("lev40_airlock1", 0);
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(oLev40_airlock1, ActionOpenDoor(oLev40_airlock1));
	}
}
