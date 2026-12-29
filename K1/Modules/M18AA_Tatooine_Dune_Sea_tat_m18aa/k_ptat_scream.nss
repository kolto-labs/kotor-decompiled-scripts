#include "k_inc_tat"

 void main() {
 	object oEntering = GetEnteringObject();
 	if (((GetKraytDeadGlobal() == 0) && (GetKraytFightGlobal() == 0))) {
 		AssignCommand(oEntering, ActionStartConversation(oEntering, "tat18_scream", 0, 0, 1, "", "", "", "", "", ""));
 	}
 }
