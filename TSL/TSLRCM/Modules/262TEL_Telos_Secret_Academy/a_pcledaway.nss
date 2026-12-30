void main() {
	object oSister1 = GetObjectByTag("Sister1", 0);
	object oSister2 = GetObjectByTag("Sister2", 0);
	object oHandmaiden = GetObjectByTag("Handmaiden", 0);
	object oPC = GetFirstPC();
	object oWP_PC_Atris_End2 = GetWaypointByTag("WP_PC_Atris_End2");
	object oWP_PC_Atris_End3 = GetWaypointByTag("WP_PC_Atris_End3");
	object oWP_Handmaiden_0 = GetWaypointByTag("WP_Handmaiden_0");
	object oWP_Hand_Atris_1_1 = GetWaypointByTag("WP_Hand_Atris_1_1");
	object oWP_Hand_Atris_2_1 = GetWaypointByTag("WP_Hand_Atris_2_1");
	object oWP_Hand_Atris_1_2 = GetWaypointByTag("WP_Hand_Atris_1_2");
	object oWP_Hand_Atris_2_2 = GetWaypointByTag("WP_Hand_Atris_2_2");
	object oWP_Hand_Atris_1_3 = GetWaypointByTag("WP_Hand_Atris_1_3");
	object oWP_Hand_Atris_2_3 = GetWaypointByTag("WP_Hand_Atris_2_3");
	location lLoc = GetLocation(oWP_PC_Atris_End3);
	location lLoc2 = GetLocation(oWP_Hand_Atris_1_2);
	location lLoc3 = GetLocation(oWP_Hand_Atris_2_2);
	location lLoc4 = GetLocation(oWP_Hand_Atris_1_3);
	location lLoc5 = GetLocation(oWP_Hand_Atris_2_3);
	AssignCommand(oPC, ActionJumpToObject(oWP_PC_Atris_End2, 1));
	AssignCommand(oSister1, ActionJumpToObject(oWP_Hand_Atris_1_1, 1));
	AssignCommand(oSister2, ActionJumpToObject(oWP_Hand_Atris_2_1, 1));
	AssignCommand(oHandmaiden, ActionJumpToObject(oWP_Hand_Atris_2_1, 1));
	AssignCommand(oSister1, ActionMoveToLocation(lLoc2, 0));
	AssignCommand(oSister2, ActionMoveToLocation(lLoc3, 0));
	DelayCommand(9.0, AssignCommand(oPC, ActionMoveToLocation(lLoc, 0)));
	DelayCommand(11.0, AssignCommand(oSister1, ActionMoveToLocation(lLoc4, 0)));
	DelayCommand(11.0, AssignCommand(oSister2, ActionMoveToLocation(lLoc5, 0)));
}
