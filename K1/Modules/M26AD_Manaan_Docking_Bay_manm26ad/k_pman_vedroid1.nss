#include "k_inc_utility"

void main() {
	UT_ActionPauseConversation(5.0);
	object oIthorakDoor1 = GetObjectByTag("IthorakDoor1", 0);
	object oIthorakDoor2 = GetObjectByTag("IthorakDoor2", 0);
	SetLockOrientationInDialog(GetObjectByTag("Ithorak", 0), 1);
	AssignCommand(GetObjectByTag("Vekdroid", 0), ActionMoveToObject(GetObjectByTag("wp_index0", 0), 0, 1.0));
	AssignCommand(oIthorakDoor1, ActionOpenDoor(OBJECT_SELF));
	AssignCommand(oIthorakDoor2, DelayCommand(7.5, ActionOpenDoor(OBJECT_SELF)));
}
