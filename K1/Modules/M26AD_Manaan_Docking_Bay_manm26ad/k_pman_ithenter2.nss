#include "k_inc_debug"

void main() {
	Db_PostString("Pause2", 5, 5, 1.0);
	ActionPauseConversation();
	SetGlobalFadeIn(0.5, 0.5, 0.0, 0.0, 0.0);
	AssignCommand(GetObjectByTag("IthorakDoor2", 0), ActionCloseDoor(GetObjectByTag("IthorakDoor2", 0)));
	AssignCommand(GetPartyMemberByIndex(0), JumpToLocation(GetLocation(GetObjectByTag("wp_index0", 0))));
	AssignCommand(GetPartyMemberByIndex(1), JumpToLocation(GetLocation(GetObjectByTag("wp_index1", 0))));
	AssignCommand(GetPartyMemberByIndex(2), JumpToLocation(GetLocation(GetObjectByTag("wp_index2", 0))));
	ActionWait(1.0);
	ActionResumeConversation();
}
