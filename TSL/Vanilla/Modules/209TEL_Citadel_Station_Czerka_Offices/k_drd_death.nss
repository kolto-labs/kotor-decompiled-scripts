#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("203_LUXA_DROIDS", 1);
	if ((GetGlobalNumber("203_LUXA_DROIDS") >= 2)) {
		object oDoor_203exb = GetObjectByTag("door_203exb", 0);
		SetLocked(oDoor_203exb, 0);
		DelayCommand(0.1, AssignCommand(oDoor_203exb, ActionOpenDoor(oDoor_203exb)));
	}
}
