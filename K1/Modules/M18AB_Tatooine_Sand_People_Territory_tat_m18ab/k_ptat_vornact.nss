#include "k_inc_utility"

void main() {
	object oVornsdroid2 = GetObjectByTag("vornsdroid2", 0);
	object oVornsdroid3 = GetObjectByTag("vornsdroid3", 0);
	object oVorn = GetObjectByTag("Vorn", 0);
	location lLocation = GetLocation(GetObjectByTag("tat_party0_bike_jump2", 0));
	UT_ActionPauseConversation(14.5);
	AssignCommand(oVorn, SetFacingPoint(GetPosition(oVornsdroid2)));
	DelayCommand(1.0, AssignCommand(oVorn, PlayAnimation(1, 0.8, 2.0)));
	DelayCommand(3.0, AssignCommand(oVorn, PlayAnimation(5, 1.0, 2.0)));
	DelayCommand(3.9, AssignCommand(oVornsdroid2, ClearAllActions()));
	DelayCommand(3.75, AssignCommand(oVornsdroid3, PlaySound("as_el_cnsbeep_02")));
	DelayCommand(3.9, AssignCommand(oVornsdroid2, PlayAnimation(115, 1.0, 0.0)));
	DelayCommand(6.0, AssignCommand(oVorn, ActionMoveToLocation(lLocation, 0)));
	DelayCommand(6.3, SetDialogPlaceableCamera(4));
	DelayCommand(9.0, AssignCommand(oVorn, PlayAnimation(1, 0.8, 3.2)));
	DelayCommand(12.2, AssignCommand(oVorn, PlayAnimation(100, 1.0, 0.0)));
	DelayCommand(13.2, AssignCommand(oVorn, PlayAnimation(101, 1.0, 0.0)));
	DelayCommand(13.5, SetLockOrientationInDialog(oVorn, 1));
	DelayCommand(13.9, AssignCommand(oVorn, SetFacingPoint(GetPosition(oVornsdroid2))));
}
