#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oWP_T3_AMBUSH = GetObjectByTag("WP_T3_AMBUSH", 0);
	object oWP_T3_ATTACKER = GetObjectByTag("WP_T3_ATTACKER", 0);
	location lLoc = GetLocation(oWP_T3_AMBUSH);
	location lLoc2 = GetLocation(oWP_T3_ATTACKER);
	if (GetIsObjectValid(oPC)) {
		DelayCommand(1.0, AssignCommand(oPC, ActionMoveToLocation(lLoc, 1)));
		vector struct2 = GetPositionFromLocation(lLoc2);
		DelayCommand(1.1, AssignCommand(oPC, SetFacingPoint(struct2)));
	}
}
