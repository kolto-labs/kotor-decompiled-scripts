#include "k_inc_dan"

void main() {
	if ((IsObjectPartyMember(GetEnteringObject()) && HasNeverTriggered())) {
		AssignCommand(GetObjectByTag("man28_sur2", 0), ActionStartConversation(GetFirstPC(), "m28ab_c01", 0, 0, 1, "", "", "", "", "", ""));
	}
}
