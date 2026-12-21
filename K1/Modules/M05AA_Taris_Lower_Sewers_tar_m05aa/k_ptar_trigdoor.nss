#include "k_inc_debug"
#include "k_inc_utility"

// Prototypes
 void UT_TeleportPartyMember(object objectParam1, location locationParam2);
 void sub5();
 void sub4(object objectParam1, object objectParam2, object objectParam3);
 void Db_PostString(string stringParam1, int intParam2, int intParam3, float floatParam4);
 int sub2(object objectParam1);
 int sub1(object objectParam1);


 void sub5() {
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

 void sub4(object objectParam1, object objectParam2, object objectParam3) {
	object oNPC = GetPartyMemberByIndex(0);
	object object3 = GetPartyMemberByIndex(1);
	object object5 = GetPartyMemberByIndex(2);
	sub5();
	if (GetIsObjectValid(oNPC)) {
		UT_TeleportPartyMember(oNPC, GetLocation(objectParam1));
		AssignCommand(oNPC, SetFacing(GetFacing(objectParam1)));
	}
	if (GetIsObjectValid(object3)) {
		UT_TeleportPartyMember(object3, GetLocation(objectParam2));
		DelayCommand(0.3, AssignCommand(object3, SetFacing(GetFacing(objectParam2))));
	}
	if (GetIsObjectValid(object5)) {
		UT_TeleportPartyMember(object5, GetLocation(objectParam3));
		DelayCommand(0.3, AssignCommand(object5, SetFacing(GetFacing(objectParam3))));
	}
 }


 int sub2(object objectParam1) {
	object oNearest = GetNearestCreature(3, 1, objectParam1, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	if (GetIsObjectValid(oNearest)) {
		if ((GetDistanceBetween(oNearest, objectParam1) < 10.0)) {
			return 1;
		}
	}
	return 0;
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
	object oEntering = GetEnteringObject();
	object oExiting = GetExitingObject();
	object oTar05_celltalker = GetObjectByTag("tar05_celltalker", 0);
	if (((((!sub1(oTar05_celltalker)) && (GetIsPC(oEntering) || GetIsPC(oExiting))) && IsNPCPartyMember(6)) && (!sub2(GetPartyMemberByIndex(0))))) {
		Db_PostString("DOOR TALK", 5, 5, 5.0);
		CancelCombat(GetPartyMemberByIndex(0));
		CancelCombat(GetPartyMemberByIndex(1));
		CancelCombat(GetPartyMemberByIndex(2));
		sub4(GetObjectByTag("tar05_wpmissiondoora", 0), GetObjectByTag("tar05_wpmissiondoorb", 0), GetObjectByTag("tar05_wpmissiondoorc", 0));
		AssignCommand(oTar05_celltalker, ActionStartConversation(oTar05_celltalker, "", 0, 0, 0, "", "", "", "", "", ""));
	}
 }
