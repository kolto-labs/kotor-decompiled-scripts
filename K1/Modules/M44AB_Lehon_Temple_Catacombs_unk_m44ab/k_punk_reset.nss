#include "k_inc_utility"

void main() {
	if ((GetGlobalBoolean("UNK_TILES") == 0)) {
		AssignCommand(GetObjectByTag("PanelReset", 0), ActionPlayAnimation(201, 1.0, 0.0));
		AssignCommand(GetObjectByTag("FloorPanel01", 0), ActionPlayAnimation(200, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel01", 0), 0);
		AssignCommand(GetObjectByTag("FloorPanel02", 0), ActionPlayAnimation(200, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel02", 0), 0);
		AssignCommand(GetObjectByTag("FloorPanel03", 0), ActionPlayAnimation(200, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel03", 0), 0);
		AssignCommand(GetObjectByTag("FloorPanel04", 0), ActionPlayAnimation(200, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel04", 0), 0);
		AssignCommand(GetObjectByTag("FloorPanel05", 0), ActionPlayAnimation(200, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel05", 0), 0);
		AssignCommand(GetObjectByTag("FloorPanel06", 0), ActionPlayAnimation(200, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel06", 0), 0);
		AssignCommand(GetObjectByTag("FloorPanel07", 0), ActionPlayAnimation(200, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel07", 0), 0);
		AssignCommand(GetObjectByTag("FloorPanel08", 0), ActionPlayAnimation(200, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel08", 0), 0);
		AssignCommand(GetObjectByTag("FloorPanel09", 0), ActionPlayAnimation(200, 1.0, 0.0));
		UT_SetTalkedToBooleanFlag(GetObjectByTag("FloorPanel09", 0), 0);
		DelayCommand(1.0, AssignCommand(GetObjectByTag("PanelReset", 0), ActionPlayAnimation(200, 1.0, 0.0)));
	}
}
