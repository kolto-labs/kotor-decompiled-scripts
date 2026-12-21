#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	DelayCommand(3.0, GN_WalkWayPoints());
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 0);
}
