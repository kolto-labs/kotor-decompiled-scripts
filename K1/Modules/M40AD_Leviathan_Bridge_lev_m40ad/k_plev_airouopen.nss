#include "k_inc_utility"

// Prototypes
void sub2();
void sub1(string stringParam1, int intParam2, int intParam3, float floatParam4);

void sub2() {
	int int1;
	object oNPC;
	effect effect1;
	object oNearestLev40_wpairlocka = GetNearestObjectByTag("lev40_wpairlocka", OBJECT_SELF, 1);
	object oNearestLev40_wpairlockb = GetNearestObjectByTag("lev40_wpairlockb", OBJECT_SELF, 1);
	int1 = 1;
	while ((int1 < GetPartyMemberCount())) {
		oNPC = GetPartyMemberByIndex(int1);
		AssignCommand(oNPC, ClearAllActions());
		if ((int1 == 1)) {
			AssignCommand(oNPC, ActionJumpToObject(oNearestLev40_wpairlocka, 0));
		}
		else {
			AssignCommand(oNPC, ActionJumpToObject(oNearestLev40_wpairlockb, 0));
		}
		(int1++);
	}
	SetGlobalBoolean("LEV_SPACESUIT", 1);
	SetGlobalNumber("LEV_SPACEWALK", 45);
	int1 = 0;
	while ((int1 < GetPartyMemberCount())) {
		oNPC = GetPartyMemberByIndex(int1);
		AssignCommand(oNPC, ActionUnequipItem(GetItemInSlot(5, oNPC), 0));
		AssignCommand(oNPC, ActionUnequipItem(GetItemInSlot(4, oNPC), 0));
		sub1("APPLYING DISGUISE", 5, (5 + int1), 5.0);
		ApplyEffectToObject(2, EffectDisguise(279), oNPC, 0.0);
		(int1++);
	}
}

void sub1(string stringParam1, int intParam2, int intParam3, float floatParam4) {
	if ((!ShipBuild())) {
		AurPostString(stringParam1, intParam2, intParam3, floatParam4);
	}
}

void main() {
	int int1;
	object oNPC;
	object oNearestLev40_airlockin = GetNearestObjectByTag("lev40_airlockin", OBJECT_SELF, 1);
	AssignCommand(oNearestLev40_airlockin, ActionCloseDoor(oNearestLev40_airlockin));
	oNPC = GetItemPossessedBy(GetFirstPC(), "lev40_spacesuit");
	if ((!GetIsObjectValid(oNPC))) {
		sub1("NO SPACE SUIT", 5, 5, 5.0);
		int1 = 0;
		while ((int1 < GetPartyMemberCount())) {
			oNPC = GetPartyMemberByIndex(int1);
			ApplyEffectToObject(0, EffectDeath(0, 1), oNPC, 0.0);
			(int1++);
		}
		return;
	}
	if (GetGlobalBoolean("LEV_SPACESUIT")) {
		return;
	}
	SetPlayerRestrictMode(1);
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	DelayCommand(1.0, sub2());
	DelayCommand(1.5, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
}
