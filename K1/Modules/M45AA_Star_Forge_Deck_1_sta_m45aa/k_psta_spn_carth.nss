#include "k_inc_utility"

void main() {
	object oSta_45darthMalak = GetObjectByTag("sta_45darthMalak", 0);
	object oNearestCarth = GetNearestObjectByTag("Carth", OBJECT_SELF, 1);
	object oNearestBastila = GetNearestObjectByTag("Bastila", OBJECT_SELF, 1);
	object oPC = GetFirstPC();
	if (((GetGlobalBoolean("STA_MALAK_DEAD") && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01) == 0)) && (GetEnteringObject() == oPC))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		if ((((GetGlobalNumber("G_FinalChoice") == 2) || (GetGender(oPC) == 1)) || (GetGender(oPC) == 0))) {
			object oSta_way_carth = GetObjectByTag("sta_way_carth", 0);
			location lLocation = GetLocation(oSta_way_carth);
			UT_CreateObject(1, "sta_carth", lLocation);
		}
	}
}
