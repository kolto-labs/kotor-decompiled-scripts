#include "k_inc_end"

void RemoveTraskFromParty() {
	RemovePartyMember(0);
 }

void main() {
	if ((IsObjectPartyMember(GetEnteringObject()) && HasNeverTriggered())) {
		SetPartyLeader(0xFFFFFFFF);
		DelayCommand(0.1, RemoveTraskFromParty());
		AssignCommand(GetCutsceneObject(3), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
	}
 }
