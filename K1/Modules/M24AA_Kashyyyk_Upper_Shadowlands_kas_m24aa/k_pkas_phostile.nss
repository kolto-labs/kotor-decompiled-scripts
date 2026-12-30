#include "k_inc_utility"
#include "k_inc_generic_v1"

void sub1(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		SetGlobalBoolean("kas_PoacherJob", intParam1);
	}
	return;
}

void sub80(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, intParam1);
	}
	return;
}

void main() {
	object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	sub1(0);
	while (GetIsObjectValid(oAreaObject)) {
		if (GetTag(oAreaObject) == "kas24_tach") {
			ChangeToStandardFaction(oAreaObject, 5);
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
	object object4 = GetFirstObjectInArea(GetArea(OBJECT_SELF), 1);
	while (GetIsObjectValid(object4)) {
		if ((GetTag(object4) == "kas24_pgener_01") || (GetTag(object4) == "kas24_poffice_01")) {
			ChangeToStandardFaction(object4, 1);
			AssignCommand(object4, GN_DetermineCombatRound(OBJECT_INVALID));
		}
		else {
			if (GetTag(object4) == "kas24_emitter") {
				AssignCommand(object4, sub80(1));
			}
		}
		object4 = GetNextObjectInArea(GetArea(OBJECT_SELF), 1);
	}
}
