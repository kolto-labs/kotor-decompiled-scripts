#include "k_inc_util_old"

void main() {
	object oJump = GetNearestObjectByTag("BP_JUMP0_WP", OBJECT_SELF, 1);
	object oPM0 = GetPartyMemberByIndex(0);
	SetGlobalBoolean("EBO_RAKATA_TALK", 1);
	AssignCommand(oPM0, ClearAllActions());
	DelayCommand(0.1, AssignCommand(oPM0, ActionJumpToLocation(GetLocation(oJump))));
	DelayCommand(0.4, AssignCommand(oPM0, SetFacing(GetFacing(oJump))));
}
