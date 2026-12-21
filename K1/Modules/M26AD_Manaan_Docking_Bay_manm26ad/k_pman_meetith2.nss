#include "k_inc_utility"

void main() {
	ClearAllActions();
	AssignCommand(OBJECT_SELF, JumpToObject(GetObjectByTag("wp_Vek2", 0), 1));
	AssignCommand(GetPartyMemberByIndex(0), JumpToLocation(GetLocation(GetObjectByTag("wp_index0", 0))));
	AssignCommand(GetPartyMemberByIndex(1), JumpToLocation(GetLocation(GetObjectByTag("wp_index1", 0))));
	AssignCommand(GetPartyMemberByIndex(2), JumpToLocation(GetLocation(GetObjectByTag("wp_index2", 0))));
	AssignCommand(GetObjectByTag("Vekdroid", 0), JumpToLocation(GetLocation(GetObjectByTag("wp_Vekdroid2", 0))));
	SetGlobalFadeIn(1.0, 1.1, 0.0, 0.0, 0.0);
	ActionPauseConversation();
	ActionWait(0.5);
	ActionResumeConversation();
	SetLocked(GetObjectByTag("IthorakDoor2", 0), 1);
}
