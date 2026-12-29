#include "k_inc_dan"

 void main() {
 	if (((GetIsPC(GetEnteringObject()) && GetGlobalBoolean("DAN_LEAVE_DONE")) && HasNeverTriggered())) {
 		AssignCommand(GetObjectByTag("dan14_cutscene01", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", ""));
 	}
 }
