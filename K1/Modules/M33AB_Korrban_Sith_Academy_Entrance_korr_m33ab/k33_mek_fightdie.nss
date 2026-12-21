#include "k_inc_utility"

void main() {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
	ApplyEffectToObject(0, EffectDeath(0, 1), OBJECT_SELF, 0.0);
}
