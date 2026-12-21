#include "k_inc_utility"

// Prototypes
void sub3();
void sub2(int intParam1);
void sub1(object objectParam1, int intParam2, int intParam3);

void sub3() {
	object oAreaObject = GetFirstObjectInArea(GetArea(OBJECT_SELF), 1);
	object oVornsBike = GetObjectByTag("VornsBike", 0);
	object oNPC = GetPartyMemberByIndex(0);
	object object8 = GetPartyMemberByIndex(1);
	object object10 = GetPartyMemberByIndex(2);
	while ((oAreaObject != OBJECT_INVALID)) {
		if (((((((oAreaObject != oNPC) && (oAreaObject != object8)) && (oAreaObject != object10)) && (GetTag(oAreaObject) != "vornsdroid")) && (GetTag(oAreaObject) != "Vorn")) && (GetTag(oAreaObject) != "vornsdroid2"))) {
			DestroyObject(oAreaObject, 0.0, 1, 0.0);
		}
		oAreaObject = GetNextObjectInArea(GetArea(OBJECT_SELF), 1);
	}
}

void sub2(int intParam1) {
	object object1 = GetItemPossessedBy(GetFirstPC(), "K_REPAIR_PART");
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

void sub1(object objectParam1, int intParam2, int intParam3) {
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

void main() {
	ClearAllActions();
	sub1(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO, 1);
	sub2(1);
	SetGlobalBoolean("Tat_VornDroid_Mess", 1);
	sub3();
}
