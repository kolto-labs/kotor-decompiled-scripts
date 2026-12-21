#include "k_inc_end"

void main() {
	if (HasNeverTriggered()) {
		object oPC = GetFirstPC();
		SetCarthState(4);
		AssignCommand(GetCarth(), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
	}
}
