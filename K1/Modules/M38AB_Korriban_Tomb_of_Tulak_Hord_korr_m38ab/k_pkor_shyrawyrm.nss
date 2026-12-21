#include "k_inc_utility"

// Prototypes
void sub5(int intParam1, string stringParam2, location locationParam3);
void sub4(string stringParam1, int intParam2, int intParam3, float floatParam4);
void sub3(object objectParam1, int intParam2, int intParam3);
int sub2(object objectParam1, int intParam2);
void sub1(string stringParam1, string stringParam2, string stringParam3);

void sub5(int intParam1, string stringParam2, location locationParam3) {
	object object1 = CreateObject(intParam1, stringParam2, locationParam3, 0);
}

void sub4(string stringParam1, int intParam2, int intParam3, float floatParam4) {
	if ((!ShipBuild())) {
		AurPostString(stringParam1, intParam2, intParam3, floatParam4);
	}
}

void sub3(object objectParam1, int intParam2, int intParam3) {
	int nLevel = GetHitDice(GetFirstPC());
	if ((intParam3 == 1)) {
		if (((((intParam2 == SW_PLOT_COMPUTER_OPEN_DOORS) || (intParam2 == SW_PLOT_REPAIR_WEAPONS)) || (intParam2 == SW_PLOT_REPAIR_TARGETING_COMPUTER)) || (intParam2 == SW_PLOT_REPAIR_SHIELDS))) {
			GiveXPToCreature(GetFirstPC(), (nLevel * 15));
		}
		else {
			if ((((intParam2 == SW_PLOT_COMPUTER_USE_GAS) || (intParam2 == SW_PLOT_REPAIR_ACTIVATE_PATROL_ROUTE)) || (intParam2 == SW_PLOT_COMPUTER_MODIFY_DROID))) {
				GiveXPToCreature(GetFirstPC(), (nLevel * 20));
			}
			else {
				if (((intParam2 == SW_PLOT_COMPUTER_DEACTIVATE_TURRETS) || (intParam2 == SW_PLOT_COMPUTER_DEACTIVATE_DROIDS))) {
					GiveXPToCreature(GetFirstPC(), (nLevel * 10));
				}
			}
		}
	}
	if ((((intParam2 >= 0) && (intParam2 <= 19)) && GetIsObjectValid(objectParam1))) {
		if (((intParam3 == 1) || (intParam3 == 0))) {
			SetLocalBoolean(objectParam1, intParam2, intParam3);
		}
	}
}

int sub2(object objectParam1, int intParam2) {
	int nLocalBool;
	if ((((intParam2 >= 0) && (intParam2 <= 19)) && GetIsObjectValid(objectParam1))) {
		nLocalBool = GetLocalBoolean(objectParam1, intParam2);
		if ((nLocalBool > 0)) {
			return 1;
		}
	}
	return 0;
}

void sub1(string stringParam1, string stringParam2, string stringParam3) {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(0);
	object object5 = GetObjectByTag(stringParam2, 0);
	object object7 = GetObjectByTag(stringParam3, 0);
	location location1 = GetLocation(object5);
	location location3 = GetLocation(object7);
	if (((GetEnteringObject() == oNPC) && (!sub2(OBJECT_SELF, SW_PLOT_BOOLEAN_01)))) {
		sub3(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
		int nLevel = GetHitDice(oPC);
		sub4(("Level: " + IntToString(nLevel)), 10, 10, 5.0);
		if (((nLevel > 11) && (nLevel < 15))) {
			sub5(1, stringParam1, location1);
		}
		else {
			if ((nLevel >= 15)) {
				sub5(1, stringParam1, location1);
				sub5(1, stringParam1, location3);
			}
		}
	}
}

void main() {
	sub1("k38b_enc_shywyrm", "k38b_way_wyrma", "k38b_way_wyrmb");
}
