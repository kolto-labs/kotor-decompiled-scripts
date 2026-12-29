#include "k_inc_tat"

 void main() {
 	object oPC = GetFirstPC();
 	object oTat18_kraytspeak = GetObjectByTag("tat18_kraytspeak", 0);
 	object oEntering = GetEnteringObject();
 	if (((GetKraytFightGlobal() == 0) && (IsObjectPartyMember(oEntering) == 1))) {
 		AssignCommand(oTat18_kraytspeak, ActionStartConversation(oPC, "tat18_scream", 0, 0, 1, "", "", "", "", "", ""));
 	}
 }
