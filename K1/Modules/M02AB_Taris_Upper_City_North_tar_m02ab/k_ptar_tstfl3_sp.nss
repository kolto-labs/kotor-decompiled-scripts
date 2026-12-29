#include "k_inc_flag_early"
#include "k_inc_tar_early"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_03, 1);
	TAR_WalkWaypoints();
}
