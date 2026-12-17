#include "k_inc_utility"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO, 1);
	ChangeToStandardFaction(OBJECT_SELF, 2);
}
