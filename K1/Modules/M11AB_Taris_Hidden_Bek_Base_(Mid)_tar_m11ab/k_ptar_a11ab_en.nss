#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	object oAreaObject = GetFirstObjectInArea(objectParam1, 1);
	while (GetIsObjectValid(oAreaObject)) {
		if (UT_GetPlotBooleanFlag(oAreaObject, SW_PLOT_BOOLEAN_10)) {
			DestroyObject(oAreaObject, 0.0, 1, 0.0);
		}
		oAreaObject = GetNextObjectInArea(objectParam1, 1);
	}
}

void main() {
	sub1(OBJECT_SELF);
	RevealMap(GetPosition(GetFirstPC()), 0xFFFFFFFF);
}
