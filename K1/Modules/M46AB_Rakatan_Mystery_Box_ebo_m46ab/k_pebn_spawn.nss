#include "k_inc_util_old"

void sub1(string stringParam1, string stringParam2, int intParam3, float floatParam4, int intParam5);

void sub1(string stringParam1, string stringParam2, int intParam3, float floatParam4, int intParam5) {
	if (floatParam4 < 1.5) {
		floatParam4 = 1.5;
	}
	{
		object oWP = GetWaypointByTag(stringParam2);
		object object3;
		if (GetIsObjectValid(oWP)) {
		int int2 = intParam5;
			int2;
		while (int2 != 0) {
			object3 = CreateObject(1, stringParam1, GetLocation(oWP), 0);
			(int2--);
		}
			(intParam3--);
		if (intParam3 > 0) {
			DelayCommand(floatParam4, sub1(stringParam1, stringParam2, intParam3, floatParam4, intParam5));
		}
		floatParam4 = (floatParam4 + floatParam4);
		}
	}
}

void main() {
	if (GetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO) == FALSE) {
		sub1("g_brakatan003", "Spawn_01", 1, 1.5, 1);
		SetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO, 1);
	}
}
