#include "k_inc_generic"

void main() {
	int nParam1 = GetScriptParameter(1);
	if ((nParam1 == 1)) {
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
	else {
		if ((nParam1 == 2)) {
			SetGlobalNumber("232TEL_TurretsA", 0);
			object oTurretA1 = GetObjectByTag("TurretA1", 0);
			object oTurretA2 = GetObjectByTag("TurretA2", 0);
			object oTurretA3 = GetObjectByTag("TurretA3", 0);
			object oTurretA4 = GetObjectByTag("TurretA4", 0);
			if (GetIsObjectValid(oTurretA1)) {
				CancelCombat(oTurretA1);
				ChangeToStandardFaction(oTurretA1, 5);
			}
			if (GetIsObjectValid(oTurretA2)) {
				CancelCombat(oTurretA2);
				ChangeToStandardFaction(oTurretA2, 5);
			}
			if (GetIsObjectValid(oTurretA3)) {
				CancelCombat(oTurretA3);
				ChangeToStandardFaction(oTurretA3, 5);
			}
			if (GetIsObjectValid(oTurretA4)) {
				CancelCombat(oTurretA4);
				ChangeToStandardFaction(oTurretA4, 5);
			}
		}
	}
}
