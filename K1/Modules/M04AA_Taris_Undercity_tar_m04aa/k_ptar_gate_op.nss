#include "k_inc_utility"

void main() {
	if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		DelayCommand(6.0, ActionCloseDoor(OBJECT_SELF));
	}
}
