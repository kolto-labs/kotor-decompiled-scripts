#include "k_inc_debug"
#include "k_inc_utility"

// Prototypes
 void sub7();
 void sub6(string stringParam1, string stringParam2, object objectParam3);
 void sub5(object objectParam1, int intParam2, int intParam3);
 void sub4();
 void sub3(object objectParam1, int intParam2);
 int sub2(object objectParam1);
 void Db_PostString(string stringParam1, int intParam2, int intParam3, float floatParam4);

 void sub7() {
	int int1 = 0;
	object oNPC = GetPartyMemberByIndex(int1);
	while (GetIsObjectValid(oNPC)) {
		if ((GetCurrentHitPoints(oNPC) < 1)) {
			ApplyEffectToObject(0, EffectResurrection(), oNPC, 0.0);
			ApplyEffectToObject(0, EffectHeal(1), oNPC, 0.0);
		}
		(int1++);
		oNPC = GetPartyMemberByIndex(int1);
	}
 }

 void sub6(string stringParam1, string stringParam2, object objectParam3) {
	object object1 = GetObjectByTag(stringParam1, 0);
	object oPC = GetFirstPC();
	sub7();
	if ((GetIsObjectValid(object1) == 1)) {
		if ((oPC == GetPartyMemberByIndex(0))) {
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(object1, ClearAllActions());
			CancelCombat(oPC);
			AssignCommand(object1, ActionStartConversation(oPC, stringParam2, 0, 0, 1, "", "", "", "", "", ""));
		}
		else {
			SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
			SetPartyLeader(0xFFFFFFFF);
			object oNPC = GetPartyMemberByIndex(1);
			object object8 = GetPartyMemberByIndex(2);
			NoClicksFor(0.7);
			AssignCommand(oPC, ClearAllActions());
			AssignCommand(object1, ClearAllActions());
			CancelCombat(oPC);
			if ((GetIsObjectValid(objectParam3) == 1)) {
				AssignCommand(oPC, DelayCommand(0.2, JumpToObject(objectParam3, 1)));
				AssignCommand(oPC, DelayCommand(0.4, SetFacingPoint(GetPosition(object1))));
			}
			else {
				AssignCommand(oPC, DelayCommand(0.2, JumpToObject(object1, 1)));
			}
			AssignCommand(oNPC, DelayCommand(0.5, JumpToObject(oPC, 1)));
			AssignCommand(object8, DelayCommand(0.5, JumpToObject(oPC, 1)));
			AssignCommand(object1, ActionDoCommand(SetGlobalFadeIn(0.5, 2.0, 0.0, 0.0, 0.0)));
			AssignCommand(object1, ActionStartConversation(oPC, stringParam2, 0, 0, 1, "", "", "", "", "", ""));
		}
	}
 }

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

 void sub4() {
	object oTar10_kandona001;
	object oAreaObject;
	oTar10_kandona001 = CreateObject(1, "tar10_kandona001", GetLocation(GetObjectByTag("tar10_wpkandon2", 0)), 0);
	if (((!GetIsObjectValid(oTar10_kandona001)) || (!GetIsObjectValid(GetObjectByTag("tar03_wpkandon", 0))))) {
		Db_PostString("KANDON BAD", 5, 6, 5.0);
	}
	else {
		Db_PostString("KANDON GOOD", 5, 6, 5.0);
	}
	oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	while (GetIsObjectValid(oAreaObject)) {
		if (((GetObjectType(oAreaObject) == 1) && (GetStandardFaction(oAreaObject) == 1))) {
			DestroyObject(oAreaObject, 0.0, 1, 0.0);
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
	sub5(oTar10_kandona001, SW_PLOT_BOOLEAN_01, 1);
	sub6(GetTag(oTar10_kandona001), "", OBJECT_INVALID);
 }

 void sub3(object objectParam1, int intParam2) {
	if (GetIsObjectValid(objectParam1)) {
		if (((intParam2 == 1) || (intParam2 == 0))) {
			SetLocalBoolean(objectParam1, SW_PLOT_HAS_TALKED_TO, intParam2);
		}
	}
 }

 int sub2(object objectParam1) {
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
	object oEntering = GetEnteringObject();
	Db_PostString("SPAWNING KANDOR", 5, 5, 5.0);
	if ((((GetIsPC(oEntering) && (!sub2(OBJECT_SELF))) && GetGlobalBoolean("Tar_GadonDead")) && (!GetGlobalBoolean("Tar_SwoopRace")))) {
		sub3(OBJECT_SELF, 1);
		NoClicksFor(1.2);
		DelayCommand(1.0, sub4());
	}
 }
