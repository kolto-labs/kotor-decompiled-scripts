#include "k_inc_utility"
#include "k_inc_debug"

void PlayDisabledDroidAnimation() {
	ActionPlayAnimation(20, 1.0, 5.0);
	ActionDoCommand(PlayDisabledDroidAnimation());
}

void main() {
	Db_PostString("DISABLED", 5, 5, 5.0);
	if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		PlayDisabledDroidAnimation();
	}
}
