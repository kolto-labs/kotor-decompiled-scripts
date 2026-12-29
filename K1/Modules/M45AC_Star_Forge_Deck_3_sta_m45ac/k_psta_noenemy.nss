#include "k_inc_utility"

int StartingConditional() {
	object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 7, 7, 0xFFFFFFFF, 0xFFFFFFFF);
	if ((!GetIsObjectValid(oNearest))) {
		return 1;
	}
	if ((GetIsObjectValid(oNearest) && (GetDistanceBetween(OBJECT_SELF, oNearest) > 40.0))) {
		return 1;
	}
	return 0;
}
