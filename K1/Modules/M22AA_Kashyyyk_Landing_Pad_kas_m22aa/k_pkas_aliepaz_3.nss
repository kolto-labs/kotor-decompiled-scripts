#include "k_inc_utility"
#include "k_inc_generic"

void sub1(int intParam1);

void sub1(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
	}
	return;
}

void main() {
	sub1(1);
	PlayPazaak(3, "k_pkas_aliepaz_x", 600, 0, OBJECT_INVALID);
}
