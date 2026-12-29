// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub1();

 void sub1() {
 	object oPC = GetFirstPC();
 	object oNPC = GetPartyMemberByIndex(0);
 	object oMember = GetPartyMemberByIndex(1);
 	object oMember2 = GetPartyMemberByIndex(2);
 	object oBodyItem = GetItemInSlot(1, oNPC);
 	if (GetTag(oBodyItem) == "tat17_sandperdis") {
 		AssignCommand(oNPC, ClearAllActions());
 		AssignCommand(oNPC, ActionUnequipItem(oBodyItem, 0));
 		AssignCommand(oNPC, ActionDoCommand(SetItemNonEquippable(oBodyItem, 1)));
 	}
 	oBodyItem = GetItemInSlot(1, oMember);
 	if (GetTag(oBodyItem) == "tat17_sandperdis") {
 		AssignCommand(oMember, ClearAllActions());
 		AssignCommand(oMember, ActionUnequipItem(oBodyItem, 0));
 		AssignCommand(oMember, ActionDoCommand(SetItemNonEquippable(oBodyItem, 1)));
 	}
 	oBodyItem = GetItemInSlot(1, oMember2);
 	if (GetTag(oBodyItem) == "tat17_sandperdis") {
 		AssignCommand(oMember2, ClearAllActions());
 		AssignCommand(oMember2, ActionUnequipItem(oBodyItem, 0));
 		AssignCommand(oMember2, ActionDoCommand(SetItemNonEquippable(oBodyItem, 1)));
 	}
 	ActionWait(1.0);
 	object oInvItem = GetFirstItemInInventory(oPC);
 	while (GetIsObjectValid(oInvItem) == TRUE) {
 		if (GetTag(oInvItem) == "tat17_sandperdis") {
 			SetItemNonEquippable(oInvItem, 1);
 		}
 		oInvItem = GetNextItemInInventory(oPC);
 	}
 }

 void main() {
 	object oEntering = GetEnteringObject();
 	object oPC = GetFirstPC();
 	object oTat18_tuskanfac = GetObjectByTag("tat18_tuskanfac", 0);
 	if (GetIsPC(oEntering) == TRUE) {
 		if (GetGlobalBoolean("tat_TuskenSuit") == TRUE) {
 			AdjustReputation(oPC, oTat18_tuskanfac, (-50));
 			SetGlobalBoolean("tat_TuskenSuit", 0);
 		}
 		sub1();
 	}
 }
