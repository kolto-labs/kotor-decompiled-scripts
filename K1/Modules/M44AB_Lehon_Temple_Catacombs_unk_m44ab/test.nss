#include "k_inc_utility"

void main() {
	object oFloorPanel02 = GetObjectByTag("FloorPanel02", 0);
	if (((UT_GetTalkedToBooleanFlag(oFloorPanel02) == 0) && GetIsObjectValid(oFloorPanel02))) {
		AssignCommand(oFloorPanel02, ActionPlayAnimation(201, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(oFloorPanel02, 1);
	}
	else {
		if ((GetIsObjectValid(oFloorPanel02) == 1)) {
			AssignCommand(oFloorPanel02, ActionPlayAnimation(200, 1.0, 0.0));
			UT_SetTalkedToBooleanFlag(oFloorPanel02, 0);
		}
	}
}
