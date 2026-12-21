#include "k_inc_dan"

void main() {
	int int1 = UT_GetPlotBooleanFlag(OBJECT_SELF, 1);
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (GetLoadFromSaveGame() == 0))) {
		int int5 = (2 - GetNumberOfWanderingKathHounds());
		if ((GetGlobalBoolean("DAN_LEAVE_DONE") && (int1 == 0))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, 1, 1);
			CreateObject(1, "dan14_shen", GetLocation(GetObjectByTag("POST_dan14_shen", 0)), 0);
			CreateObject(1, "dan14_rahasia", GetLocation(GetObjectByTag("POST_dan14_rahasia", 0)), 0);
			int int8;
			object oPdan_swdroid = GetObjectByTag("pdan_swdroid", int8);
			while (GetIsObjectValid(oPdan_swdroid)) {
				DestroyObject(oPdan_swdroid, 0.0, 0, 0.0);
				(int8++);
				oPdan_swdroid = GetObjectByTag("pdan_swdroid", int8);
			}
		}
		if (ElisePlotStarted()) {
			PlaceNPC("dan14_c869", "");
			if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_08) == 0)) {
				UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_08, 1);
				SetEncounterActive(1, GetObjectByTag("dan14ad_c869hound", 0));
			}
		}
		else {
			DestroyObject(GetObjectByTag("dan14_c869", 0), 0.0, 0, 0.0);
		}
		if (GetGlobalBoolean("DAN_SAND_REFUSE")) {
			DestroyObject(GetObjectByTag("dan14_sdroid", 0), 0.0, 1, 0.0);
		}
		if ((int5 > 0)) {
			SpawnWanderingKathHound(int5);
		}
	}
}
