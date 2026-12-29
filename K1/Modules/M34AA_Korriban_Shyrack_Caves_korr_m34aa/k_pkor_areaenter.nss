#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	if ((GetEnteringObject() == oPC)) {
		if (((((GetGlobalNumber("KOR_FINAL_TEST") > 3) && (!GetGlobalBoolean("KOR_ADD_PARTY"))) && (!GetGlobalBoolean("KOR_END_HOSTILE"))) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			SetAreaUnescapable(1);
		}
		if (GetGlobalBoolean("KOR_ADD_PARTY")) {
			SetAreaUnescapable(0);
		}
	}
}
