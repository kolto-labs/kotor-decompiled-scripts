#include "k_inc_end"

void main() {
	if (HasNeverTriggered()) {
		SetGlobalNumber("END_TRASK_DLG", 16);
		ActionStartConversation(GetLastUsedBy(), "end_trask01", 0, 0, 1, "", "", "", "", "", "");
	}
	else {
		ActionStartConversation(GetLastUsedBy(), "", 0, 1, 0, "", "", "", "", "", "");
	}
}
