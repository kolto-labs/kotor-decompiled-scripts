#include "k_inc_tat"

 void main() {
 	object oPC = GetFirstPC();
 	object oTat18_10tanis_01 = GetObjectByTag("tat18_10tanis_01", 0);
 	object oEntering = GetEnteringObject();
 	if (((GetIsPC(oEntering) == 1) && (GetIsObjectValid(oTat18_10tanis_01) == 1))) {
 		SetTanisCallLocal(1, oTat18_10tanis_01);
 		AssignCommand(oTat18_10tanis_01, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", ""));
 	}
 }
