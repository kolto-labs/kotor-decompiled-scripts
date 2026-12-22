// Reconstructed from k_punk_patrol_hb.ncs in unk_m44aa_s.rim.
#include "k_inc_gen_leh"
#include "k_inc_util_old"

void PostDebugString(string sMessage, int nX, int nY, float fDuration) {
	AurPostString(sMessage, nX, nY, fDuration);
}

int GetGuardSummoned(object oGuard) {
	int bSummoned;
	if (GetIsObjectValid(oGuard)) {
		bSummoned = GetLocalBoolean(oGuard, SW_PLOT_HAS_TALKED_TO);
		if (bSummoned > 0) {
			return TRUE;
		}
	}
	return FALSE;
}

void SetGuardSummoned(object oGuard, int bSummoned) {
	if (GetIsObjectValid(oGuard)) {
		if (bSummoned == TRUE || bSummoned == FALSE) {
			SetLocalBoolean(oGuard, SW_PLOT_HAS_TALKED_TO, bSummoned);
		}
	}
}

void main() {
	int nEvent = GetUserDefinedEventNumber();
	if (nEvent == 1001) {
		int nAlarm = GetGlobalNumber("UNK_TEMPLEALARM");
		if (nAlarm > 0) {
			nAlarm--;
			SetGlobalNumber("UNK_TEMPLEALARM", nAlarm);
		}
		else if (GetIsObjectValid(GetAttackTarget())) {
			int nSearch;
			int nGuard;
			object oGuard;
			PostDebugString("SUMMONING GUARDS", 5, 6, 6.0);
			nGuard = 0;
			while (nGuard < 2) {
				nSearch = 0;
				do {
					oGuard = GetNearestObjectByTag("unk44_sithguard", OBJECT_SELF, nSearch + 1);
					if (!GetIsObjectValid(oGuard)) {
						PostDebugString("BAD GUARD", 5, 7, 1.0);
					}
					else if (GetDistanceBetween(OBJECT_SELF, oGuard) < 30.0 && !GetGuardSummoned(oGuard)) {
						PostDebugString("GUARD SUMMONED - " + IntToString(nSearch), 5, 7 + nGuard, 1.0);
						SetGuardSummoned(oGuard, TRUE);
						AssignCommand(oGuard, ActionForceMoveToObject(OBJECT_SELF, TRUE, 1.0, 10.0));
						oGuard = OBJECT_INVALID;
					}
					else {
						nSearch++;
					}
				} while (GetIsObjectValid(oGuard));
				nGuard++;
			}
			SetGlobalNumber("UNK_TEMPLEALARM", 4);
		}
	}
	else if (nEvent == 1002) {}
	else if (nEvent == 1003) {}
	else if (nEvent == 1004) {}
	else if (nEvent == 1005) {}
	else if (nEvent == 1006) {}
	else if (nEvent == 1007) {}
	else if (nEvent == 1008) {}
	else if (nEvent == 1009) {}
	else if (nEvent == 1010) {}
}
