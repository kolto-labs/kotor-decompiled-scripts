#include "k_inc_utility"
#include "k_inc_generic"

void sub3(object objectParam1, int intParam2, int intParam3);

void sub3(object objectParam1, int intParam2, int intParam3) {
	int int1;
	if (!GetIsObjectValid(objectParam1)) {
		return;
	}
	int1 = 0;
	while (int1 < intParam3) {
		switch (intParam2) {
			case 0:
				switch (Random(3)) {
					case 0:
						CreateItemOnObject("G_I_CREDITS001", objectParam1, (Random(50) + 20));
						break;
					case 1:
						CreateItemOnObject("G_I_MEDEQPMNT04", objectParam1, 1);
						break;
					default:
						CreateItemOnObject("G_I_MEDEQPMNT02", objectParam1, 1);
				}
				break;
			case 1:
				switch (Random(5)) {
					case 0:
						CreateItemOnObject("G_I_CREDITS001", objectParam1, (Random(50) + 20));
						break;
					case 1:
						CreateItemOnObject("G_I_MEDEQPMNT04", objectParam1, 1);
						break;
					case 2:
						CreateItemOnObject("G_I_DRDREPEQP002", objectParam1, 1);
						break;
					case 3:
						CreateItemOnObject("G_I_PARTS01", objectParam1, 1);
						break;
					default:
						CreateItemOnObject("G_I_MEDEQPMNT02", objectParam1, 1);
				}
				break;
		}
		(int1++);
	}
}

void main() {
	if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		sub3(OBJECT_SELF, 1, 2);
	}
}
