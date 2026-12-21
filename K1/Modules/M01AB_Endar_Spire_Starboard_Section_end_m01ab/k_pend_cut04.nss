#include "k_inc_end"

void main() {
	if ((IsObjectPartyMember(GetEnteringObject()) && HasNeverTriggered())) {
		SetMinOneHP(GetTrask(), 0);
		RemovePartyMember(0);
		RemoveAvailableNPC(0);
		AssignCommand(GetTrask(), ClearAllActions());
		AssignCommand(GetTrask(), ActionStartConversation(GetFirstPC(), "end_cut01", 0, 0, 1, "", "", "", "", "", ""));
	}
}
