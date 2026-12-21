#include "k_inc_dan"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (GetLoadFromSaveGame() == 0))) {
		if (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "dan_map2"))) {
			RevealMap([0.0,0.0,0.0], 0xFFFFFFFF);
		}
		int int4 = (2 - GetNumberOfWanderingKathHounds());
		int nGlobal = GetGlobalNumber("DAN_MAND_STATE");
		if (((nGlobal == 4) && (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03) == 0))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, 1);
			PlaceNPC("dan14_sherruk", "");
			PlaceNPC("dan14ac_mand03", "");
			PlaceNPC("dan14ac_mand04", "");
			PlaceNPC("dan14ac_duros03", "");
			PlaceNPC("dan14ac_duros04", "");
		}
		object oDan14_bolook = GetObjectByTag("dan14_bolook", 0);
		if (GetIsObjectValid(oDan14_bolook)) {
			if (UT_GetTalkedToBooleanFlag(oDan14_bolook)) {
				DestroyObject(oDan14_bolook, 0.0, 0, 0.0);
			}
			DestroyObject(GetObjectByTag("dan14_handon", 0), 0.0, 0, 0.0);
			DestroyObject(GetObjectByTag("dan14_rickard", 0), 0.0, 0, 0.0);
			DestroyObject(GetObjectByTag("dan14_idroid", 0), 0.0, 0, 0.0);
			DestroyObject(GetObjectByTag("dan14_corpse", 0), 0.0, 0, 0.0);
		}
		if ((int4 > 0)) {
			SpawnWanderingKathHound(int4);
		}
	}
}
