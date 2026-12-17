#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oWP_T3_AMBUSH = GetObjectByTag("WP_T3_AMBUSH", 0);
	object oWP_T3_ATTACKER = GetObjectByTag("WP_T3_ATTACKER", 0);
	location lLocation = GetLocation(oWP_T3_AMBUSH);
	location location3 = GetLocation(oWP_T3_ATTACKER);
	if (GetIsObjectValid(oPC)) {
		DelayCommand(1.0, AssignCommand(oPC, ActionMoveToLocation(lLocation, 1)));
		vector struct2 = GetPositionFromLocation(location3);
		DelayCommand(1.1, AssignCommand(oPC, SetFacingPoint(struct2)));
	}
}
