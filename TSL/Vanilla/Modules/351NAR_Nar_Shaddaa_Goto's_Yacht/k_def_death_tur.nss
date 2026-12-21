#include "k_inc_switch"

void main() {
	IncrementGlobalNumber("351NAR_TurretCount", 1);
	if ((GetGlobalNumber("351NAR_TurretCount") >= 6)) {
		object oAudienceDoor = GetObjectByTag("AudienceDoor", 0);
		SetLocked(oAudienceDoor, 0);
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
