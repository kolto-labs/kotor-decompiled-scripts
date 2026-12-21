#include "k_inc_switch"

void main() {
	object o151HARDoor = GetObjectByTag("151HARDoor", 0);
	SetLocked(o151HARDoor, 0);
	AssignCommand(o151HARDoor, ActionOpenDoor(o151HARDoor));
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
