#include "k_inc_utility"

void main() {
	object oVorn = GetObjectByTag("Vorn", 0);
	object oVornsdroid2 = GetObjectByTag("vornsdroid2", 0);
	location lLoc = GetLocation(GetObjectByTag("tat_vorn_move2", 0));
	location lLoc2 = GetLocation(GetObjectByTag("tat_droid_move2", 0));
	UT_ActionPauseConversation(4.6);
	DestroyObject(GetObjectByTag("tat_invis_conv1", 0), 0.0, 0, 0.0);
	SetLockOrientationInDialog(oVorn, 0);
	AssignCommand(oVorn, ActionMoveToLocation(lLoc, 1));
	DelayCommand(0.5, AssignCommand(oVornsdroid2, ActionMoveToLocation(lLoc2, 1)));
	DelayCommand(4.0, AssignCommand(oVorn, SetFacingPoint(GetPosition(GetFirstPC()))));
	DelayCommand(5.0, AssignCommand(oVornsdroid2, SetFacingPoint(GetPosition(GetFirstPC()))));
}
