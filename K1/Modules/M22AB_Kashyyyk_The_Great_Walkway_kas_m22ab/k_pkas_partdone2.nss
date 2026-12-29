#include "k_inc_utility"
#include "k_inc_generic"

void sub1(int intParam1, object objectParam2);

void sub1(int intParam1, object objectParam2) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(GetArea(objectParam2), SW_PLOT_BOOLEAN_02, intParam1);
	}
	return;
}

void main() {
	object oMission = GetObjectByTag("Mission", 0);
	object oCarth = GetObjectByTag("Carth", 0);
	object oBastila = GetObjectByTag("Bastila", 0);
	object oJuhani = GetObjectByTag("Juhani", 0);
	object oCand = GetObjectByTag("Cand", 0);
	object oHK47 = GetObjectByTag("HK47", 0);
	object oKas_party_wp2 = GetWaypointByTag("kas_party_wp2");
	sub1(1, OBJECT_SELF);
	if (GetIsObjectValid(oMission) == TRUE) {
		AssignCommand(oMission, ClearAllActions());
		AssignCommand(oMission, JumpToObject(oKas_party_wp2, 1));
	}
	else {
		if (GetIsObjectValid(oCarth) == TRUE) {
			AssignCommand(oCarth, ClearAllActions());
			AssignCommand(oCarth, JumpToObject(oKas_party_wp2, 1));
		}
		else {
			if (GetIsObjectValid(oBastila) == TRUE) {
				AssignCommand(oBastila, ClearAllActions());
				AssignCommand(oBastila, JumpToObject(oKas_party_wp2, 1));
			}
			else {
				if (GetIsObjectValid(oJuhani) == TRUE) {
					AssignCommand(oJuhani, ClearAllActions());
					AssignCommand(oJuhani, JumpToObject(oKas_party_wp2, 1));
				}
				else {
					if (GetIsObjectValid(oCand) == TRUE) {
						AssignCommand(oCand, ClearAllActions());
						AssignCommand(oCand, JumpToObject(oKas_party_wp2, 1));
					}
					else {
						if (GetIsObjectValid(oHK47) == TRUE) {
							AssignCommand(oHK47, ClearAllActions());
							AssignCommand(oHK47, JumpToObject(oKas_party_wp2, 1));
						}
					}
				}
			}
		}
	}
}
