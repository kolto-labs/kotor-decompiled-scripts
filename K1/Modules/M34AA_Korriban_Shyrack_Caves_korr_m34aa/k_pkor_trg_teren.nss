#include "k_inc_utility"

// Prototypes
void sub4(object objectParam1, int intParam2, int intParam3);
void sub3(int intParam1);
int sub2(object objectParam1, int intParam2);
int sub1();

void sub4(object objectParam1, int intParam2, int intParam3) {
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

void sub3(int intParam1) {
	sub4(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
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

int sub1() {
	return sub2(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void main() {
	object oKor34_monster = GetObjectByTag("kor34_monster", 0);
	if (((GetEnteringObject() == oKor34_monster) && (!sub1()))) {
		sub3(1);
		ChangeToStandardFaction(oKor34_monster, 3);
	}
}
