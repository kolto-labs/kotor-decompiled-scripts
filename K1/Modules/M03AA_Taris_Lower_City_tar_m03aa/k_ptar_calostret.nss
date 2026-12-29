#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	ApplyEffectToObject(0, EffectDeath(0, 1), GetObjectByTag("rodian035", 0), 0.0);
	ApplyEffectToObject(0, EffectDeath(0, 1), GetObjectByTag("rodian036", 0), 0.0);
	sub1(GetObjectByTag("calo032", 0));
	UT_PlotMoveObject(GetObjectByTag("tar03_sw03aae", 0), 0);
}
