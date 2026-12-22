#include "k_inc_man_area0"

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering)) {
		if ((GetGlobalNumber("MAN_PLANET_PLOT") > 2)) {
			int nSpawnIndex;
			object oSelkath = GetObjectByTag("man28_inssel", nSpawnIndex);
			while (GetIsObjectValid(oSelkath)) {
				DestroyObject(oSelkath, 0.0);
				(nSpawnIndex++);
				oSelkath = GetObjectByTag("man28_inssel", nSpawnIndex);
			}
		}
		if ((UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10) == 0)) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10, 1);
			AddAvailableNPCByTemplate(0, "p_bastilla002");
			AddAvailableNPCByTemplate(2, "p_carth001");
		}
		DelayCommand(1.0, RemoveSuits());
	}
}
