#include "k_inc_dan"

 void main() {
 	object object1 = GetLastUsedBy();
 	if ((object1 == GetFirstPC())) {
 		SetGlobalNumber("DAN_BASTILA_ZONE", 4);
 		SetGlobalBoolean("DAN_STARMAP_DONE", 1);
 		AssignCommand(GetBastila(), ActionStartConversation(object1, "", 0, 0, 0, "", "", "", "", "", ""));
 	}
 }
