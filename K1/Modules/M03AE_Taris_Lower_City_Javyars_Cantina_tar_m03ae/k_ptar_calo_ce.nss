#include "k_inc_utility"

void main() {
	if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		ActionAttack(GetObjectByTag("Taproomvic032", 0), 0);
		DelayCommand(1.5, ClearAllActions());
	}
	else {
		if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
			ActionAttack(GetObjectByTag("Taproomvic033", 0), 0);
		}
	}
}
