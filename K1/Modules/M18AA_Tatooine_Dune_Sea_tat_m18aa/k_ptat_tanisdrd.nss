#include "k_inc_tat"

 void main() {
 	object oPC = GetFirstPC();
 	object oTat18_10tanis_01 = GetObjectByTag("tat18_10tanis_01", 0);
 	if ((UT_GetTalkedToBooleanFlag(oTat18_10tanis_01) == 1)) {
 		ActionStartConversation(oPC, "", 0, 1, 0, "", "", "", "", "", "");
 	}
 	else {
 		SetTanisShoutLocal(1, oTat18_10tanis_01);
 		AssignCommand(oTat18_10tanis_01, ActionStartConversation(oTat18_10tanis_01, "", 0, 0, 1, "", "", "", "", "", ""));
 	}
 }
