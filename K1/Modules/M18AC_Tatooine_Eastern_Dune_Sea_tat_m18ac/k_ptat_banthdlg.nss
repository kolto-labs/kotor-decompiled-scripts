// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub1();

 int sub1() {
 	return UT_GetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_05);
 }

 void main() {
 	object oPC = GetFirstPC();
 	object oNearest = GetNearestCreature(3, 1, oPC, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
 	object object5 = GetItemPossessedBy(oPC, "tat20_banthafod");
 	int int1 = GetListenPatternNumber();
 	if (int1 == (-1)) {
 		if ((GetIsObjectValid(oNearest) == FALSE) && (sub1() == 0)) {
 			if (GetBanthaFollowLocal() == 0) {
 				if (GetIsObjectValid(object5) == TRUE) {
 					BeginConversation("", oPC);
 					return;
 				}
 				else {
 					BeginConversation("", OBJECT_SELF);
 					return;
 				}
 			}
 		}
 		ExecuteScript("k_def_dialbool", OBJECT_SELF, int1);
 	}
 }
