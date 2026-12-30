#include "k_inc_utility"

void main() {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	object oPC = GetFirstPC();
	AssignCommand(oPC, ActionJumpToObject(GetWaypointByTag("wp_starpc"), 1));
	DelayCommand(0.1, SetFacing(90.0));
}
