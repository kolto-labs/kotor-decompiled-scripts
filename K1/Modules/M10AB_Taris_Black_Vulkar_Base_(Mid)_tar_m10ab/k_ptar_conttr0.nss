#include "k_inc_util_old"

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
						CreateItemOnObject("G_I_CREDITS001", objectParam1, (Random(20) + 1));
						break;
					case 1:
						CreateItemOnObject("G_I_DRDREPEQP001", objectParam1, 1);
						break;
					case 2:
						CreateItemOnObject("G_I_MEDEQPMNT04", objectParam1, 1);
						break;
					default:
						CreateItemOnObject("G_I_MEDEQPMNT01", objectParam1, 1);
				}
				break;
			case 1:
				switch (Random(11)) {
					case 0:
						CreateItemOnObject("G_W_BLSTRPSTL001", objectParam1, 1);
						break;
					case 1:
						CreateItemOnObject("G_I_SECSPIKE01", objectParam1, 1);
						break;
					case 2:
						CreateItemOnObject("G_I_PROGSPIKE01", objectParam1, 1);
						break;
					case 3:
						CreateItemOnObject("G_A_CLASS5001", objectParam1, 1);
						break;
					case 4:
						CreateItemOnObject("G_W_FRAGGREN01", objectParam1, 1);
						break;
					case 5:
						CreateItemOnObject("G_W_STUNGREN01", objectParam1, 1);
						break;
					case 6:
						CreateItemOnObject("G_W_IONGREN01", objectParam1, 1);
						break;
					case 7:
						CreateItemOnObject("G_W_SONICGREN01", objectParam1, 1);
						break;
					case 8:
						CreateItemOnObject("G_W_VBROSHORT01", objectParam1, 1);
						break;
					case 9:
						CreateItemOnObject("G_W_STUNBATON01", objectParam1, 1);
						break;
					default:
						CreateItemOnObject("G_I_CREDITS001", objectParam1, (Random(40) + 20));
						break;
				}
				break;
			case 2:
				switch (Random(5)) {
					case 0:
						CreateItemOnObject("G_W_BLSTRPSTL001", objectParam1, 1);
						break;
					case 1:
						CreateItemOnObject("G_W_QTRSTAFF01", objectParam1, 1);
						break;
					case 2:
						CreateItemOnObject("G_I_MEDEQPMNT01", objectParam1, 1);
						break;
					case 3:
						CreateItemOnObject("G_A_CLASS4001", objectParam1, 1);
						break;
					default:
						CreateItemOnObject("G_I_CREDITS001", objectParam1, (Random(20) + 1));
						break;
				}
				break;
		}
		(int1++);
	}
}

void main() {
	if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		sub3(OBJECT_SELF, 0, 2);
	}
}
