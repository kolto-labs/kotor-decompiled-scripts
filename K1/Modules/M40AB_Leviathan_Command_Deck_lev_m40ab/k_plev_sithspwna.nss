#include "k_inc_utility"

// Prototypes
void sub4(string stringParam1, int intParam2, int intParam3, float floatParam4);
void sub3(object objectParam1);
void sub2(object objectParam1, int intParam2);
int sub1(object objectParam1);

void sub4(string stringParam1, int intParam2, int intParam3, float floatParam4) {
	if ((!ShipBuild())) {
		AurPostString(stringParam1, intParam2, intParam3, floatParam4);
	}
}

void sub3(object objectParam1) {
	sub4(("MOVING OUT - " + GetTag(objectParam1)), 5, 5, 5.0);
	ClearAllActions();
	ActionMoveToLocation(GetLocation(objectParam1), 1);
}

void sub2(object objectParam1, int intParam2) {
	if (GetIsObjectValid(objectParam1)) {
		if (((intParam2 == 1) || (intParam2 == 0))) {
			SetLocalBoolean(objectParam1, SW_PLOT_HAS_TALKED_TO, intParam2);
		}
	}
}

int sub1(object objectParam1) {
	int nLocalBool;
	if (GetIsObjectValid(objectParam1)) {
		nLocalBool = GetLocalBoolean(objectParam1, SW_PLOT_HAS_TALKED_TO);
		if ((nLocalBool > 0)) {
			return 1;
		}
	}
	return 0;
}

void main() {
	object oNearestLev40_wpsithspawna = GetNearestObjectByTag("lev40_wpsithspawna", OBJECT_SELF, 1);
	object oG_sithtroop06;
	object oEntering = GetEnteringObject();
	object object6 = OBJECT_SELF;
	if ((((!sub1(OBJECT_SELF)) && GetGlobalBoolean("LEV_SAULDEAD")) && GetIsPC(oEntering))) {
		sub2(OBJECT_SELF, 1);
		oG_sithtroop06 = CreateObject(1, "g_sithtroop06", GetLocation(oNearestLev40_wpsithspawna), 0);
		AssignCommand(oG_sithtroop06, sub3(oEntering));
	}
}
