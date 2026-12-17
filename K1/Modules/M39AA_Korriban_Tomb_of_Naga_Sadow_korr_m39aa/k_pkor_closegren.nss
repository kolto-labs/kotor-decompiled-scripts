#include "k_inc_kor39"

void main() {
	ActionPauseConversation();
	object oK39_door_trap3 = GetObjectByTag("k39_door_trap3", 0);
	AssignCommand(oK39_door_trap3, ActionCloseDoor(oK39_door_trap3));
	SetLocked(oK39_door_trap3, 1);
	object oK39_door_trap4 = GetObjectByTag("k39_door_trap4", 0);
	AssignCommand(oK39_door_trap4, ActionCloseDoor(oK39_door_trap4));
	SetLocked(oK39_door_trap4, 1);
	ActionWait(2.0);
	ActionResumeConversation();
}
