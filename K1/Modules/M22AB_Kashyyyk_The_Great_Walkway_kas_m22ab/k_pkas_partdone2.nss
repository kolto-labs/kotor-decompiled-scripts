#include "k_inc_kas"

void main() {
	object oMission = GetObjectByTag("Mission", 0);
	object oCarth = GetObjectByTag("Carth", 0);
	object oBastila = GetObjectByTag("Bastila", 0);
	object oJuhani = GetObjectByTag("Juhani", 0);
	object oCand = GetObjectByTag("Cand", 0);
	object oHK47 = GetObjectByTag("HK47", 0);
	object oKas_party_wp2 = GetWaypointByTag("kas_party_wp2");
	SetPartyTalk2Local(1, OBJECT_SELF);
	if ((GetIsObjectValid(oMission) == 1)) {
		AssignCommand(oMission, ClearAllActions());
		AssignCommand(oMission, JumpToObject(oKas_party_wp2, 1));
	}
	else {
		if ((GetIsObjectValid(oCarth) == 1)) {
			AssignCommand(oCarth, ClearAllActions());
			AssignCommand(oCarth, JumpToObject(oKas_party_wp2, 1));
		}
		else {
			if ((GetIsObjectValid(oBastila) == 1)) {
				AssignCommand(oBastila, ClearAllActions());
				AssignCommand(oBastila, JumpToObject(oKas_party_wp2, 1));
			}
			else {
				if ((GetIsObjectValid(oJuhani) == 1)) {
					AssignCommand(oJuhani, ClearAllActions());
					AssignCommand(oJuhani, JumpToObject(oKas_party_wp2, 1));
				}
				else {
					if ((GetIsObjectValid(oCand) == 1)) {
						AssignCommand(oCand, ClearAllActions());
						AssignCommand(oCand, JumpToObject(oKas_party_wp2, 1));
					}
					else {
						if ((GetIsObjectValid(oHK47) == 1)) {
							AssignCommand(oHK47, ClearAllActions());
							AssignCommand(oHK47, JumpToObject(oKas_party_wp2, 1));
						}
					}
				}
			}
		}
	}
}
