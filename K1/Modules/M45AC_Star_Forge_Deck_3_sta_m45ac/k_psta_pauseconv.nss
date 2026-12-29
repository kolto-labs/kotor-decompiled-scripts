#include "k_inc_utility"

void main() {
	UT_ActionPauseConversation(2.0);
	object oK45_door_bast2 = GetObjectByTag("k45_door_bast2", 0);
	DelayCommand(0.7, AssignCommand(oK45_door_bast2, ActionCloseDoor(OBJECT_SELF)));
	DelayCommand(1.1, SetLocked(oK45_door_bast2, 1));
}
