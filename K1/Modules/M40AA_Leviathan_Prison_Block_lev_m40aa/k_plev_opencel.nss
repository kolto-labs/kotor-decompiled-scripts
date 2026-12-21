#include "k_inc_utility"

// Prototypes
void sub5(object objectParam1, int intParam2, int intParam3);
void sub4(int intParam1);
int sub3(int intParam1, int intParam2);
void sub2(string stringParam1);
void sub1(object objectParam1, int intParam2);

void sub5(object objectParam1, int intParam2, int intParam3) {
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

void sub4(int intParam1) {
	object object1 = GetItemPossessedBy(GetFirstPC(), "K_COMPUTER_SPIKE");
	if (GetIsObjectValid(object1)) {
		int int2 = GetItemStackSize(object1);
		if ((intParam1 < int2)) {
			intParam1 = (int2 - intParam1);
			SetItemStackSize(object1, intParam1);
		}
		else {
			if (((intParam1 > int2) || (intParam1 == int2))) {
				DestroyObject(object1, 0.0, 0, 0.0);
			}
		}
	}
}

int sub3(int intParam1, int intParam2) {
	float float1 = IntToFloat(GetSkillRank(intParam2, GetPartyMemberByIndex(0)));
	int int2;
	float1 = (float1 / 4.0);
	int2 = (intParam1 - FloatToInt(float1));
	if ((int2 < 1)) {
		if ((int2 <= (-3))) {
			int2 = 0;
		}
		else {
			int2 = 1;
		}
	}
	return int2;
}

void sub2(string stringParam1) {
	if ((!ShipBuild())) {
		PrintString(stringParam1);
	}
}

void sub1(object objectParam1, int intParam2) {
	if (GetIsObjectValid(objectParam1)) {
		if (((intParam2 == 1) || (intParam2 == 0))) {
			SetLocalBoolean(objectParam1, SW_PLOT_HAS_TALKED_TO, intParam2);
		}
	}
}

void main() {
	sub1(OBJECT_SELF, 1);
	sub2(("Module ID = " + ObjectToString(GetModule())));
	int int1 = sub3(3, 0);
	sub4(int1);
	sub5(GetModule(), SW_PLOT_COMPUTER_OPEN_DOORS, 1);
	object oAreaObject = GetFirstObjectInArea(GetArea(OBJECT_SELF), 8);
	while (GetIsObjectValid(oAreaObject)) {
		if ((!GetPlotFlag(oAreaObject))) {
			SetLocked(oAreaObject, 0);
			AssignCommand(oAreaObject, ActionOpenDoor(oAreaObject));
		}
		oAreaObject = GetNextObjectInArea(GetArea(OBJECT_SELF), 8);
	}
}
