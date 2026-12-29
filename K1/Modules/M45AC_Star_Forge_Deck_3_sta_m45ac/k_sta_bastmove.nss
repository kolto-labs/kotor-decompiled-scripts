#include "k_inc_utility"

void main() {
	object oSta_bastila = GetObjectByTag("sta_bastila", 0);
	location lLoc = GetLocation(GetObjectByTag("STA_BAST_JUMP2", 0));
	UT_ActionPauseConversation(7.5);
	SetLockHeadFollowInDialog(oSta_bastila, 1);
	AssignCommand(oSta_bastila, ClearAllActions());
	DelayCommand(0.3, AssignCommand(oSta_bastila, ActionMoveToLocation(lLoc, 0)));
	DelayCommand(7.5, SetLockHeadFollowInDialog(oSta_bastila, 0));
}
