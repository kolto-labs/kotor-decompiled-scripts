#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void sub4(int intParam1);
void sub2(int intParam1);

void sub4(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, intParam1);
	}
	return;
}

void sub2(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
	}
	return;
}

void main() {
	int int1 = GetKashyyykPazaakStateGlobal();
	sub2(0);
	sub4(0);
}
