#include "k_inc_end"

void main() {
	int int1 = 0;
	object oEnd_sith01 = GetObjectByTag("end_sith01", int1);
	while (GetIsObjectValid(oEnd_sith01)) {
		ApplyEffectToObject(0, EffectDeath(0, 1), oEnd_sith01, 0.0);
		(int1++);
		oEnd_sith01 = GetObjectByTag("end_sith01", int1);
	}
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
}
