#include "k_inc_dan"

void main() {
	object oUser = GetLastUsedBy();
	if ((oUser == GetFirstPC())) {
		SetGlobalNumber("DAN_BASTILA_ZONE", 4);
		SetGlobalBoolean("DAN_STARMAP_DONE", 1);
		AssignCommand(GetBastila(), ActionStartConversation(oUser, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
