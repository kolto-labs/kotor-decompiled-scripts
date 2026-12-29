// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub1(int intParam1);

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05, intParam1);
 	}
 	return;
 }

 void main() {
 	object oPC = GetFirstPC();
 	object oNPC = GetPartyMemberByIndex(0);
 	object oMember = GetPartyMemberByIndex(1);
 	object oMember2 = GetPartyMemberByIndex(2);
 	object oTat18_bantha1 = GetObjectByTag("tat18_bantha1", 0);
 	object oTat18_bantha2 = GetObjectByTag("tat18_bantha2", 0);
 	object oTat18_bantha3 = GetObjectByTag("tat18_bantha3", 0);
 	object oTat18_wp_player1 = GetWaypointByTag("tat18_wp_player1");
 	object oTat18_wp_player2 = GetWaypointByTag("tat18_wp_player2");
 	object oTat18_wp_party1 = GetWaypointByTag("tat18_wp_party1");
 	object oTat18_wp_party2 = GetWaypointByTag("tat18_wp_party2");
 	object oTat18_wp_party3 = GetWaypointByTag("tat18_wp_party3");
 	object oTat18_wp_party4 = GetWaypointByTag("tat18_wp_party4");
 	object oTat18_wp_bantha1 = GetWaypointByTag("tat18_wp_bantha1");
 	object oTat18_wp_bantha2 = GetWaypointByTag("tat18_wp_bantha2");
 	object oTat18_wp_bantha3 = GetWaypointByTag("tat18_wp_bantha3");
 	object oTat18_wp_bantha4 = GetWaypointByTag("tat18_wp_bantha4");
 	object oTat18_wp_bantha5 = GetWaypointByTag("tat18_wp_bantha5");
 	object oTat18_wp_bantha6 = GetWaypointByTag("tat18_wp_bantha6");
 	object object39 = GetItemPossessedBy(oPC, "tat20_banthafod");
 	DestroyObject(object39, 0.0, 0, 0.0);
 	sub1(1);
 	AssignCommand(oNPC, ClearAllActions());
 	AssignCommand(oMember, ClearAllActions());
 	AssignCommand(oMember2, ClearAllActions());
 	AssignCommand(oNPC, ActionJumpToObject(oTat18_wp_player1, 1));
 	AssignCommand(oNPC, ActionMoveToObject(oTat18_wp_player2, 1, 1.0));
 	AssignCommand(oMember, ActionJumpToObject(oTat18_wp_party1, 1));
 	AssignCommand(oMember, ActionMoveToObject(oTat18_wp_party3, 1, 1.0));
 	AssignCommand(oMember2, ActionJumpToObject(oTat18_wp_party2, 1));
 	AssignCommand(oMember2, ActionMoveToObject(oTat18_wp_party4, 1, 1.0));
 	if (GetTag(OBJECT_SELF) == "tat18_bantha1") {
 		ClearAllActions();
 		AssignCommand(oTat18_bantha2, ClearAllActions());
 		AssignCommand(oTat18_bantha3, ClearAllActions());
 		AssignCommand(oTat18_bantha2, ActionJumpToObject(oTat18_wp_bantha2, 1));
 		AssignCommand(oTat18_bantha2, ActionForceMoveToObject(oTat18_wp_bantha5, 0, 1.0, 8.0));
 		AssignCommand(oTat18_bantha3, ActionJumpToObject(oTat18_wp_bantha3, 1));
 		AssignCommand(oTat18_bantha3, ActionForceMoveToObject(oTat18_wp_bantha6, 0, 1.0, 8.0));
 		ActionJumpToObject(oTat18_wp_bantha1, 1);
 		ActionForceMoveToObject(oTat18_wp_bantha4, 0, 1.0, 8.0);
 	}
 	else {
 		if (GetTag(OBJECT_SELF) == "tat18_bantha2") {
 			ClearAllActions();
 			AssignCommand(oTat18_bantha1, ClearAllActions());
 			AssignCommand(oTat18_bantha3, ClearAllActions());
 			AssignCommand(oTat18_bantha1, ActionJumpToObject(oTat18_wp_bantha1, 1));
 			AssignCommand(oTat18_bantha1, ActionForceMoveToObject(oTat18_wp_bantha4, 0, 1.0, 8.0));
 			AssignCommand(oTat18_bantha3, ActionJumpToObject(oTat18_wp_bantha3, 1));
 			AssignCommand(oTat18_bantha3, ActionForceMoveToObject(oTat18_wp_bantha6, 0, 1.0, 8.0));
 			ActionJumpToObject(oTat18_wp_bantha2, 1);
 			ActionForceMoveToObject(oTat18_wp_bantha5, 0, 1.0, 8.0);
 		}
 		else {
 			if (GetTag(OBJECT_SELF) == "tat18_bantha3") {
 				ClearAllActions();
 				AssignCommand(oTat18_bantha1, ClearAllActions());
 				AssignCommand(oTat18_bantha2, ClearAllActions());
 				AssignCommand(oTat18_bantha1, ActionJumpToObject(oTat18_wp_bantha1, 1));
 				AssignCommand(oTat18_bantha1, ActionForceMoveToObject(oTat18_wp_bantha4, 0, 1.0, 8.0));
 				AssignCommand(oTat18_bantha2, ActionJumpToObject(oTat18_wp_bantha2, 1));
 				AssignCommand(oTat18_bantha2, ActionForceMoveToObject(oTat18_wp_bantha5, 0, 1.0, 8.0));
 				ActionJumpToObject(oTat18_wp_bantha3, 1);
 				ActionForceMoveToObject(oTat18_wp_bantha6, 0, 1.0, 8.0);
 			}
 		}
 	}
 }
