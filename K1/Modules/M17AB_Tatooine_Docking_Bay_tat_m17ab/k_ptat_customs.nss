#include "k_inc_tat"

 void main() {
 	object oEntering = GetEnteringObject();
 	object oTat17_01cust_01 = GetObjectByTag("tat17_01cust_01", 0);
 	object oPC = GetFirstPC();
 	if (((GetDockingPaidLocal(oTat17_01cust_01) == 0) && (GetIsPC(oEntering) == 1))) {
 		AssignCommand(oTat17_01cust_01, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", ""));
 	}
 }
