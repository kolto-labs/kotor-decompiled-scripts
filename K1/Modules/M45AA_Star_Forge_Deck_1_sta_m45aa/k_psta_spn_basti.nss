#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oNearestSta_bastila = GetNearestObjectByTag("sta_bastila", OBJECT_SELF, 1);
	object oNearestBastila = GetNearestObjectByTag("Bastila", OBJECT_SELF, 1);
	if (((((GetEnteringObject() == oPC) && GetGlobalBoolean("STA_MALAK_DEAD")) && GetGlobalBoolean("K_PSTA_BASTSAVE")) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		object oSta_way_bastend = GetObjectByTag("sta_way_bastend", 0);
		location lLocation = GetLocation(oSta_way_bastend);
		UT_CreateObject(1, "sta_bastila", lLocation);
	}
}
