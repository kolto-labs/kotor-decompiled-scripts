#include "k_inc_utility"

void main() {
	object oTar02_partytoggle = GetObjectByTag("tar02_partytoggle", 0);
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering)) {
		UT_SetPlotBooleanFlag(oTar02_partytoggle, SW_PLOT_BOOLEAN_01, 0);
		UT_SetPlotBooleanFlag(oTar02_partytoggle, SW_PLOT_BOOLEAN_02, 1);
	}
}
