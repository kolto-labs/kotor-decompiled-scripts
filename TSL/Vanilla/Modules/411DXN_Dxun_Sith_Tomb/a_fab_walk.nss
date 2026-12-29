#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	object oExit_door = GetObjectByTag("exit_door", 0);
	SetLocked(oExit_door, 0);
	DelayCommand(0.5, AssignCommand(oExit_door, ActionOpenDoor(oExit_door)));
	DelayCommand(0.5, UT_ExitArea(0, nParam1, OBJECT_SELF));
}
