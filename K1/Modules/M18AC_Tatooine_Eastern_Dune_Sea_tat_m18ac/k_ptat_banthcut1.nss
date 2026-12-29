// GetStringByStrRef hotfix

#include "k_inc_tat"

 void sub1(int intParam1);

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01, intParam1);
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
 	object oTat18_huntertalk = GetObjectByTag("tat18_huntertalk", 0);
 	object oTat18_hunter_01 = GetObjectByTag("tat18_hunter_01", 0);
 	DestroyObject(oTat18_huntertalk, 0.0, 0, 0.0);
 	DestroyObject(oTat18_hunter_01, 0.0, 1, 0.0);
 	sub1(1);
 	object oTat18_wp_player4 = GetWaypointByTag("tat18_wp_player4");
 	object oTat18_wp_party5 = GetWaypointByTag("tat18_wp_party5");
 	object oTat18_wp_party6 = GetWaypointByTag("tat18_wp_party6");
 	object oTat18_wp_party7 = GetWaypointByTag("tat18_wp_party7");
 	object oTat18_wp_party8 = GetWaypointByTag("tat18_wp_party8");
 	object oTat18_wp_player5 = GetWaypointByTag("tat18_wp_player5");
 	object oTat18_wp_bantha7 = GetWaypointByTag("tat18_wp_bantha7");
 	object oTat18_wp_bantha8 = GetWaypointByTag("tat18_wp_bantha8");
 	object oTat18_wp_bantha9 = GetWaypointByTag("tat18_wp_bantha9");
 	object oTat18_wp_banthaa = GetWaypointByTag("tat18_wp_banthaa");
 	object oTat18_wp_banthab = GetWaypointByTag("tat18_wp_banthab");
 	object oTat18_wp_banthac = GetWaypointByTag("tat18_wp_banthac");
 	object oTat18_wp_ambush1 = GetWaypointByTag("tat18_wp_ambush1");
 	object oTat18_wp_ambush2 = GetWaypointByTag("tat18_wp_ambush2");
 	object oTat18_wp_ambush3 = GetWaypointByTag("tat18_wp_ambush3");
 	object oTat18_wp_ambush4 = GetWaypointByTag("tat18_wp_ambush4");
 	location lLoc = GetLocation(oTat18_wp_ambush1);
 	location lLoc2 = GetLocation(oTat18_wp_ambush2);
 	location lLoc3 = GetLocation(oTat18_wp_ambush3);
 	location lLoc4 = GetLocation(oTat18_wp_ambush4);
 	CreateObject(1, "tat18_tuskamb_01", lLoc, 0);
 	CreateObject(1, "tat18_tuskamb_02", lLoc2, 0);
 	CreateObject(1, "tat18_tuskamb_03", lLoc3, 0);
 	CreateObject(1, "tat18_tuskamb_04", lLoc4, 0);
 	AssignCommand(oNPC, ClearAllActions());
 	AssignCommand(oMember, ClearAllActions());
 	AssignCommand(oMember2, ClearAllActions());
 	AssignCommand(oTat18_bantha1, ClearAllActions());
 	AssignCommand(oTat18_bantha2, ClearAllActions());
 	AssignCommand(oTat18_bantha3, ClearAllActions());
 	AssignCommand(oNPC, ActionJumpToObject(oTat18_wp_player5, 1));
 	AssignCommand(oNPC, ActionMoveToObject(oTat18_wp_player4, 1, 1.0));
 	AssignCommand(oMember, ActionJumpToObject(oTat18_wp_party7, 1));
 	AssignCommand(oMember, ActionMoveToObject(oTat18_wp_party5, 1, 1.0));
 	AssignCommand(oMember2, ActionJumpToObject(oTat18_wp_party8, 1));
 	AssignCommand(oMember2, ActionMoveToObject(oTat18_wp_party6, 1, 1.0));
 	AssignCommand(oTat18_bantha1, ActionJumpToObject(oTat18_wp_banthaa, 1));
 	AssignCommand(oTat18_bantha2, ActionJumpToObject(oTat18_wp_banthab, 1));
 	AssignCommand(oTat18_bantha3, ActionJumpToObject(oTat18_wp_banthac, 1));
 	AssignCommand(oTat18_bantha1, ActionForceMoveToObject(oTat18_wp_bantha7, 0, 1.0, 30.0));
 	AssignCommand(oTat18_bantha2, ActionForceMoveToObject(oTat18_wp_bantha8, 0, 1.0, 30.0));
 	AssignCommand(oTat18_bantha3, ActionForceMoveToObject(oTat18_wp_bantha9, 0, 1.0, 30.0));
 }
