#include "k_inc_end"

void main() {
	object oEnd_droid02 = GetObjectByTag("end_droid02", 0);
	ChangeToStandardFaction(oEnd_droid02, 2);
	AssignCommand(oEnd_droid02, ActionOpenDoor(GetNearestObject(8, OBJECT_SELF, 1)));
	AssignCommand(oEnd_droid02, ActionMoveToObject(GetObjectByTag("end_wp_droid02", 0), 0, 1.0));
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
}
