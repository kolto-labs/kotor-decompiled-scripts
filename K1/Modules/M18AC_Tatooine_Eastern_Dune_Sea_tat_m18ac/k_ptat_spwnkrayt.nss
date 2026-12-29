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
 	object oTat18_kraytdrag = GetObjectByTag("tat18_kraytdrag", 0);
 	object oTat18_huntertalk = GetObjectByTag("tat18_huntertalk", 0);
 	object oTat18_kraytcave = GetObjectByTag("tat18_kraytcave", 0);
 	object oTat18_wp_starmap = GetWaypointByTag("tat18_wp_starmap");
 	object oTat18_wp_kraytft = GetWaypointByTag("tat18_wp_kraytft");
 	DestroyObject(oTat18_kraytcave, 0.0, 0, 0.0);
 	DestroyObject(oTat18_huntertalk, 0.0, 0, 0.0);
 	sub1(1);
 	object oInvItem = GetFirstItemInInventory(oTat18_kraytdrag);
 	while (GetIsObjectValid(oInvItem) == TRUE) {
 		DestroyObject(oInvItem, 0.0, 0, 0.0);
 		oInvItem = GetNextItemInInventory(oTat18_kraytdrag);
 	}
 	AssignCommand(oTat18_kraytdrag, ClearAllActions());
 	AssignCommand(oTat18_kraytdrag, ActionJumpToObject(oTat18_wp_kraytft, 1));
 	SetFacingPoint(GetPosition(oTat18_kraytdrag));
 }
