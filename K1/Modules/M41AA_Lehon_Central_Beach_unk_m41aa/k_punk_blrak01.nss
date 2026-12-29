#include "k_inc_utility"
#include "k_inc_generic"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oAreaObject;
	SetGlobalBoolean("Unk_BlackRakata", 1);
	oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while (GetIsObjectValid(oAreaObject)) {
		if (FindSubString(GetTag(oAreaObject), "blackrakata") >= 0) {
			sub1(oAreaObject);
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
	StartNewModule("unk_m43aa", "unk43_sw43aa08", "", "", "", "", "", "");
}
