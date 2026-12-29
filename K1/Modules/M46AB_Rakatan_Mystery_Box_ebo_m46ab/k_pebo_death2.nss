#include "k_inc_util_old"

void main() {
	object oPC = GetFirstPC();
	object oNearestPrisoner = GetNearestObjectByTag("prisoner", OBJECT_SELF, 1);
	location lLoc = GetLocation(oNearestPrisoner);
	UT_ActionPauseConversation(3.2);
	DelayCommand(2.0, SetDialogPlaceableCamera(20));
	DelayCommand(3.2, AssignCommand(oPC, PlayAnimation(18, 1.0, 7.0)));
	if (GetGender(oPC) == 1) {
		DelayCommand(2.6, PlaySound("as_pl_hscream_04"));
	}
	else {
		DelayCommand(2.6, PlaySound("as_pl_hscream_05"));
	}
}
