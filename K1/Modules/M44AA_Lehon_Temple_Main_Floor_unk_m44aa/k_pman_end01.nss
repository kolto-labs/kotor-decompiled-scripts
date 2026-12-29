#include "k_inc_utility"

void main() {
	if (UT_GetPlotBooleanFlag(OBJECT_SELF, 4) == TRUE) {
		UT_MakeInsane("man28_pdroid2");
	}
	else {
		UT_MakeHostile1("man28_pdroid2");
	}
	if (UT_GetPlotBooleanFlag(OBJECT_SELF, 5) == TRUE) {
		UT_MakeInsane("man28_pdroid");
	}
	else {
		UT_MakeHostile1("man28_pdroid");
	}
	UT_MakeHostile1("man28_turret01");
	if (UT_GetPlotBooleanFlag(OBJECT_SELF, 6) == TRUE) {
		UT_MakeInsane("man28_pdroid3");
	}
	else {
		UT_MakeHostile1("man28_pdroid3");
	}
	UT_MakeHostile1("man28_inssel");
	UT_MakeHostile1("man28_inssel02");
	UT_MakeHostile1("man28_inssel03");
	UT_MakeHostile1("man28_inssel04");
}
