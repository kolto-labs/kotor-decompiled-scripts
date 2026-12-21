#include "k_inc_generic"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 31)) {
		return;
	}
	object oEntering = GetEnteringObject();
	if ((oEntering == GetPartyLeader())) {
		SetLocalBoolean(OBJECT_SELF, 31, 1);
		SetGlobalNumber("232TEL_TurretsA", 1);
		if (GetIsObjectValid(GetObjectByTag("TurretA1", 0))) {
			ChangeToStandardFaction(GetObjectByTag("TurretA1", 0), 1);
		}
		if (GetIsObjectValid(GetObjectByTag("TurretA2", 0))) {
			ChangeToStandardFaction(GetObjectByTag("TurretA2", 0), 1);
		}
		if (GetIsObjectValid(GetObjectByTag("TurretA3", 0))) {
			ChangeToStandardFaction(GetObjectByTag("TurretA3", 0), 1);
		}
		if (GetIsObjectValid(GetObjectByTag("TurretA4", 0))) {
			ChangeToStandardFaction(GetObjectByTag("TurretA4", 0), 1);
		}
	}
}
