#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	if ((((GetBanthaFollowLocal() == 1) && (GetBanthaLuredLocal() == 0)) && (GetDistanceToObject(oPC) > 10.0))) {
		ActionMoveToObject(oPC, 1, 1.0);
	}
}
