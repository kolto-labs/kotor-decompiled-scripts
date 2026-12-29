#include "k_inc_utility"
#include "k_inc_debug"

 // Prototypes
 int sub2(object objectParam1);

 int sub2(object objectParam1) {
 	object oNearest = GetNearestCreature(3, 1, objectParam1, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
 	if (GetIsObjectValid(oNearest)) {
 		if (GetDistanceBetween(oNearest, objectParam1) < 10.0) {
 			return 1;
 		}
 	}
 	return 0;
 }

 void main() {
 	object oEntering = GetEnteringObject();
 	object oExiting = GetExitingObject();
 	object oTar05_celltalker = GetObjectByTag("tar05_celltalker", 0);
 	if ((((!UT_GetTalkedToBooleanFlag(oTar05_celltalker)) && (GetIsPC(oEntering) || GetIsPC(oExiting))) && IsNPCPartyMember(6)) && (!sub2(GetPartyMemberByIndex(0)))) {
 		Db_PostString("DOOR TALK", 5, 5, 5.0);
 		CancelCombat(GetPartyMemberByIndex(0));
 		CancelCombat(GetPartyMemberByIndex(1));
 		CancelCombat(GetPartyMemberByIndex(2));
 		UT_TeleportWholeParty(GetObjectByTag("tar05_wpmissiondoora", 0), GetObjectByTag("tar05_wpmissiondoorb", 0), GetObjectByTag("tar05_wpmissiondoorc", 0));
 		AssignCommand(oTar05_celltalker, ActionStartConversation(oTar05_celltalker, "", 0, 0, 0, "", "", "", "", "", ""));
 	}
 }
