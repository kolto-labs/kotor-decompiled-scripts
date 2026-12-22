// Reconstructed from k_ptat_17ae_area.ncs in tat_m17ae_s.rim.
#include "k_inc_tat_race"

void main() {
	if (GetIsPC(GetEnteringObject())) {
		int nMinutes;
		int nSeconds;
		int nFractions;
		int nRaceTime;
		if (GetGlobalBoolean("tat_OfficialRace") == TRUE) {
			nMinutes = GetGlobalNumber("TAT_SWOOP_MIN");
			nSeconds = GetGlobalNumber("TAT_SWOOP_SEC");
			nFractions = GetGlobalNumber("TAT_SWOOP_MSEC");
			nRaceTime = nMinutes * 6000 + nSeconds * 100 + nFractions;
		}
		if (HasNeverTriggered()) {
			SetTokenRaceTime(27, GARM_TIME);
			SetTokenRaceTime(28, YUKA_TIME);
			SetTokenRaceTime(29, ZORIIS_TIME);
			SetCustomToken(24, RACE_DEFAULT);
			SetCustomToken(25, RACE_DEFAULT);
			SetCustomToken(26, RACE_DEFAULT);
		}
		else if (nRaceTime > 0) {
			if (FirstRace()) {
				SetTokenRaceTime(24, nRaceTime);
			}
			SetTokenRaceTime(26, nRaceTime);
			int nBestTime = GetGlobalNumber("TAT_BEST_MIN") * 6000 + GetGlobalNumber("TAT_BEST_SEC") * 100 + GetGlobalNumber("TAT_BEST_MSEC");
			if (nRaceTime < nBestTime || nBestTime == 0) {
				SetTokenRaceTime(25, nRaceTime);
				SetGlobalNumber("TAT_BEST_MIN", nMinutes);
				SetGlobalNumber("TAT_BEST_SEC", nSeconds);
				SetGlobalNumber("TAT_BEST_MSEC", nFractions);
			}

			int nOpponent = GetOpponent();
			if (nOpponent == GARM) {
				if (nRaceTime < GARM_TIME) {
					SetRaceCompleteGlobal(1);
					SetRaceWonNotPaidGlobal(TRUE);
					AddJournalQuestEntry("tat17ae_swoopracing", 20, FALSE);
				}
				else {
					SetLostLastRaceGlobal(TRUE);
				}
			}
			else if (nOpponent == YUKA) {
				if (nRaceTime < YUKA_TIME) {
					SetRaceCompleteGlobal(2);
					SetRaceWonNotPaidGlobal(TRUE);
					AddJournalQuestEntry("tat17ae_swoopracing", 30, FALSE);
				}
				else {
					SetLostLastRaceGlobal(TRUE);
				}
			}
			else if (nOpponent = ZORIIS) {
				if (nRaceTime < ZORIIS_TIME) {
					SetRaceCompleteGlobal(3);
					SetRaceWonNotPaidGlobal(TRUE);
					AddJournalQuestEntry("tat17ae_swoopracing", 40, FALSE);
				}
				else {
					SetLostLastRaceGlobal(TRUE);
				}
			}
			SetOpponent(NONE);
		}
		SetGlobalNumber("TAT_SWOOP_MIN", 0);
		SetGlobalNumber("TAT_SWOOP_SEC", 0);
		SetGlobalNumber("TAT_SWOOP_MSEC", 0);
		SetGlobalBoolean("TAT_SWOOP_DONE", FALSE);
	}

	object oBith = GetObjectByTag("SittingBith");
	object oRodian = GetObjectByTag("SittingRodian");
	AssignCommand(oBith, ActionPlayAnimation(ANIMATION_PLACEABLE_ANIMLOOP01, 1.0, 1000.0));
	AssignCommand(oRodian, ActionPlayAnimation(ANIMATION_PLACEABLE_ANIMLOOP01, 1.0, 1000.0));
}
